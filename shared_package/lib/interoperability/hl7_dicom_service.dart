import 'package:flutter/foundation.dart';

class Hl7DicomService {
  /// Maps HL7 v2 Message Types (ADT, ORM, ORU, SIU)
  static String generateHl7Message(String messageType, String patientId, String details) {
    final timestamp = DateTime.now().toIso8601String();
    debugPrint('🏥 [HL7_INTEGRATION] Generated $messageType for $patientId');
    return 'MSH|^~\\&|ADIHAT_HIS|CENTRAL|$messageType|$timestamp\nPID|1||$patientId||$details';
  }

  /// Launch Hook for DICOM PACS Viewer (CT, MRI, X-Ray, Ultrasound)
  static String getDicomViewerUrl(String studyInstanceUid) {
    return 'https://pacs.adihat.health/viewer?studyUid=$studyInstanceUid';
  }

  /// Generates FHIR / DICOM Study Reference URL
  static String generateDicomStudyReference(String studyInstanceUid) {
    return 'dicom://pacs.adihat.health/studies/$studyInstanceUid';
  }
}
