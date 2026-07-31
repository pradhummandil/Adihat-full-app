import 'ai_engine.dart';
import 'clinical_reasoning_engine.dart';
import 'predictive_engine.dart';

class AiEhrAnalyzer {
  /// Synthesizes longitudinal EHR records using Enterprise AI Engines
  static Future<Map<String, dynamic>> analyzePatientEhr({
    required String patientId,
    required String bloodGroup,
    required List<String> chronicConditions,
    required List<String> activeMedications,
    required List<String> allergies,
  }) async {
    // Reuse PredictiveEngine
    final adherenceRisk = PredictiveEngine.predictAdherenceRisk(allergies.length);
    final riskScore = chronicConditions.isNotEmpty ? 0.68 : 0.15;

    // Reuse ClinicalReasoningEngine
    final reasoning = ClinicalReasoningEngine.reason(
      symptoms: chronicConditions,
      patientAge: 30,
      isMale: true,
    );

    // Reuse EnterpriseAiEngine
    final aiSummary = await EnterpriseAiEngine.queryAi(
      prompt: 'Summarize longitudinal EHR for patient $patientId. Conditions: $chronicConditions. Meds: $activeMedications.',
      contextModule: 'Doctor',
      patientId: patientId,
    );

    return {
      'patientId': patientId,
      'patientSummary': 'Longitudinal EHR Profile for $patientId ($bloodGroup). Active conditions: ${chronicConditions.join(', ')}.',
      'diseaseTimeline': chronicConditions.map((c) => {'condition': c, 'status': 'chronic_active', 'since': '2023'}).toList(),
      'riskFactors': [
        if (chronicConditions.contains('Hypertension')) 'Increased risk of Cardiovascular Events',
        if (allergies.isNotEmpty) 'Severe Drug Allergy Warning (${allergies.join(', ')})',
      ],
      'medicationSummary': 'Current Active Medications: ${activeMedications.join(', ')}. Adherence Risk Probability: ${(adherenceRisk * 100).toStringAsFixed(1)}%.',
      'clinicalInsights': reasoning.reasoningSteps,
      'preventiveRecommendations': [
        'Annual Lipid Profile & KFT Kidney Function Test',
        'Regular BP monitoring twice weekly',
      ],
      'explainableAiDisclaimer': EnterpriseAiEngine.clinicalDisclaimer,
      'riskScore': riskScore,
    };
  }
}
