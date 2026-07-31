class DoctorCertificateItem {
  final String certificateId;
  final String patientId;
  final String doctorId;
  final String certificateType; // medical_leave, fitness, disability
  final String diagnosis;
  final int leaveDaysRecommended;
  final String signatureHash;
  final DateTime issuedDate;

  DoctorCertificateItem({
    required this.certificateId,
    required this.patientId,
    required this.doctorId,
    required this.certificateType,
    required this.diagnosis,
    required this.leaveDaysRecommended,
    required this.signatureHash,
    required this.issuedDate,
  });

  Map<String, dynamic> toJson() => {
        'certificateId': certificateId,
        'patientId': patientId,
        'doctorId': doctorId,
        'certificateType': certificateType,
        'diagnosis': diagnosis,
        'leaveDaysRecommended': leaveDaysRecommended,
        'signatureHash': signatureHash,
        'issuedDate': issuedDate.toIso8601String(),
      };
}
