class ReferralNoteItem {
  final String referralId;
  final String patientId;
  final String referringDoctorId;
  final String referredSpecialty;
  final String reasonForReferral;
  final String clinicalSummary;
  final String? signatureHash;
  final DateTime referralDate;

  ReferralNoteItem({
    required this.referralId,
    required this.patientId,
    required this.referringDoctorId,
    required this.referredSpecialty,
    required this.reasonForReferral,
    required this.clinicalSummary,
    this.signatureHash,
    required this.referralDate,
  });

  Map<String, dynamic> toJson() => {
        'referralId': referralId,
        'patientId': patientId,
        'referringDoctorId': referringDoctorId,
        'referredSpecialty': referredSpecialty,
        'reasonForReferral': reasonForReferral,
        'clinicalSummary': clinicalSummary,
        'signatureHash': signatureHash,
        'referralDate': referralDate.toIso8601String(),
      };
}
