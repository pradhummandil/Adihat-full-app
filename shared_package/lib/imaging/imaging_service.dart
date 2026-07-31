import 'imaging_models.dart';
import 'imaging_repository.dart';

class SharedImagingService {
  final SharedImagingRepository _repository = SharedImagingRepository();

  Future<List<DicomStudyModel>> getPatientImagingStudies(String patientId) {
    return _repository.getPatientStudies(patientId);
  }

  Future<RadiologyReportModel?> getStudyRadiologyReport(String studyUid) {
    return _repository.getReportByStudyUid(studyUid);
  }
}
