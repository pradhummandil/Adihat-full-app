import 'dart:async';
import 'package:flutter/foundation.dart';

enum AuscultationPosition { aortic, pulmonic, tricuspid, mitral }

class StethoscopeRecordingData {
  final String recordingId;
  final String patientId;
  final AuscultationPosition position;
  final String audioFileUrl;
  final int durationSeconds;
  final DateTime timestamp;
  final String? doctorPlaybackNotes;

  StethoscopeRecordingData({
    required this.recordingId,
    required this.patientId,
    required this.position,
    required this.audioFileUrl,
    required this.durationSeconds,
    required this.timestamp,
    this.doctorPlaybackNotes,
  });

  Map<String, dynamic> toJson() => {
        'recordingId': recordingId,
        'patientId': patientId,
        'position': position.name,
        'audioFileUrl': audioFileUrl,
        'durationSeconds': durationSeconds,
        'timestamp': timestamp.toIso8601String(),
        'doctorPlaybackNotes': doctorPlaybackNotes,
      };
}

class StethoscopeService {
  Future<StethoscopeRecordingData> recordHeartSound({
    required String patientId,
    required AuscultationPosition position,
    required int durationSeconds,
  }) async {
    debugPrint('StethoscopeService: Recording digital heart sound at ${position.name} position for $durationSeconds seconds...');
    await Future.delayed(Duration(seconds: durationSeconds > 3 ? 3 : durationSeconds));

    final nowMs = DateTime.now().millisecondsSinceEpoch;
    return StethoscopeRecordingData(
      recordingId: 'STETH-$nowMs',
      patientId: patientId,
      position: position,
      audioFileUrl: 'https://storage.adihat.health/stethoscope/heart_sound_$nowMs.wav',
      durationSeconds: durationSeconds,
      timestamp: DateTime.now(),
    );
  }

  String getDoctorPlaybackUrl(String recordingId) {
    return 'https://storage.adihat.health/stethoscope/playback/$recordingId';
  }
}
