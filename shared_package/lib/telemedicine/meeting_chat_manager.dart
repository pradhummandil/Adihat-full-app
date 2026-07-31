import 'package:flutter/foundation.dart';

class MeetingChatMessageItem {
  final String messageId;
  final String meetingId;
  final String senderId;
  final String senderName;
  final String text;
  final String type; // text, image, pdf, voice
  final String? attachmentUrl;
  final bool isDelivered;
  final bool isSeen;
  final DateTime timestamp;

  MeetingChatMessageItem({
    required this.messageId,
    required this.meetingId,
    required this.senderId,
    required this.senderName,
    required this.text,
    this.type = 'text',
    this.attachmentUrl,
    this.isDelivered = true,
    this.isSeen = false,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
        'messageId': messageId,
        'meetingId': meetingId,
        'senderId': senderId,
        'senderName': senderName,
        'text': text,
        'type': type,
        'attachmentUrl': attachmentUrl,
        'isDelivered': isDelivered,
        'isSeen': isSeen,
        'timestamp': timestamp.toIso8601String(),
      };
}

class MeetingChatManager {
  final List<MeetingChatMessageItem> _chatMessages = [];
  bool _isParticipantTyping = false;

  bool get isParticipantTyping => _isParticipantTyping;
  List<MeetingChatMessageItem> get chatMessages => List.unmodifiable(_chatMessages);

  void sendMeetingMessage({
    required String meetingId,
    required String senderId,
    required String senderName,
    required String text,
    String type = 'text',
    String? attachmentUrl,
  }) {
    final msg = MeetingChatMessageItem(
      messageId: 'MCHAT-${DateTime.now().millisecondsSinceEpoch}',
      meetingId: meetingId,
      senderId: senderId,
      senderName: senderName,
      text: text,
      type: type,
      attachmentUrl: attachmentUrl,
      timestamp: DateTime.now(),
    );

    _chatMessages.add(msg);
    debugPrint('MeetingChatManager: Sent $type message in room $meetingId');
  }

  void setTypingStatus(bool isTyping) {
    _isParticipantTyping = isTyping;
  }
}
