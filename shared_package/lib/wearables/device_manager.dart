import 'package:flutter/foundation.dart';
import 'wearable_models.dart';

class WearableDeviceInfo {
  final WearableDevice device;
  final int batteryLevel; // 0 - 100 %
  final String firmwareVersion;
  final DateTime lastSyncTime;
  final bool isPrimary;
  final String deviceHealth; // Good, Battery Low, Sync Lag

  WearableDeviceInfo({
    required this.device,
    this.batteryLevel = 92,
    this.firmwareVersion = 'v2.4.1',
    required this.lastSyncTime,
    this.isPrimary = false,
    this.deviceHealth = 'Good',
  });
}

class WearableDeviceManager {
  static final List<WearableDeviceInfo> _connectedDevices = [];

  static List<WearableDeviceInfo> get connectedDevices => List.unmodifiable(_connectedDevices);

  static void registerDevice(WearableDevice device, {bool setAsPrimary = false}) {
    _connectedDevices.add(
      WearableDeviceInfo(
        device: device,
        lastSyncTime: DateTime.now(),
        isPrimary: setAsPrimary,
      ),
    );
    debugPrint('WearableDeviceManager: Registered ${device.deviceName} (${device.source.name})');
  }

  static Future<void> autoReconnectAll() async {
    for (final info in _connectedDevices) {
      debugPrint('WearableDeviceManager: Auto-reconnecting to ${info.device.deviceName}...');
    }
  }

  static WearableDeviceInfo? get primaryDevice {
    try {
      return _connectedDevices.firstWhere((d) => d.isPrimary);
    } catch (_) {
      return _connectedDevices.isNotEmpty ? _connectedDevices.first : null;
    }
  }
}
