class DischargeSummaryItem {
  final String summaryId;
  final String admissionId;
  final String patientId;
  final String doctorId;
  final String admissionDiagnosis;
  final String dischargeDiagnosis;
  final String hospitalCourse;
  final String dischargeMedications;
  final String followUpInstructions;
  final String? signatureHash;
  final DateTime dischargeDate;

  DischargeSummaryItem({
    required this.summaryId,
    required this.admissionId,
    required this.patientId,
    required this.doctorId,
    required this.admissionDiagnosis,
    required this.dischargeDiagnosis,
    required this.hospitalCourse,
    required this.dischargeMedications,
    required this.followUpInstructions,
    this.signatureHash,
    required this.dischargeDate,
  });

  Map<String, dynamic> toJson() => {
        'summaryId': summaryId,
        'admissionId': admissionId,
        'patientId': patientId,
        'doctorId': doctorId,
        'admissionDiagnosis': admissionDiagnosis,
        'dischargeDiagnosis': dischargeDiagnosis,
        'hospitalCourse': hospitalCourse,
        'dischargeMedications': dischargeMedications,
        'followUpInstructions': followUpInstructions,
        'signatureHash': signatureHash,
        'dischargeDate': dischargeDate.toIso8601String(),
      };
}
