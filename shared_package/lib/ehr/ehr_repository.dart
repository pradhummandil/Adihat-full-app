import 'package:flutter/foundation.dart';
import 'ehr_models.dart';

class SharedEhrRepository {
  Future<LongitudinalEhrRecord?> getEhrRecord(String patientId) async {
    debugPrint('SharedEhrRepository: Fetching longitudinal EHR for $patientId');
    return LongitudinalEhrRecord(
      ehrId: 'EHR-$patientId',
      patientId: patientId,
      lastUpdated: DateTime.now(),
    );
  }

  Future<bool> saveEhrRecord(LongitudinalEhrRecord record) async {
    debugPrint('SharedEhrRepository: Persisting longitudinal EHR ${record.ehrId} for ${record.patientId}');
    return true;
  }
}
