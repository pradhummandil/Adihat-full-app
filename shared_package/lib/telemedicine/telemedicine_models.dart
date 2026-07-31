import 'call_state.dart';

/// Consultation Type Enum
enum ConsultationType {
  video,
  audio,
}

/// Doctor Tele-Consultation Availability Model
class DoctorAvailability {
  final String doctorId;
  final String doctorName;
  final bool isAvailable;
  final String specialty;
  final String nextAvailableSlot;

  DoctorAvailability({
    required this.doctorId,
    required this.doctorName,
    required this.isAvailable,
    required this.specialty,
    required this.nextAvailableSlot,
  });

  Map<String, dynamic> toJson() => {
        'doctorId': doctorId,
        'doctorName': doctorName,
        'isAvailable': isAvailable,
        'specialty': specialty,
        'nextAvailableSlot': nextAvailableSlot,
      };

  factory DoctorAvailability.fromJson(Map<String, dynamic> json) => DoctorAvailability(
        doctorId: json['doctorId'] as String? ?? '',
        doctorName: json['doctorName'] as String? ?? '',
        isAvailable: json['isAvailable'] as bool? ?? true,
        specialty: json['specialty'] as String? ?? '',
        nextAvailableSlot: json['nextAvailableSlot'] as String? ?? '',
      );
}

/// Telemedicine Meeting Session Model
class TelemedicineMeeting {
  final String meetingId;
  final String appointmentId;
  final String doctorId;
  final String patientId;
  final ConsultationType consultationType;
  final String status; // created, waiting_room, active, completed, ended
  final int durationSeconds;
  final int waitingRoomCount;
  final String? recordingUrl;
  final String? callNotes;
  final String? prescriptionId;
  final String networkQuality; // EXCELLENT, GOOD, POOR
  final DateTime startTime;

  TelemedicineMeeting({
    required this.meetingId,
    required this.appointmentId,
    required this.doctorId,
    required this.patientId,
    this.consultationType = ConsultationType.video,
    required this.status,
    this.durationSeconds = 0,
    this.waitingRoomCount = 0,
    this.recordingUrl,
    this.callNotes,
    this.prescriptionId,
    this.networkQuality = 'EXCELLENT',
    required this.startTime,
  });

  Map<String, dynamic> toJson() => {
        'meetingId': meetingId,
        'appointmentId': appointmentId,
        'doctorId': doctorId,
        'patientId': patientId,
        'consultationType': consultationType.name,
        'status': status,
        'durationSeconds': durationSeconds,
        'waitingRoomCount': waitingRoomCount,
        'recordingUrl': recordingUrl,
        'callNotes': callNotes,
        'prescriptionId': prescriptionId,
        'networkQuality': networkQuality,
        'startTime': startTime.toIso8601String(),
      };
}

/// In-Call Chat Message Model (with Image Sharing)
class InCallChatMessage {
  final String messageId;
  final String senderId;
  final String senderName;
  final String text;
  final String? imageUrl;
  final DateTime timestamp;

  InCallChatMessage({
    required this.messageId,
    required this.senderId,
    required this.senderName,
    required this.text,
    this.imageUrl,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
        'messageId': messageId,
        'senderId': senderId,
        'senderName': senderName,
        'text': text,
        'imageUrl': imageUrl,
        'timestamp': timestamp.toIso8601String(),
      };
}

/// In-Call Digital Prescription Model
class InCallPrescription {
  final String prescriptionId;
  final String meetingId;
  final String patientId;
  final String doctorId;
  final List<Map<String, String>> medications;
  final String instructions;
  final DateTime createdAt;

  InCallPrescription({
    required this.prescriptionId,
    required this.meetingId,
    required this.patientId,
    required this.doctorId,
    required this.medications,
    required this.instructions,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'prescriptionId': prescriptionId,
        'meetingId': meetingId,
        'patientId': patientId,
        'doctorId': doctorId,
        'medications': medications,
        'instructions': instructions,
        'createdAt': createdAt.toIso8601String(),
      };
}

/// Call Recording Metadata Model
class CallRecordingMetadata {
  final String recordingId;
  final String meetingId;
  final int durationSeconds;
  final String storageUrl;
  final double fileSizeMB;
  final DateTime recordedAt;

  CallRecordingMetadata({
    required this.recordingId,
    required this.meetingId,
    required this.durationSeconds,
    required this.storageUrl,
    required this.fileSizeMB,
    required this.recordedAt,
  });

  Map<String, dynamic> toJson() => {
        'recordingId': recordingId,
        'meetingId': meetingId,
        'durationSeconds': durationSeconds,
        'storageUrl': storageUrl,
        'fileSizeMB': fileSizeMB,
        'recordedAt': recordedAt.toIso8601String(),
      };
}

class MeetingParticipant {
  final String participantId;
  final String name;
  final ParticipantRole role;
  final ParticipantStatus status;
  final bool isAudioMuted;
  final bool isVideoMuted;

  MeetingParticipant({
    required this.participantId,
    required this.name,
    required this.role,
    this.status = ParticipantStatus.invited,
    this.isAudioMuted = false,
    this.isVideoMuted = false,
  });

  Map<String, dynamic> toJson() => {
        'participantId': participantId,
        'name': name,
        'role': role.name,
        'status': status.name,
        'isAudioMuted': isAudioMuted,
        'isVideoMuted': isVideoMuted,
      };
}

class VideoConsultation {
  final String meetingId;
  final String appointmentId;
  final String doctorId;
  final String patientId;
  final String status;
  final DateTime startTime;
  final DateTime? endTime;

  VideoConsultation({
    required this.meetingId,
    required this.appointmentId,
    required this.doctorId,
    required this.patientId,
    required this.status,
    required this.startTime,
    this.endTime,
  });

  Map<String, dynamic> toJson() => {
        'meetingId': meetingId,
        'appointmentId': appointmentId,
        'doctorId': doctorId,
        'patientId': patientId,
        'status': status,
        'startTime': startTime.toIso8601String(),
        'endTime': endTime?.toIso8601String(),
      };
}

class ConsultationRoom {
  final String roomId;
  final String meetingId;
  final List<MeetingParticipant> participants;
  final String roomToken;

  ConsultationRoom({
    required this.roomId,
    required this.meetingId,
    required this.participants,
    required this.roomToken,
  });
}

class CallLog {
  final String logId;
  final String meetingId;
  final String durationFormatted;
  final DateTime timestamp;

  CallLog({
    required this.logId,
    required this.meetingId,
    required this.durationFormatted,
    required this.timestamp,
  });
}

class ChatMessage {
  final String chatId;
  final String meetingId;
  final String senderName;
  final String text;
  final DateTime timestamp;

  ChatMessage({
    required this.chatId,
    required this.meetingId,
    required this.senderName,
    required this.text,
    required this.timestamp,
  });
}

class RecordingMetadata {
  final String recordingId;
  final String meetingId;
  final String recordingUrl;
  final int durationSeconds;

  RecordingMetadata({
    required this.recordingId,
    required this.meetingId,
    required this.recordingUrl,
    required this.durationSeconds,
  });
}

class MeetingInvitation {
  final String invitationId;
  final String meetingId;
  final String recipientId;
  final String meetingLink;

  MeetingInvitation({
    required this.invitationId,
    required this.meetingId,
    required this.recipientId,
    required this.meetingLink,
  });
}
