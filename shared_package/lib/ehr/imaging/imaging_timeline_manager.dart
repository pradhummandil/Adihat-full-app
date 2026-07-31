import 'package:flutter/foundation.dart';
import '../../interoperability/hl7_dicom_service.dart';

class DiagnosticImagingStudy {
  final String studyId;
  final String studyInstanceUid;
  final String modality; // X-Ray, CT, MRI, PET, Ultrasound, Mammography
  final String bodyPart;
  final String radiologistImpression;
  final String requestingDoctor;
  final String pacsServerUrl;
  final int numberOfImages;
  final DateTime studyDate;

  DiagnosticImagingStudy({
    required this.studyId,
    required this.studyInstanceUid,
    required this.modality,
    required this.bodyPart,
    required this.radiologistImpression,
    required this.requestingDoctor,
    required this.pacsServerUrl,
    required this.numberOfImages,
    required this.studyDate,
  });

  Map<String, dynamic> toJson() => {
        'studyId': studyId,
        'studyInstanceUid': studyInstanceUid,
        'modality': modality,
        'bodyPart': bodyPart,
        'radiologistImpression': radiologistImpression,
        'requestingDoctor': requestingDoctor,
        'pacsServerUrl': pacsServerUrl,
        'numberOfImages': numberOfImages,
        'studyDate': studyDate.toIso8601String(),
      };
}

class ImagingTimelineManager {
  static Future<List<DiagnosticImagingStudy>> getPatientImagingTimeline(String patientId) async {
    debugPrint('ImagingTimelineManager: Querying DICOM PACS studies for $patientId');

    final dicomRef = Hl7DicomService.generateDicomStudyReference('1.2.840.113619.2.55.3.28311');

    return [
      DiagnosticImagingStudy(
        studyId: 'IMG-101',
        studyInstanceUid: '1.2.840.113619.2.55.3.28311',
        modality: 'CT',
        bodyPart: 'Chest / Thorax',
        radiologistImpression: 'No active pulmonary infiltrates. Clear lung fields.',
        requestingDoctor: 'Dr. John Doe',
        pacsServerUrl: dicomRef,
        numberOfImages: 240,
        studyDate: DateTime.now().subtract(const Duration(days: 5)),
      ),
      DiagnosticImagingStudy(
        studyId: 'IMG-102',
        studyInstanceUid: '1.2.840.113619.2.55.3.28312',
        modality: 'MRI',
        bodyPart: 'Brain / Lumbar Spine',
        radiologistImpression: 'Mild L4-L5 disc protrusion without spinal cord compression.',
        requestingDoctor: 'Dr. Jane Smith',
        pacsServerUrl: 'https://pacs.adihat.health/dicom/studies/1.2.840.113619.2.55.3.28312',
        numberOfImages: 180,
        studyDate: DateTime.now().subtract(const Duration(days: 45)),
      ),
    ];
  }
}
