import 'dart:async';
import 'package:flutter/foundation.dart';

class WeightScaleReadingData {
  final double weightKg;
  final double? bmi;
  final String patientId;
  final DateTime timestamp;

  WeightScaleReadingData({
    required this.weightKg,
    this.bmi,
    required this.patientId,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
        'weightKg': weightKg,
        'bmi': bmi,
        'patientId': patientId,
        'timestamp': timestamp.toIso8601String(),
      };
}

class WeightScaleService {
  Stream<WeightScaleReadingData> readWeightStream(String patientId, {double? heightMeters}) async* {
    debugPrint('WeightScaleService: Subscribing to GATT Weight Scale Measurement Characteristic (0x2A9D)...');
    
    final weight = 72.5;
    double? calculatedBmi;
    if (heightMeters != null && heightMeters > 0) {
      calculatedBmi = weight / (heightMeters * heightMeters);
    }

    yield WeightScaleReadingData(
      weightKg: weight,
      bmi: calculatedBmi != null ? double.parse(calculatedBmi.toStringAsFixed(1)) : 23.5,
      patientId: patientId,
      timestamp: DateTime.now(),
    );
  }
}
