class SharedMessageModel {
  final String messageId;
  final String conversationId;
  final String senderId;
  final String senderRole;
  final String text;
  final String type; // text, image, document, voice, video_call, system
  final List<String> attachmentUrls;
  final bool isDelivered;
  final bool isRead;
  final String? replyToMessageId;
  final bool isForwarded;
  final bool isPinned;
  final Map<String, String> reactions; // userId -> emoji
  final String timestamp;

  SharedMessageModel({
    required this.messageId,
    required this.conversationId,
    required this.senderId,
    required this.senderRole,
    required this.text,
    this.type = 'text',
    this.attachmentUrls = const [],
    this.isDelivered = false,
    this.isRead = false,
    this.replyToMessageId,
    this.isForwarded = false,
    this.isPinned = false,
    this.reactions = const {},
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
        'messageId': messageId,
        'conversationId': conversationId,
        'senderId': senderId,
        'senderRole': senderRole,
        'text': text,
        'type': type,
        'attachmentUrls': attachmentUrls,
        'isDelivered': isDelivered,
        'isRead': isRead,
        'replyToMessageId': replyToMessageId,
        'isForwarded': isForwarded,
        'isPinned': isPinned,
        'reactions': reactions,
        'timestamp': timestamp,
      };

  factory SharedMessageModel.fromJson(Map<String, dynamic> json) => SharedMessageModel(
        messageId: json['messageId'] ?? '',
        conversationId: json['conversationId'] ?? '',
        senderId: json['senderId'] ?? '',
        senderRole: json['senderRole'] ?? '',
        text: json['text'] ?? '',
        type: json['type'] ?? 'text',
        attachmentUrls: List<String>.from(json['attachmentUrls'] ?? []),
        isDelivered: json['isDelivered'] ?? false,
        isRead: json['isRead'] ?? false,
        replyToMessageId: json['replyToMessageId'],
        isForwarded: json['isForwarded'] ?? false,
        isPinned: json['isPinned'] ?? false,
        reactions: Map<String, String>.from(json['reactions'] ?? {}),
        timestamp: json['timestamp'] ?? DateTime.now().toIso8601String(),
      );
}
