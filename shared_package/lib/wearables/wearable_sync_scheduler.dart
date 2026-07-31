import 'package:flutter/foundation.dart';
import 'wearable_models.dart';
import 'wearable_sync_result.dart';

class WearableSyncScheduler {
  static Future<WearableSyncResult> executeSyncWithRetry({
    required String patientId,
    required Future<WearableSyncResult> Function() syncTask,
    int maxRetries = 3,
  }) async {
    int attempts = 0;
    while (attempts < maxRetries) {
      try {
        attempts++;
        debugPrint('WearableSyncScheduler: Executing sync attempt $attempts of $maxRetries for $patientId');
        final result = await syncTask();
        if (result.status == WearableSyncStatus.success) {
          return result;
        }
      } catch (e) {
        debugPrint('WearableSyncScheduler Error on attempt $attempts: $e');
        if (attempts >= maxRetries) {
          return WearableSyncResult(
            status: WearableSyncStatus.failed,
            recordsSynced: 0,
            timestamp: DateTime.now(),
            errorMessage: 'Max retry threshold ($maxRetries) reached. Sync delayed for battery optimization.',
          );
        }
        await Future.delayed(Duration(seconds: attempts * 2)); // Exponential backoff
      }
    }

    return WearableSyncResult(
      status: WearableSyncStatus.failed,
      recordsSynced: 0,
      timestamp: DateTime.now(),
    );
  }
}
