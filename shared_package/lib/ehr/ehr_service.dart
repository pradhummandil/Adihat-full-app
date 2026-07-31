import 'ehr_models.dart';
import 'ehr_repository.dart';

class SharedEhrService {
  final SharedEhrRepository _repository = SharedEhrRepository();

  Future<LongitudinalEhrRecord?> fetchPatientHealthRecord(String patientId) {
    return _repository.getEhrRecord(patientId);
  }

  Future<bool> updatePatientHealthRecord(LongitudinalEhrRecord record) {
    return _repository.saveEhrRecord(record);
  }
}
