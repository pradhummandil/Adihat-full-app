import 'wearable_models.dart';
import 'wearable_sync_result.dart';

abstract class WearableService {
  Future<bool> connect(WearableDevice device);
  Future<bool> disconnect(String deviceId);
  Future<WearableSyncResult> sync(String patientId);
  Stream<HeartRateReading> streamVitals();
  Future<Map<WearablePermission, bool>> requestPermissions(List<WearablePermission> permissions);
}
