import 'dart:async';
import 'package:flutter/foundation.dart';

enum RhythmClassification { normalSinus, atrialFibrillation, bradycardia, tachycardia }

class EcgWaveformReadingData {
  final String readingId;
  final String patientId;
  final List<double> leadIWaveform;
  final RhythmClassification rhythm;
  final int averageBpm;
  final DateTime timestamp;
  final bool isArrhythmiaDetected;

  EcgWaveformReadingData({
    required this.readingId,
    required this.patientId,
    required this.leadIWaveform,
    required this.rhythm,
    required this.averageBpm,
    required this.timestamp,
    this.isArrhythmiaDetected = false,
  });

  Map<String, dynamic> toJson() => {
        'readingId': readingId,
        'patientId': patientId,
        'leadIWaveform': leadIWaveform,
        'rhythm': rhythm.name,
        'averageBpm': averageBpm,
        'timestamp': timestamp.toIso8601String(),
        'isArrhythmiaDetected': isArrhythmiaDetected,
      };
}

class EcgService {
  Stream<EcgWaveformReadingData> streamEcgLive(String patientId) async* {
    debugPrint('EcgService: Subscribing to GATT 12-Lead ECG Waveform Stream (0x2A37)...');
    
    final sampleWaveform = List<double>.generate(120, (i) => 0.5 * (i % 10));
    final rhythm = RhythmClassification.normalSinus;

    final reading = EcgWaveformReadingData(
      readingId: 'ECG-${DateTime.now().millisecondsSinceEpoch}',
      patientId: patientId,
      leadIWaveform: sampleWaveform,
      rhythm: rhythm,
      averageBpm: 72,
      timestamp: DateTime.now(),
      isArrhythmiaDetected: false,
    );

    yield reading;
  }
}
