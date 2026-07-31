class SharedNotificationItemModel {
  final String notificationId;
  final String title;
  final String body;
  final String category; // call, chat, appointment, emergency, lab, pharmacy, admin
  final String timestamp;
  final bool isRead;

  SharedNotificationItemModel({
    required this.notificationId,
    required this.title,
    required this.body,
    required this.category,
    required this.timestamp,
    this.isRead = false,
  });

  Map<String, dynamic> toJson() => {
        'notificationId': notificationId,
        'title': title,
        'body': body,
        'category': category,
        'timestamp': timestamp,
        'isRead': isRead,
      };

  factory SharedNotificationItemModel.fromJson(Map<String, dynamic> json) =>
      SharedNotificationItemModel(
        notificationId: json['notificationId'] ?? '',
        title: json['title'] ?? '',
        body: json['body'] ?? '',
        category: json['category'] ?? 'admin',
        timestamp: json['timestamp'] ?? DateTime.now().toIso8601String(),
        isRead: json['isRead'] ?? false,
      );
}
