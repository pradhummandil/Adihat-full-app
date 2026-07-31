class ProgressNoteItem {
  final String noteId;
  final String consultationId;
  final String doctorId;
  final String clinicalObservation;
  final String planAdjustment;
  final int version;
  final String? signatureHash;
  final DateTime updatedAt;

  ProgressNoteItem({
    required this.noteId,
    required this.consultationId,
    required this.doctorId,
    required this.clinicalObservation,
    required this.planAdjustment,
    this.version = 1,
    this.signatureHash,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
        'noteId': noteId,
        'consultationId': consultationId,
        'doctorId': doctorId,
        'clinicalObservation': clinicalObservation,
        'planAdjustment': planAdjustment,
        'version': version,
        'signatureHash': signatureHash,
        'updatedAt': updatedAt.toIso8601String(),
      };
}
