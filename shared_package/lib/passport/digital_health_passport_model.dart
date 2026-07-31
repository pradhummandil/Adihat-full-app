class DigitalHealthPassportModel {
  final String passportId; // PASSPORT-PADHxxxxxx
  final String patientId; // PADHxxxxxx
  final String fullName;
  final String bloodGroup; // O+, A+, B+, AB-, etc.
  final List<String> allergies;
  final List<String> chronicDiseases;
  final List<String> currentMedicines;
  final String insurancePolicyNumber;
  final String emergencyContactPhone;
  final bool isOrganDonor;
  final String vaccinationStatus; // FULLY_VACCINATED
  final String encryptedPassportPayload; // Offline AES-256 Encrypted Payload
  final DateTime lastUpdated;

  DigitalHealthPassportModel({
    required this.passportId,
    required this.patientId,
    required this.fullName,
    required this.bloodGroup,
    required this.allergies,
    required this.chronicDiseases,
    required this.currentMedicines,
    required this.insurancePolicyNumber,
    required this.emergencyContactPhone,
    required this.isOrganDonor,
    required this.vaccinationStatus,
    required this.encryptedPassportPayload,
    required this.lastUpdated,
  });

  Map<String, dynamic> toJson() => {
        'passportId': passportId,
        'patientId': patientId,
        'fullName': fullName,
        'bloodGroup': bloodGroup,
        'allergies': allergies,
        'chronicDiseases': chronicDiseases,
        'currentMedicines': currentMedicines,
        'insurancePolicyNumber': insurancePolicyNumber,
        'emergencyContactPhone': emergencyContactPhone,
        'isOrganDonor': isOrganDonor,
        'vaccinationStatus': vaccinationStatus,
        'encryptedPassportPayload': encryptedPassportPayload,
        'lastUpdated': lastUpdated.toIso8601String(),
      };
}
