import 'package:flutter/foundation.dart';
import 'imaging_models.dart';

class SharedImagingRepository {
  Future<List<DicomStudyModel>> getPatientStudies(String patientId) async {
    debugPrint('SharedImagingRepository: Fetching PACS DICOM studies for $patientId');
    return [
      DicomStudyModel(
        studyInstanceUid: '1.2.840.113619.2.55.3.28311',
        patientId: patientId,
        accessionNumber: 'ACC-9001',
        studyDescription: 'CT Thorax / Chest High Resolution',
        modality: 'CT',
        referringPhysician: 'Dr. John Doe',
        studyDate: DateTime.now().subtract(const Duration(days: 4)),
      ),
    ];
  }

  Future<RadiologyReportModel?> getReportByStudyUid(String studyUid) async {
    debugPrint('SharedImagingRepository: Fetching Radiology Report for study $studyUid');
    return RadiologyReportModel(
      reportId: 'RAD-${DateTime.now().millisecondsSinceEpoch}',
      studyInstanceUid: studyUid,
      patientId: 'PADHE35100',
      radiologistId: 'RAD-101',
      findings: 'Lungs are clear without focal consolidation. No pleural effusion.',
      impression: 'Normal HRCT Chest Examination.',
      reportDate: DateTime.now(),
    );
  }
}
