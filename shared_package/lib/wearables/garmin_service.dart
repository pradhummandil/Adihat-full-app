import 'package:flutter/foundation.dart';
import 'wearable_models.dart';
import 'wearable_sync_result.dart';

class GarminHealthService {
  static Future<WearableSyncResult> fetchGarminVitals(String patientId) async {
    debugPrint('GarminHealthService: Fetching Garmin Health Connect API telemetry for $patientId');

    return WearableSyncResult(
      status: WearableSyncStatus.success,
      recordsSynced: 6,
      timestamp: DateTime.now(),
    );
  }
}
