import 'package:flutter/foundation.dart';
import 'message_model.dart';

class CommunicationOfflineQueue {
  static final List<SharedMessageModel> _pendingMessages = [];

  static void enqueueMessage(SharedMessageModel message) {
    _pendingMessages.add(message);
    debugPrint('📩 [OFFLINE_QUEUE] Enqueued offline message ${message.messageId} for conversation ${message.conversationId}');
  }

  static Future<List<SharedMessageModel>> flushQueue() async {
    if (_pendingMessages.isEmpty) return [];
    debugPrint('⚡ [OFFLINE_QUEUE] Flushing ${_pendingMessages.length} pending messages to server...');
    final flushed = List<SharedMessageModel>.from(_pendingMessages);
    _pendingMessages.clear();
    return flushed;
  }

  static int get pendingCount => _pendingMessages.length;
}
