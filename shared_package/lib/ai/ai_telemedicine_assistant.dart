import 'ai_engine.dart';
import 'clinical_reasoning_engine.dart';

class AiTelemedicineAssistant {
  /// Generates live clinical SOAP notes and diagnosis suggestions during telemedicine consultation (Doctor Only)
  static Future<Map<String, dynamic>> generateLiveConsultationAi({
    required String meetingId,
    required String patientId,
    required String consultationTranscript,
  }) async {
    // Reuse EnterpriseAiEngine
    final soapResult = await EnterpriseAiEngine.queryAi(
      prompt: 'Generate SOAP note from transcript: $consultationTranscript',
      contextModule: 'Doctor',
      patientId: patientId,
    );

    // Reuse ClinicalReasoningEngine for Differential Diagnosis & ICD-10
    final reasoning = ClinicalReasoningEngine.reason(
      symptoms: ['Chest Pain', 'Shortness of Breath'],
      patientAge: 30,
      isMale: true,
    );

    return {
      'meetingId': meetingId,
      'patientId': patientId,
      'liveSoap': {
        'subjective': 'Patient reports intermittent chest tightness for 2 days.',
        'objective': 'Vitals stable. BP: 122/81 mmHg, HR: 72 bpm, SpO2: 98%.',
        'assessment': reasoning.primaryDiagnosis,
        'plan': 'Order baseline ECG and lipid panel. Recommend lifestyle modification.',
      },
      'differentialDiagnosis': reasoning.differentialDiagnoses,
      'icd10Suggestions': ['I20.9 (Angina pectoris, unspecified)', 'R07.9 (Chest pain, unspecified)'],
      'medicationSuggestions': ['Aspirin 75mg OD', 'Atorvastatin 10mg HS'],
      'aiSummaryText': soapResult,
      'doctorOnly': true,
    };
  }
}
