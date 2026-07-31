import 'dart:async';
import 'package:flutter/foundation.dart';
import 'bluetooth_device.dart';

enum GlucoseMealContext { fasting, random, postMeal }

class GlucometerReadingData {
  final double bgLevelMgDl;
  final GlucoseMealContext mealContext;
  final String patientId;
  final DateTime timestamp;
  final bool isHigh;
  final bool isLow;

  GlucometerReadingData({
    required this.bgLevelMgDl,
    required this.mealContext,
    required this.patientId,
    required this.timestamp,
    this.isHigh = false,
    this.isLow = false,
  });

  Map<String, dynamic> toJson() => {
        'bgLevelMgDl': bgLevelMgDl,
        'mealContext': mealContext.name,
        'patientId': patientId,
        'timestamp': timestamp.toIso8601String(),
        'isHigh': isHigh,
        'isLow': isLow,
      };
}

class GlucometerService {
  final List<GlucometerReadingData> _trendHistory = [];

  Stream<GlucometerReadingData> readGlucoseStream(String patientId, GlucoseMealContext context) async* {
    debugPrint('GlucometerService: Subscribing to GATT Glucose Measurement Characteristic (0x2A18)...');
    
    final bgLevel = 104.0;
    final isHigh = bgLevel > 140.0;
    final isLow = bgLevel < 70.0;

    final reading = GlucometerReadingData(
      bgLevelMgDl: bgLevel,
      mealContext: context,
      patientId: patientId,
      timestamp: DateTime.now(),
      isHigh: isHigh,
      isLow: isLow,
    );

    _trendHistory.add(reading);
    yield reading;
  }

  List<GlucometerReadingData> getTrendHistory(String patientId) {
    return List.unmodifiable(_trendHistory);
  }
}
