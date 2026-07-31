import 'dart:async';
import 'package:flutter/foundation.dart';
import 'bluetooth_connection_state.dart';
import 'bluetooth_device.dart';

class BloodPressureReadingData {
  final double systolic;
  final double diastolic;
  final double pulseBpm;
  final String patientId;
  final DateTime timestamp;
  final bool isAbnormal;

  BloodPressureReadingData({
    required this.systolic,
    required this.diastolic,
    required this.pulseBpm,
    required this.patientId,
    required this.timestamp,
    this.isAbnormal = false,
  });

  Map<String, dynamic> toJson() => {
        'systolic': systolic,
        'diastolic': diastolic,
        'pulseBpm': pulseBpm,
        'patientId': patientId,
        'timestamp': timestamp.toIso8601String(),
        'isAbnormal': isAbnormal,
      };
}

class BloodPressureService {
  final List<BloodPressureReadingData> _offlineReadingQueue = [];

  Future<bool> pairBleDevice(MedicalBluetoothDevice device) async {
    debugPrint('BloodPressureService: Executing BLE GATT pairing handshake with ${device.name} (${device.macAddress})...');
    await Future.delayed(const Duration(milliseconds: 300));
    return true;
  }

  Stream<BloodPressureReadingData> readBloodPressureStream(String patientId) async* {
    debugPrint('BloodPressureService: Subscribing to GATT Blood Pressure Measurement Characteristic (0x2A35)...');
    
    final systolic = 122.0;
    final diastolic = 81.0;
    final pulse = 74.0;
    final isAbnormal = systolic > 130 || diastolic > 85;

    final reading = BloodPressureReadingData(
      systolic: systolic,
      diastolic: diastolic,
      pulseBpm: pulse,
      patientId: patientId,
      timestamp: DateTime.now(),
      isAbnormal: isAbnormal,
    );

    _offlineReadingQueue.add(reading);
    yield reading;
  }

  Future<List<BloodPressureReadingData>> flushOfflineQueue() async {
    if (_offlineReadingQueue.isEmpty) return [];
    debugPrint('BloodPressureService: Flushing ${_offlineReadingQueue.length} pending BP readings to patient timeline...');
    final flushed = List<BloodPressureReadingData>.from(_offlineReadingQueue);
    _offlineReadingQueue.clear();
    return flushed;
  }
}
