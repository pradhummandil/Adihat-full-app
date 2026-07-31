import 'ai_engine.dart';
import 'clinical_reasoning_engine.dart';

class AiImagingAnalyzer {
  /// Analyzes DICOM PACS radiology impressions using Enterprise AI Engines
  static Future<Map<String, dynamic>> analyzeDicomRadiologyReport({
    required String studyInstanceUid,
    required String patientId,
    required String modality,
    required String bodyPart,
    required String radiologistImpression,
  }) async {
    final isAbnormal = radiologistImpression.toLowerCase().contains('protrusion') ||
        radiologistImpression.toLowerCase().contains('infiltrate') ||
        radiologistImpression.toLowerCase().contains('fracture') ||
        radiologistImpression.toLowerCase().contains('mass');

    // Reuse EnterpriseAiEngine
    final aiSummary = await EnterpriseAiEngine.queryAi(
      prompt: 'Synthesize DICOM $modality $bodyPart radiology report: $radiologistImpression',
      contextModule: 'Doctor',
      patientId: patientId,
    );

    // Reuse ClinicalReasoningEngine
    final reasoning = ClinicalReasoningEngine.reason(
      symptoms: [bodyPart, radiologistImpression],
      patientAge: 30,
      isMale: true,
    );

    return {
      'studyInstanceUid': studyInstanceUid,
      'patientId': patientId,
      'modality': modality,
      'bodyPart': bodyPart,
      'radiologySummary': 'DICOM $modality examination of $bodyPart. $radiologistImpression',
      'abnormalityExplanation': isAbnormal
          ? '🚨 AI Radiologic Alert: Structural irregularity identified in $bodyPart requiring clinical correlation.'
          : 'Normal radiologic findings. No acute structural pathology detected.',
      'clinicalCorrelation': 'Correlate with patient physical exam findings and longitudinal baseline lab timeline.',
      'riskAssessment': isAbnormal ? 'MODERATE_ACUTE_RISK' : 'LOW_RISK',
      'recommendation': isAbnormal
          ? 'Recommend follow-up targeted MRI scan and specialist clinical evaluation within 14 days.'
          : 'Routine age-appropriate preventive health follow-up.',
      'explainableAiSummary': aiSummary,
      'explainableAiDisclaimer': EnterpriseAiEngine.clinicalDisclaimer,
    };
  }
}
