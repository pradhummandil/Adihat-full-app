export 'instance_model.dart';
export 'series_model.dart';
export 'study_model.dart';

/// Imaging Modality Types
enum ImagingModality {
  xray,
  ct,
  mri,
  ultrasound,
}

/// DICOM Metadata Header Tags Model
class DicomMetadataHeader {
  final String studyInstanceUid;
  final String patientName;
  final String patientId;
  final String modality;
  final String institutionName;
  final String studyDate;
  final String kvp;
  final String exposure;
  final String sliceThickness;
  final String matrixSize;
  final int windowCenter;
  final int windowWidth;
  final String wadoRsUrl;

  DicomMetadataHeader({
    required this.studyInstanceUid,
    required this.patientName,
    required this.patientId,
    required this.modality,
    required this.institutionName,
    required this.studyDate,
    required this.kvp,
    required this.exposure,
    required this.sliceThickness,
    required this.matrixSize,
    this.windowCenter = 40,
    this.windowWidth = 400,
    required this.wadoRsUrl,
  });

  Map<String, dynamic> toJson() => {
        'studyInstanceUid': studyInstanceUid,
        'patientName': patientName,
        'patientId': patientId,
        'modality': modality,
        'institutionName': institutionName,
        'studyDate': studyDate,
        'kvp': kvp,
        'exposure': exposure,
        'sliceThickness': sliceThickness,
        'matrixSize': matrixSize,
        'windowCenter': windowCenter,
        'windowWidth': windowWidth,
        'wadoRsUrl': wadoRsUrl,
      };
}

/// DICOM Measurement & Annotation Item
class DicomAnnotationItem {
  final String annotationId;
  final String type; // distance, area, hu_density, freehand
  final String label;
  final String measurementValue;
  final DateTime createdAt;

  DicomAnnotationItem({
    required this.annotationId,
    required this.type,
    required this.label,
    required this.measurementValue,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'annotationId': annotationId,
        'type': type,
        'label': label,
        'measurementValue': measurementValue,
        'createdAt': createdAt.toIso8601String(),
      };
}

/// Gemini AI Imaging Radiomics Analysis Result Model
class AiImagingAnalysisResult {
  final String analysisId;
  final String studyUid;
  final List<Map<String, dynamic>> detectedAnomalies;
  final double confidenceScore;
  final String findingsSummary;
  final String recommendation;

  AiImagingAnalysisResult({
    required this.analysisId,
    required this.studyUid,
    required this.detectedAnomalies,
    required this.confidenceScore,
    required this.findingsSummary,
    required this.recommendation,
  });

  Map<String, dynamic> toJson() => {
        'analysisId': analysisId,
        'studyUid': studyUid,
        'detectedAnomalies': detectedAnomalies,
        'confidenceScore': confidenceScore,
        'findingsSummary': findingsSummary,
        'recommendation': recommendation,
      };
}

class RadiologyReportModel {
  final String reportId;
  final String studyInstanceUid;
  final String patientId;
  final String radiologistId;
  final String findings;
  final String impression;
  final DateTime reportDate;

  RadiologyReportModel({
    required this.reportId,
    required this.studyInstanceUid,
    required this.patientId,
    required this.radiologistId,
    required this.findings,
    required this.impression,
    required this.reportDate,
  });

  Map<String, dynamic> toJson() => {
        'reportId': reportId,
        'studyInstanceUid': studyInstanceUid,
        'patientId': patientId,
        'radiologistId': radiologistId,
        'findings': findings,
        'impression': impression,
        'reportDate': reportDate.toIso8601String(),
      };
}
