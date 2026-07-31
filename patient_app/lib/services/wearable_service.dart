import 'package:flutter/foundation.dart';

abstract class WearableDevice {
  String get deviceId;
  String get deviceName;
  bool get isConnected;
  Future<bool> connect();
  Future<void> disconnect();
  Future<Map<String, dynamic>> syncVitals();
}

enum WearablePlatform {
  googleFit,
  appleHealth,
  samsungHealth,
  wearOS,
  bluetoothPeripheral,
}

abstract class WearableRepository {
  Future<bool> initializePlatform(WearablePlatform platform);
  Future<List<WearableDevice>> getConnectedDevices();
  Stream<Map<String, dynamic>> listenVitalsStream();
  Future<Map<String, dynamic>> fetchLatestVitals();
}

class DefaultWearableService implements WearableRepository {
  WearablePlatform? _activePlatform;
  bool _isInitialized = false;

  @override
  Future<bool> initializePlatform(WearablePlatform platform) async {
    _activePlatform = platform;
    _isInitialized = true;
    debugPrint('WearableService initialized platform: $platform');
    return true;
  }

  @override
  Future<List<WearableDevice>> getConnectedDevices() async {
    if (!_isInitialized) return [];
    return [
      _MockWearableDevice('dev_01', 'Smart Band / Watch', true),
    ];
  }

  @override
  Stream<Map<String, dynamic>> listenVitalsStream() async* {
    yield {
      'heartRate': 72,
      'steps': 3420,
      'oximetry': 98,
      'timestamp': DateTime.now().toIso8601String(),
    };
  }

  @override
  Future<Map<String, dynamic>> fetchLatestVitals() async {
    return {
      'heartRate': 72,
      'steps': 3420,
      'oximetry': 98,
      'platform': _activePlatform?.toString() ?? 'Bluetooth',
    };
  }
}

class _MockWearableDevice implements WearableDevice {
  @override
  final String deviceId;
  @override
  final String deviceName;
  @override
  final bool isConnected;

  _MockWearableDevice(this.deviceId, this.deviceName, this.isConnected);

  @override
  Future<bool> connect() async => true;

  @override
  Future<void> disconnect() async {}

  @override
  Future<Map<String, dynamic>> syncVitals() async {
    return {'heartRate': 72, 'steps': 3420};
  }
}
