class SoapNoteItem {
  final String noteId;
  final String consultationId;
  final String doctorId;
  final String subjective;
  final String objective;
  final String assessment;
  final String plan;
  final int version;
  final String? signatureHash;
  final DateTime updatedAt;

  SoapNoteItem({
    required this.noteId,
    required this.consultationId,
    required this.doctorId,
    required this.subjective,
    required this.objective,
    required this.assessment,
    required this.plan,
    this.version = 1,
    this.signatureHash,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
        'noteId': noteId,
        'consultationId': consultationId,
        'doctorId': doctorId,
        'subjective': subjective,
        'objective': objective,
        'assessment': assessment,
        'plan': plan,
        'version': version,
        'signatureHash': signatureHash,
        'updatedAt': updatedAt.toIso8601String(),
      };
}
