class ClinicalProfile {
  final String patientId;
  final String bloodGroup;
  final double heightCm;
  final double weightKg;
  final double bmi;
  final String organDonorStatus;

  ClinicalProfile({
    required this.patientId,
    required this.bloodGroup,
    required this.heightCm,
    required this.weightKg,
    required this.bmi,
    this.organDonorStatus = 'NO',
  });

  Map<String, dynamic> toJson() => {
        'patientId': patientId,
        'bloodGroup': bloodGroup,
        'heightCm': heightCm,
        'weightKg': weightKg,
        'bmi': bmi,
        'organDonorStatus': organDonorStatus,
      };
}
