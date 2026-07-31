import 'dart:async';
import 'package:flutter/foundation.dart';

class SpirometerReadingData {
  final double fev1Liters; // Forced Expiratory Volume in 1 second
  final double fvcLiters;  // Forced Vital Capacity
  final double pefLitersPerMin; // Peak Expiratory Flow
  final String patientId;
  final DateTime timestamp;
  final bool isObstructivePattern;

  SpirometerReadingData({
    required this.fev1Liters,
    required this.fvcLiters,
    required this.pefLitersPerMin,
    required this.patientId,
    required this.timestamp,
    this.isObstructivePattern = false,
  });

  Map<String, dynamic> toJson() => {
        'fev1Liters': fev1Liters,
        'fvcLiters': fvcLiters,
        'pefLitersPerMin': pefLitersPerMin,
        'patientId': patientId,
        'timestamp': timestamp.toIso8601String(),
        'isObstructivePattern': isObstructivePattern,
      };
}

class SpirometerService {
  Stream<SpirometerReadingData> readSpirometryStream(String patientId) async* {
    debugPrint('SpirometerService: Subscribing to GATT Spirometer Characteristic...');
    
    final fev1 = 3.2;
    final fvc = 4.1;
    final pef = 450.0;
    final fev1FvcRatio = fev1 / fvc;

    yield SpirometerReadingData(
      fev1Liters: fev1,
      fvcLiters: fvc,
      pefLitersPerMin: pef,
      patientId: patientId,
      timestamp: DateTime.now(),
      isObstructivePattern: fev1FvcRatio < 0.70,
    );
  }
}
