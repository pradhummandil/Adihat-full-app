import 'bluetooth_connection_state.dart';

class MedicalBluetoothDevice {
  final String deviceId;
  final String name;
  final String macAddress;
  final SupportedMedicalDevice deviceType;
  final ConnectionStatus status;
  final int rssi;
  final int? batteryLevel;

  MedicalBluetoothDevice({
    required this.deviceId,
    required this.name,
    required this.macAddress,
    required this.deviceType,
    this.status = ConnectionStatus.disconnected,
    this.rssi = -60,
    this.batteryLevel = 100,
  });

  Map<String, dynamic> toJson() => {
        'deviceId': deviceId,
        'name': name,
        'macAddress': macAddress,
        'deviceType': deviceType.name,
        'status': status.name,
        'rssi': rssi,
        'batteryLevel': batteryLevel,
      };

  factory MedicalBluetoothDevice.fromJson(Map<String, dynamic> json) => MedicalBluetoothDevice(
        deviceId: json['deviceId'] ?? '',
        name: json['name'] ?? '',
        macAddress: json['macAddress'] ?? '',
        deviceType: SupportedMedicalDevice.values.firstWhere(
          (e) => e.name == json['deviceType'],
          orElse: () => SupportedMedicalDevice.pulseOximeter,
        ),
        status: ConnectionStatus.values.firstWhere(
          (e) => e.name == json['status'],
          orElse: () => ConnectionStatus.disconnected,
        ),
        rssi: json['rssi'] ?? -60,
        batteryLevel: json['batteryLevel'],
      );
}

class MedicalReading {
  final String readingId;
  final String deviceId;
  final SupportedMedicalDevice deviceType;
  final Map<String, dynamic> values; // e.g. {'systolic': 120, 'diastolic': 80}
  final String unit;
  final DateTime timestamp;
  final bool isAbnormal;

  MedicalReading({
    required this.readingId,
    required this.deviceId,
    required this.deviceType,
    required this.values,
    required this.unit,
    required this.timestamp,
    this.isAbnormal = false,
  });

  Map<String, dynamic> toJson() => {
        'readingId': readingId,
        'deviceId': deviceId,
        'deviceType': deviceType.name,
        'values': values,
        'unit': unit,
        'timestamp': timestamp.toIso8601String(),
        'isAbnormal': isAbnormal,
      };
}
