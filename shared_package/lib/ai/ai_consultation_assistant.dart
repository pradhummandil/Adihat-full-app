import 'ai_engine.dart';
import 'clinical_reasoning_engine.dart';

class AiConsultationAssistant {
  /// Doctor AI: Generates live SOAP notes, ICD-10 suggestions, and treatment guidelines
  static Map<String, String> generateDoctorSoap({
    required String symptoms,
    required String vitals,
    required String patientId,
  }) {
    return ClinicalReasoningEngine.generateSoapNote(
      symptoms: symptoms,
      vitals: vitals,
      patientId: patientId,
    );
  }

  /// Patient AI: Generates simplified visit summary and medical explanations
  static Future<String> generatePatientVisitSummary(String patientId, String clinicalNote) async {
    return EnterpriseAiEngine.queryAi(
      prompt: 'Summarize clinical visit in simple layperson terms: $clinicalNote',
      contextModule: 'Patient',
      patientId: patientId,
    );
  }

  /// Hospital AI: Generates ICU and ward handover summaries
  static Future<String> generateHospitalHandover(String patientId, String wardName) async {
    return EnterpriseAiEngine.queryAi(
      prompt: 'Generate clinical handover summary for $wardName transfer.',
      contextModule: 'Hospital',
      patientId: patientId,
    );
  }

  /// Laboratory AI: Interprets lab report trends
  static Future<String> generateLabResultSummary(String patientId, String testName, String value) async {
    return EnterpriseAiEngine.queryAi(
      prompt: 'Analyze diagnostic test $testName with observed value $value.',
      contextModule: 'Lab',
      patientId: patientId,
    );
  }

  /// Pharmacy AI: Generates drug interaction & generic substitution summaries
  static Future<String> generatePharmacySummary(String medicineName) async {
    return EnterpriseAiEngine.queryAi(
      prompt: 'Analyze drug interactions and generic alternatives for $medicineName.',
      contextModule: 'Pharmacy',
    );
  }
}
