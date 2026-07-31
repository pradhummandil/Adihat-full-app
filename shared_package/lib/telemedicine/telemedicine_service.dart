import 'package:flutter/foundation.dart';
import 'telemedicine_models.dart';
import 'meeting_repository.dart';

class SharedTelemedicineService {
  final MeetingRepository _repository = MeetingRepository();

  Future<VideoConsultation> startConsultation(String appointmentId, String doctorId, String patientId) {
    return _repository.createMeeting(
      appointmentId: appointmentId,
      doctorId: doctorId,
      patientId: patientId,
    );
  }
}

/// Comprehensive Telemedicine Core Service for Shared Core Platform
class TelemedicinePlatformService {
  static final List<InCallChatMessage> _chatMessages = [
    InCallChatMessage(
      messageId: 'MSG-1',
      senderId: 'DOC-101',
      senderName: 'Dr. Sarah Jenkins',
      text: 'Good afternoon, Robert. How have your blood pressure readings been this week?',
      timestamp: DateTime.now().subtract(const Duration(minutes: 10)),
    ),
    InCallChatMessage(
      messageId: 'MSG-2',
      senderId: 'PADHE35100',
      senderName: 'Robert Chen',
      text: 'Hello Dr. Jenkins! My morning BP was 138/86. Here is my latest ECG waveform image.',
      imageUrl: 'https://storage.adihat.health/samples/ecg_sample.png',
      timestamp: DateTime.now().subtract(const Duration(minutes: 8)),
    ),
  ];

  static Future<TelemedicineMeeting> createMeeting({
    required String appointmentId,
    required String doctorId,
    required String patientId,
    ConsultationType type = ConsultationType.video,
  }) async {
    final meetingId = 'MTG-${DateTime.now().millisecondsSinceEpoch}';
    debugPrint('TelemedicinePlatformService: Created ${type.name} meeting $meetingId');

    return TelemedicineMeeting(
      meetingId: meetingId,
      appointmentId: appointmentId,
      doctorId: doctorId,
      patientId: patientId,
      consultationType: type,
      status: 'active',
      durationSeconds: 0,
      waitingRoomCount: 0,
      networkQuality: 'EXCELLENT',
      startTime: DateTime.now(),
    );
  }

  static Future<DoctorAvailability> getDoctorAvailability(String doctorId) async {
    return DoctorAvailability(
      doctorId: doctorId,
      doctorName: 'Dr. Sarah Jenkins, MD',
      isAvailable: true,
      specialty: 'Cardiology & Tele-ICU',
      nextAvailableSlot: 'Today 15:30 PM',
    );
  }

  static Future<List<InCallChatMessage>> getChatMessages(String meetingId) async {
    return _chatMessages;
  }

  static Future<InCallChatMessage> sendInCallChatMessage({
    required String meetingId,
    required String senderId,
    required String senderName,
    required String text,
    String? imageUrl,
  }) async {
    final msg = InCallChatMessage(
      messageId: 'MSG-${DateTime.now().millisecondsSinceEpoch}',
      senderId: senderId,
      senderName: senderName,
      text: text,
      imageUrl: imageUrl,
      timestamp: DateTime.now(),
    );

    _chatMessages.add(msg);
    debugPrint('TelemedicinePlatformService: Sent chat message in $meetingId: $text');
    return msg;
  }

  static Future<InCallPrescription> createInCallPrescription({
    required String meetingId,
    required String patientId,
    required String doctorId,
    required List<Map<String, String>> medications,
    required String instructions,
  }) async {
    final rx = InCallPrescription(
      prescriptionId: 'RX-${DateTime.now().millisecondsSinceEpoch}',
      meetingId: meetingId,
      patientId: patientId,
      doctorId: doctorId,
      medications: medications,
      instructions: instructions,
      createdAt: DateTime.now(),
    );

    debugPrint('TelemedicinePlatformService: Issued in-call prescription ${rx.prescriptionId}');
    return rx;
  }

  static Future<CallRecordingMetadata> getCallRecordingMetadata(String meetingId) async {
    return CallRecordingMetadata(
      recordingId: 'REC-9901',
      meetingId: meetingId,
      durationSeconds: 865,
      storageUrl: 'https://storage.adihat.health/recordings/$meetingId.mp4',
      fileSizeMB: 142.8,
      recordedAt: DateTime.now().subtract(const Duration(hours: 2)),
    );
  }

  static Future<List<TelemedicineMeeting>> getCallHistory(String patientId) async {
    return [
      TelemedicineMeeting(
        meetingId: 'MTG-1001',
        appointmentId: 'APT-9001',
        doctorId: 'DOC-101',
        patientId: patientId,
        consultationType: ConsultationType.video,
        status: 'completed',
        durationSeconds: 865,
        recordingUrl: 'https://storage.adihat.health/recordings/MTG-1001.mp4',
        callNotes: 'Cardiology follow-up. Vital parameters stable. Continue Amlodipine 5mg.',
        prescriptionId: 'RX-8801',
        networkQuality: 'EXCELLENT',
        startTime: DateTime.now().subtract(const Duration(days: 1)),
      ),
      TelemedicineMeeting(
        meetingId: 'MTG-1002',
        appointmentId: 'APT-9002',
        doctorId: 'DOC-104',
        patientId: patientId,
        consultationType: ConsultationType.audio,
        status: 'completed',
        durationSeconds: 520,
        recordingUrl: 'https://storage.adihat.health/recordings/MTG-1002.mp3',
        callNotes: 'Audio triage consultation for post-surgical wound inspection.',
        networkQuality: 'GOOD',
        startTime: DateTime.now().subtract(const Duration(days: 5)),
      ),
    ];
  }
}
