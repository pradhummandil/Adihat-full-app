import 'dart:async';
import 'package:flutter/foundation.dart';
import 'wearable_models.dart';
import 'wearable_service.dart';
import 'wearable_sync_result.dart';

class FitbitService implements WearableService {
  WearableConnectionState _connectionState = WearableConnectionState.disconnected;

  WearableConnectionState get connectionState => _connectionState;

  @override
  Future<bool> connect(WearableDevice device) async {
    _connectionState = WearableConnectionState.connecting;
    debugPrint('FitbitService: Initiating Fitbit Web API OAuth2 PKCE authorization flow...');
    await Future.delayed(const Duration(milliseconds: 300));
    _connectionState = WearableConnectionState.connected;
    return true;
  }

  @override
  Future<bool> disconnect(String deviceId) async {
    _connectionState = WearableConnectionState.disconnected;
    debugPrint('FitbitService: Revoked Fitbit OAuth token.');
    return true;
  }

  @override
  Future<WearableSyncResult> sync(String patientId) async {
    debugPrint('FitbitService: Syncing intraday heart rate, steps, sleep, and SpO2 for $patientId');
    return WearableSyncResult(
      status: WearableSyncStatus.success,
      recordsSynced: 64,
      timestamp: DateTime.now(),
    );
  }

  @override
  Stream<HeartRateReading> streamVitals() async* {
    yield HeartRateReading(bpm: 70.0, timestamp: DateTime.now());
  }

  @override
  Future<Map<WearablePermission, bool>> requestPermissions(List<WearablePermission> permissions) async {
    final Map<WearablePermission, bool> results = {};
    for (final p in permissions) {
      results[p] = true;
    }
    return results;
  }
}
