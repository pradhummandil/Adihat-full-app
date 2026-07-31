import '../models/unified_models.dart';

class FhirPatientResource {
  static Map<String, dynamic> toFhirJson(PatientModel patient) {
    return {
      'resourceType': 'Patient',
      'id': patient.patientId,
      'identifier': [
        {
          'system': 'https://adihat.health/patient-id',
          'value': patient.patientId,
        }
      ],
      'name': [
        {
          'text': patient.name,
        }
      ],
      'gender': patient.gender.toLowerCase(),
      'telecom': [
        {'system': 'phone', 'value': patient.phone},
        {'system': 'email', 'value': patient.email},
      ],
    };
  }
}
