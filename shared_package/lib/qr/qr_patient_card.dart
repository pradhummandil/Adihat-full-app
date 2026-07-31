class QrPatientCard {
  static String generateEmergencyQrPayload({
    required String patientId,
    required String name,
    required String bloodGroup,
    required List<String> allergies,
  }) {
    return 'ADIHAT-EMERGENCY-QR|$patientId|$name|$bloodGroup|Allergies:${allergies.join(",")}';
  }
}
