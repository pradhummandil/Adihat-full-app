import 'package:cloud_firestore/cloud_firestore.dart';

enum NotificationPriority { critical, high, normal, low }

enum NotificationCategory {
  medical,
  emergency,
  lab,
  hospital,
  appointments,
  pharmacy,
  ai,
}

/// Unified Ecosystem Notification Item
class EcosystemNotificationItem {
  final String notificationId;
  final String userId;
  final String title;
  final String body;
  final NotificationPriority priority;
  final NotificationCategory category;
  final bool isRead;
  final bool isArchived;
  final bool isMuted;
  final Map<String, dynamic>? metadata;
  final DateTime createdAt;
  final String? actionUrl;
  final String? senderId;
  final String? pushToken;

  EcosystemNotificationItem({
    required this.notificationId,
    required this.userId,
    required this.title,
    required this.body,
    this.priority = NotificationPriority.normal,
    required this.category,
    this.isRead = false,
    this.isArchived = false,
    this.isMuted = false,
    this.metadata,
    required this.createdAt,
    this.actionUrl,
    this.senderId,
    this.pushToken,
  });

  EcosystemNotificationItem copyWith({
    String? notificationId,
    String? userId,
    String? title,
    String? body,
    NotificationPriority? priority,
    NotificationCategory? category,
    bool? isRead,
    bool? isArchived,
    bool? isMuted,
    Map<String, dynamic>? metadata,
    DateTime? createdAt,
    String? actionUrl,
    String? senderId,
    String? pushToken,
  }) {
    return EcosystemNotificationItem(
      notificationId: notificationId ?? this.notificationId,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      body: body ?? this.body,
      priority: priority ?? this.priority,
      category: category ?? this.category,
      isRead: isRead ?? this.isRead,
      isArchived: isArchived ?? this.isArchived,
      isMuted: isMuted ?? this.isMuted,
      metadata: metadata ?? this.metadata,
      createdAt: createdAt ?? this.createdAt,
      actionUrl: actionUrl ?? this.actionUrl,
      senderId: senderId ?? this.senderId,
      pushToken: pushToken ?? this.pushToken,
    );
  }

  Map<String, dynamic> toJson() => {
        'notificationId': notificationId,
        'userId': userId,
        'title': title,
        'body': body,
        'priority': priority.name,
        'category': category.name,
        'isRead': isRead,
        'isArchived': isArchived,
        'isMuted': isMuted,
        'metadata': metadata,
        'createdAt': createdAt.toIso8601String(),
        if (actionUrl != null) 'actionUrl': actionUrl,
        if (senderId != null) 'senderId': senderId,
        if (pushToken != null) 'pushToken': pushToken,
      };

  factory EcosystemNotificationItem.fromJson(Map<String, dynamic> json) {
    return EcosystemNotificationItem(
      notificationId: json['notificationId'] ?? json['id'] ?? '',
      userId: json['userId'] ?? '',
      title: json['title'] ?? '',
      body: json['body'] ?? '',
      priority: NotificationPriority.values.firstWhere(
        (e) => e.name == json['priority'],
        orElse: () => NotificationPriority.normal,
      ),
      category: NotificationCategory.values.firstWhere(
        (e) => e.name == json['category'],
        orElse: () => NotificationCategory.medical,
      ),
      isRead: json['isRead'] ?? false,
      isArchived: json['isArchived'] ?? false,
      isMuted: json['isMuted'] ?? false,
      metadata: json['metadata'] as Map<String, dynamic>?,
      createdAt: json['createdAt'] is Timestamp
          ? (json['createdAt'] as Timestamp).toDate()
          : json['createdAt'] != null
              ? DateTime.tryParse(json['createdAt'].toString()) ?? DateTime.now()
              : DateTime.now(),
      actionUrl: json['actionUrl'] as String?,
      senderId: json['senderId'] as String?,
      pushToken: json['pushToken'] as String?,
    );
  }

  Map<String, dynamic> toFirestore() => {
        ...toJson(),
        'createdAt': Timestamp.fromDate(createdAt),
      };

  factory EcosystemNotificationItem.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return EcosystemNotificationItem.fromJson({
      ...data,
      'notificationId': doc.id,
    });
  }

  /// Build FCM/APNS push payload representation
  Map<String, dynamic> buildPushPayload() => {
        'to': pushToken ?? '/topics/$userId',
        'priority': priority == NotificationPriority.critical || priority == NotificationPriority.high ? 'high' : 'normal',
        'notification': {
          'title': title,
          'body': body,
          'sound': priority == NotificationPriority.critical ? 'emergency_alarm.mp3' : 'default',
        },
        'data': {
          'notificationId': notificationId,
          'userId': userId,
          'category': category.name,
          'priority': priority.name,
          'actionUrl': actionUrl ?? '',
          'click_action': 'FLUTTER_NOTIFICATION_CLICK',
          if (metadata != null) ...metadata!,
        },
      };
}

/// Notification System Analytics Summary
class NotificationAnalytics {
  final int totalDispatched;
  final double deliveredPercentage;
  final double openRatePercentage;
  final int criticalAlertAvgLatencyMs;
  final Map<String, int> categoryCounts;
  final Map<String, int> priorityCounts;

  NotificationAnalytics({
    required this.totalDispatched,
    required this.deliveredPercentage,
    required this.openRatePercentage,
    required this.criticalAlertAvgLatencyMs,
    required this.categoryCounts,
    required this.priorityCounts,
  });

  Map<String, dynamic> toJson() => {
        'totalDispatched': totalDispatched,
        'deliveredPercentage': deliveredPercentage,
        'openRatePercentage': openRatePercentage,
        'criticalAlertAvgLatencyMs': criticalAlertAvgLatencyMs,
        'categoryCounts': categoryCounts,
        'priorityCounts': priorityCounts,
      };

  factory NotificationAnalytics.fromJson(Map<String, dynamic> json) => NotificationAnalytics(
        totalDispatched: json['totalDispatched'] as int? ?? 0,
        deliveredPercentage: (json['deliveredPercentage'] as num?)?.toDouble() ?? 0.0,
        openRatePercentage: (json['openRatePercentage'] as num?)?.toDouble() ?? 0.0,
        criticalAlertAvgLatencyMs: json['criticalAlertAvgLatencyMs'] as int? ?? 0,
        categoryCounts: (json['categoryCounts'] as Map<String, dynamic>?)?.map((k, v) => MapEntry(k, (v as num).toInt())) ?? {},
        priorityCounts: (json['priorityCounts'] as Map<String, dynamic>?)?.map((k, v) => MapEntry(k, (v as num).toInt())) ?? {},
      );
}
