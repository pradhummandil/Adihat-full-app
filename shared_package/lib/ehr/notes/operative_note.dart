class OperativeNoteItem {
  final String noteId;
  final String patientId;
  final String surgeonId;
  final String procedureName;
  final String preOpDiagnosis;
  final String postOpDiagnosis;
  final String findings;
  final String surgicalTechnique;
  final String estimatedBloodLoss;
  final String? signatureHash;
  final DateTime operationDate;

  OperativeNoteItem({
    required this.noteId,
    required this.patientId,
    required this.surgeonId,
    required this.procedureName,
    required this.preOpDiagnosis,
    required this.postOpDiagnosis,
    required this.findings,
    required this.surgicalTechnique,
    required this.estimatedBloodLoss,
    this.signatureHash,
    required this.operationDate,
  });

  Map<String, dynamic> toJson() => {
        'noteId': noteId,
        'patientId': patientId,
        'surgeonId': surgeonId,
        'procedureName': procedureName,
        'preOpDiagnosis': preOpDiagnosis,
        'postOpDiagnosis': postOpDiagnosis,
        'findings': findings,
        'surgicalTechnique': surgicalTechnique,
        'estimatedBloodLoss': estimatedBloodLoss,
        'signatureHash': signatureHash,
        'operationDate': operationDate.toIso8601String(),
      };
}
