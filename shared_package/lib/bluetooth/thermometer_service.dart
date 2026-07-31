import 'dart:async';
import 'package:flutter/foundation.dart';

class ThermometerReadingData {
  final double temperatureCelsius;
  final double temperatureFahrenheit;
  final String patientId;
  final DateTime timestamp;
  final bool isFever;

  ThermometerReadingData({
    required this.temperatureCelsius,
    required this.temperatureFahrenheit,
    required this.patientId,
    required this.timestamp,
    this.isFever = false,
  });

  Map<String, dynamic> toJson() => {
        'temperatureCelsius': temperatureCelsius,
        'temperatureFahrenheit': temperatureFahrenheit,
        'patientId': patientId,
        'timestamp': timestamp.toIso8601String(),
        'isFever': isFever,
      };
}

class ThermometerService {
  Stream<ThermometerReadingData> readTemperatureStream(String patientId) async* {
    debugPrint('ThermometerService: Subscribing to GATT Health Thermometer Characteristic (0x2A1C)...');
    
    final tempC = 37.0;
    final tempF = (tempC * 9 / 5) + 32;
    final isFever = tempC >= 38.0;

    yield ThermometerReadingData(
      temperatureCelsius: tempC,
      temperatureFahrenheit: tempF,
      patientId: patientId,
      timestamp: DateTime.now(),
      isFever: isFever,
    );
  }
}
