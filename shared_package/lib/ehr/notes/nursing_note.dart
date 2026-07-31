class NursingNoteItem {
  final String noteId;
  final String patientId;
  final String nurseId;
  final String shift; // morning, evening, night
  final String vitalSummary;
  final String careProvided;
  final DateTime timestamp;

  NursingNoteItem({
    required this.noteId,
    required this.patientId,
    required this.nurseId,
    required this.shift,
    required this.vitalSummary,
    required this.careProvided,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
        'noteId': noteId,
        'patientId': patientId,
        'nurseId': nurseId,
        'shift': shift,
        'vitalSummary': vitalSummary,
        'careProvided': careProvided,
        'timestamp': timestamp.toIso8601String(),
      };
}
