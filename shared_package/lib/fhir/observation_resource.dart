class FhirObservationResource {
  static Map<String, dynamic> toFhirJson({
    required String observationId,
    required String patientId,
    required String code, // e.g. HbA1c
    required String value, // e.g. 7.4
    required String unit, // e.g. %
  }) {
    return {
      'resourceType': 'Observation',
      'id': observationId,
      'status': 'final',
      'subject': {'reference': 'Patient/$patientId'},
      'code': {
        'text': code,
      },
      'valueQuantity': {
        'value': double.tryParse(value) ?? 0.0,
        'unit': unit,
      },
    };
  }
}
