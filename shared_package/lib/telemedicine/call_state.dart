enum TelemedicineCallState {
  idle,
  creating,
  inviting,
  ringing,
  joining,
  connected,
  reconnecting,
  ended,
  failed,
}

enum ParticipantRole { doctor, patient, specialist, nurse, translator }
enum ParticipantStatus { invited, joining, connected, left, rejected }
