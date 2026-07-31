import 'wearable_models.dart';

class WearableSyncResult {
  final WearableSyncStatus status;
  final int recordsSynced;
  final DateTime timestamp;
  final String? errorMessage;

  WearableSyncResult({
    required this.status,
    required this.recordsSynced,
    required this.timestamp,
    this.errorMessage,
  });
}
