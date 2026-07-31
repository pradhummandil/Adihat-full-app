import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:adihat_shared_package/shared_package.dart';
import '../../widgets/chat/chat_message_bubble.dart';

class PatientChatListScreen extends StatelessWidget {
  const PatientChatListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final conversations = [
      SharedConversationModel(
        conversationId: 'CONV-1001',
        title: 'Dr. John (Cardiology)',
        type: 'consultation',
        participantIds: ['PADHE35100', 'DOC-101'],
        lastMessageText: 'Your blood pressure vitals look stable.',
        lastMessageTimestamp: '10:30 AM',
        unreadCount: 1,
      ),
      SharedConversationModel(
        conversationId: 'CONV-1002',
        title: 'ADIHAT Central Pharmacy',
        type: 'pharmacy',
        participantIds: ['PADHE35100', 'PHARM-01'],
        lastMessageText: 'Your prescription order PH-ORD-801 is out for delivery.',
        lastMessageTimestamp: '09:15 AM',
        unreadCount: 0,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Secure Healthcare Messaging'),
        backgroundColor: const Color(0xFF16833D),
      ),
      body: ListView.separated(
        itemCount: conversations.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = conversations[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: const Color(0xFF16833D).withOpacity(0.15),
              child: Icon(
                item.type == 'consultation' ? Icons.medical_services : Icons.local_pharmacy,
                color: const Color(0xFF16833D),
              ),
            ),
            title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(item.lastMessageText, maxLines: 1, overflow: TextOverflow.ellipsis),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(item.lastMessageTimestamp, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                if (item.unreadCount > 0) ...[
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(color: Color(0xFF16833D), shape: BoxShape.circle),
                    child: Text('${item.unreadCount}', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
                ],
              ],
            ),
            onTap: () {
              Get.to(() => PatientConversationScreen(conversation: item));
            },
          );
        },
      ),
    );
  }
}

class PatientConversationScreen extends StatefulWidget {
  final SharedConversationModel conversation;
  const PatientConversationScreen({Key? key, required this.conversation}) : super(key: key);

  @override
  State<PatientConversationScreen> createState() => _PatientConversationScreenState();
}

class _PatientConversationScreenState extends State<PatientConversationScreen> {
  final TextEditingController _msgController = TextEditingController();
  final List<SharedMessageModel> _messages = [
    SharedMessageModel(
      messageId: 'MSG-1',
      conversationId: 'CONV-1001',
      senderId: 'DOC-101',
      senderRole: 'doctor',
      text: 'Good morning Prashant, how are you feeling today?',
      isRead: true,
      timestamp: '2026-07-29T10:28:00',
    ),
    SharedMessageModel(
      messageId: 'MSG-2',
      conversationId: 'CONV-1001',
      senderId: 'PADHE35100',
      senderRole: 'patient',
      text: 'Good morning Dr. John. Chest tightness has subsided.',
      isDelivered: true,
      isRead: true,
      timestamp: '2026-07-29T10:29:00',
    ),
    SharedMessageModel(
      messageId: 'MSG-3',
      conversationId: 'CONV-1001',
      senderId: 'DOC-101',
      senderRole: 'doctor',
      text: 'Your blood pressure vitals look stable.',
      isDelivered: true,
      isRead: false,
      timestamp: '2026-07-29T10:30:00',
    ),
  ];

  void _sendMessage() {
    if (_msgController.text.trim().isEmpty) return;
    setState(() {
      _messages.add(
        SharedMessageModel(
          messageId: 'MSG-${Date.now()}',
          conversationId: widget.conversation.conversationId,
          senderId: 'PADHE35100',
          senderRole: 'patient',
          text: _msgController.text.trim(),
          isDelivered: true,
          timestamp: DateTime.now().toIso8601String(),
        ),
      );
      _msgController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.conversation.title, style: const TextStyle(fontSize: 16)),
            const Text('Online • End-to-End Encrypted', style: TextStyle(fontSize: 11, color: Colors.white70)),
          ],
        ),
        backgroundColor: const Color(0xFF16833D),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return ChatMessageBubble(message: msg, isMe: msg.senderId == 'PADHE35100');
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            color: Colors.white,
            child: Row(
              children: [
                IconButton(icon: const Icon(Icons.attach_file, color: Color(0xFF16833D)), onPressed: () {}),
                Expanded(
                  child: TextField(
                    controller: _msgController,
                    decoration: const InputDecoration(
                      hintText: 'Type secure message...',
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Color(0xFF16833D)),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
