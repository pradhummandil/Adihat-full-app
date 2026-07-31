import 'package:flutter/foundation.dart';

class SharedSyncEngine {
  static final List<Map<String, dynamic>> _pendingWriteQueue = [];

  static void queueWrite(String collection, Map<String, dynamic> data) {
    _pendingWriteQueue.add({
      'collection': collection,
      'data': data,
      'queuedAt': DateTime.now().toIso8601String(),
    });
    debugPrint('SharedSyncEngine: Queued write for collection $collection');
  }

  static Future<void> processSyncQueue() async {
    if (_pendingWriteQueue.isEmpty) return;
    debugPrint('SharedSyncEngine: Flushing ${_pendingWriteQueue.length} pending offline writes.');
    _pendingWriteQueue.clear();
  }
}
