import 'package:flutter/foundation.dart';
import 'telemedicine_models.dart';

class MeetingRepository {
  Future<VideoConsultation> createMeeting({
    required String appointmentId,
    required String doctorId,
    required String patientId,
  }) async {
    final meetingId = 'MTG-${DateTime.now().millisecondsSinceEpoch}';
    debugPrint('MeetingRepository: Creating consultation room for appointment $appointmentId');
    return VideoConsultation(
      meetingId: meetingId,
      appointmentId: appointmentId,
      doctorId: doctorId,
      patientId: patientId,
      status: 'created',
      startTime: DateTime.now(),
    );
  }

  Future<ConsultationRoom> joinMeeting(String meetingId, String participantId) async {
    debugPrint('MeetingRepository: Participant $participantId joining meeting $meetingId');
    return ConsultationRoom(
      roomId: 'ROOM-$meetingId',
      meetingId: meetingId,
      participants: [],
      roomToken: 'TOKEN_JWT_$meetingId',
    );
  }
}
