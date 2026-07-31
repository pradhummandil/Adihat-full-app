class MedicalKnowledgeService {
  static const Map<String, String> labReferenceRanges = {
    'HbA1c': '4.0% - 5.6% (Normal), 5.7% - 6.4% (Prediabetes), >= 6.5% (Diabetes)',
    'Fasting Blood Sugar': '70 - 99 mg/dL (Normal)',
    'Hemoglobin': '13.8 - 17.2 g/dL (Male), 12.1 - 15.1 g/dL (Female)',
    'Total Cholesterol': '< 200 mg/dL (Desirable)',
  };

  static const String safetyDisclaimer =
      'AI-generated clinical assistance. Final medical decisions remain with licensed healthcare professionals.';
}
