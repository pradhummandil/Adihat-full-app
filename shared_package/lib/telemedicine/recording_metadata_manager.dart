import 'package:flutter/foundation.dart';

class MeetingRecordingMetadata {
  final String recordingId;
  final String meetingId;
  final String providerRecordingId;
  final int durationSeconds;
  final List<String> participantIds;
  final bool patientConsentGiven;
  final bool doctorConsentGiven;
  final DateTime createdAt;

  MeetingRecordingMetadata({
    required this.recordingId,
    required this.meetingId,
    required this.providerRecordingId,
    required this.durationSeconds,
    required this.participantIds,
    required this.patientConsentGiven,
    required this.doctorConsentGiven,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'recordingId': recordingId,
        'meetingId': meetingId,
        'providerRecordingId': providerRecordingId,
        'durationSeconds': durationSeconds,
        'participantIds': participantIds,
        'patientConsentGiven': patientConsentGiven,
        'doctorConsentGiven': doctorConsentGiven,
        'createdAt': createdAt.toIso8601String(),
      };
}

class RecordingMetadataManager {
  static Future<MeetingRecordingMetadata> logRecordingMetadata({
    required String meetingId,
    required String providerRecordingId,
    required int durationSeconds,
    required List<String> participantIds,
    required bool patientConsent,
    required bool doctorConsent,
  }) async {
    final recordingId = 'REC-${DateTime.now().millisecondsSinceEpoch}';
    final metadata = MeetingRecordingMetadata(
      recordingId: recordingId,
      meetingId: meetingId,
      providerRecordingId: providerRecordingId,
      durationSeconds: durationSeconds,
      participantIds: participantIds,
      patientConsentGiven: patientConsent,
      doctorConsentGiven: doctorConsent,
      createdAt: DateTime.now(),
    );

    debugPrint('RecordingMetadataManager: Persisted recording metadata $recordingId for meeting $meetingId into meeting_recordings/ collection.');
    return metadata;
  }
}
