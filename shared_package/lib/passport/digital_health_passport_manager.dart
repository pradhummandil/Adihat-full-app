import 'package:flutter/foundation.dart';
import 'digital_health_passport_model.dart';
import '../security/communication_security_manager.dart';

class DigitalHealthPassportManager {
  static Future<DigitalHealthPassportModel> generatePassport(String patientId) async {
    debugPrint('DigitalHealthPassportManager: Synthesizing Digital Health Passport for $patientId');

    final payloadString = 'PATIENT:$patientId|BLOOD:O+|ALLERGIES:Penicillin|DONOR:YES';
    final encryptedPayload = CommunicationSecurityManager.encryptPayload(payloadString, 'PASSPORT_SECRET_KEY_256');

    return DigitalHealthPassportModel(
      passportId: 'PASSPORT-$patientId',
      patientId: patientId,
      fullName: 'Prashant Pradhan',
      bloodGroup: 'O+',
      allergies: ['Penicillin (Severe Rash)'],
      chronicDiseases: ['Essential Hypertension (ICD I10)'],
      currentMedicines: ['Amlodipine 5mg OD'],
      insurancePolicyNumber: 'STAR-HLTH-99214',
      emergencyContactPhone: '+91 98765 43210',
      isOrganDonor: true,
      vaccinationStatus: 'FULLY_VACCINATED_COVID_FLU',
      encryptedPassportPayload: encryptedPayload,
      lastUpdated: DateTime.now(),
    );
  }

  static String generateEmergencyQrCode(DigitalHealthPassportModel passport) {
    return 'ADIHAT_EMERGENCY_PASSPORT://${passport.patientId}/${passport.encryptedPassportPayload}';
  }
}
