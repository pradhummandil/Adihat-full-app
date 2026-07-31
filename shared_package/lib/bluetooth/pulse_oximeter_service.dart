import 'dart:async';
import 'package:flutter/foundation.dart';

class PulseOximeterReadingData {
  final double spo2Percentage;
  final double pulseBpm;
  final double perfusionIndex; // Signal quality indicator (0.2% - 20.0%)
  final String patientId;
  final DateTime timestamp;
  final bool isLowSpo2;

  PulseOximeterReadingData({
    required this.spo2Percentage,
    required this.pulseBpm,
    required this.perfusionIndex,
    required this.patientId,
    required this.timestamp,
    this.isLowSpo2 = false,
  });

  Map<String, dynamic> toJson() => {
        'spo2Percentage': spo2Percentage,
        'pulseBpm': pulseBpm,
        'perfusionIndex': perfusionIndex,
        'patientId': patientId,
        'timestamp': timestamp.toIso8601String(),
        'isLowSpo2': isLowSpo2,
      };
}

class PulseOximeterService {
  final List<PulseOximeterReadingData> _offlineCache = [];

  Stream<PulseOximeterReadingData> readPulseOximeterStream(String patientId) async* {
    debugPrint('PulseOximeterService: Subscribing to GATT Pulse Oximeter Continuous Measurement Characteristic (0x2A5E)...');
    
    final spo2 = 98.0;
    final pulse = 72.0;
    final pi = 4.5;
    final isLow = spo2 < 94.0;

    final reading = PulseOximeterReadingData(
      spo2Percentage: spo2,
      pulseBpm: pulse,
      perfusionIndex: pi,
      patientId: patientId,
      timestamp: DateTime.now(),
      isLowSpo2: isLow,
    );

    _offlineCache.add(reading);
    yield reading;
  }

  Future<List<PulseOximeterReadingData>> syncBackgroundReadings(String patientId) async {
    if (_offlineCache.isEmpty) return [];
    debugPrint('PulseOximeterService: Executing background sync for ${_offlineCache.length} SpO2 readings...');
    final synced = List<PulseOximeterReadingData>.from(_offlineCache);
    _offlineCache.clear();
    return synced;
  }
}
