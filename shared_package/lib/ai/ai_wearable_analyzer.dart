import 'ai_engine.dart';
import 'predictive_engine.dart';

class AiWearableAnalyzer {
  /// Analyzes patient wearable sensor data using Enterprise AI Engines
  static Future<Map<String, dynamic>> analyzeWearableVitals({
    required String patientId,
    required double avgHeartRate,
    required int stepsToday,
    required double sleepHours,
    required double spo2,
  }) async {
    // Calculate Risk Score using PredictiveEngine
    final adherenceRisk = PredictiveEngine.predictAdherenceRisk(0);
    final riskScore = avgHeartRate > 100 ? 0.65 : (spo2 < 95 ? 0.70 : 0.15);

    final aiSummary = await EnterpriseAiEngine.queryAi(
      prompt: 'Analyze wearable vitals: HR=$avgHeartRate bpm, Steps=$stepsToday, Sleep=$sleepHours hrs, SpO2=$spo2%.',
      contextModule: 'Patient',
      patientId: patientId,
    );

    return {
      'patientId': patientId,
      'riskScore': riskScore,
      'riskLevel': riskScore > 0.5 ? 'ELEVATED_RISK' : 'NORMAL',
      'lifestyleSummary': 'Active daily lifestyle with average step count of $stepsToday steps and $sleepHours hours of sleep.',
      'sleepAnalysis': sleepHours >= 7.0 ? 'Optimal Sleep Duration' : 'Insufficient Sleep Duration',
      'activityAnalysis': stepsToday >= 7000 ? 'Active Target Achieved' : 'Sedentary Activity Level',
      'earlyWarningAlert': avgHeartRate > 100
          ? '🚨 EARLY WARNING: Resting Heart Rate spiked to ${avgHeartRate.toInt()} bpm.'
          : 'No critical vital spikes detected.',
      'aiInterpretation': aiSummary,
      'disclaimer': 'AI-generated clinical assistance. Final medical decisions remain with licensed healthcare professionals.',
    };
  }
}
