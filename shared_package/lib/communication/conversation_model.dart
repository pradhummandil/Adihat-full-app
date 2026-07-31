class SharedConversationModel {
  final String conversationId;
  final String title;
  final String type; // direct, group, consultation, emergency, lab_support
  final List<String> participantIds;
  final String lastMessageText;
  final String lastMessageTimestamp;
  final int unreadCount;
  final bool isArchived;

  SharedConversationModel({
    required this.conversationId,
    required this.title,
    required this.type,
    required this.participantIds,
    this.lastMessageText = '',
    required this.lastMessageTimestamp,
    this.unreadCount = 0,
    this.isArchived = false,
  });

  Map<String, dynamic> toJson() => {
        'conversationId': conversationId,
        'title': title,
        'type': type,
        'participantIds': participantIds,
        'lastMessageText': lastMessageText,
        'lastMessageTimestamp': lastMessageTimestamp,
        'unreadCount': unreadCount,
        'isArchived': isArchived,
      };

  factory SharedConversationModel.fromJson(Map<String, dynamic> json) => SharedConversationModel(
        conversationId: json['conversationId'] ?? '',
        title: json['title'] ?? '',
        type: json['type'] ?? 'direct',
        participantIds: List<String>.from(json['participantIds'] ?? []),
        lastMessageText: json['lastMessageText'] ?? '',
        lastMessageTimestamp: json['lastMessageTimestamp'] ?? DateTime.now().toIso8601String(),
        unreadCount: json['unreadCount'] ?? 0,
        isArchived: json['isArchived'] ?? false,
      );
}
