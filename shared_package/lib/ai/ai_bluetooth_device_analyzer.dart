import 'ai_engine.dart';
import 'predictive_engine.dart';

class AiBluetoothDeviceAnalyzer {
  /// Analyzes medical Bluetooth hardware readings using Enterprise AI Engines
  static Future<Map<String, dynamic>> analyzeMedicalDeviceReadings({
    required String patientId,
    required double systolic,
    required double diastolic,
    required double glucoseMgDl,
    required double spo2Percentage,
    required double fev1Liters,
    required bool isArrhythmiaDetected,
  }) async {
    final isHypertensionRisk = systolic >= 135 || diastolic >= 85;
    final isRespiratoryDeterioration = spo2Percentage < 94.0 || fev1Liters < 2.5;
    final riskScore = PredictiveEngine.predictAdherenceRisk(0);

    final aiSummary = await EnterpriseAiEngine.queryAi(
      prompt: 'Analyze BLE medical device readings: BP=$systolic/$diastolic, Glucose=$glucoseMgDl, SpO2=$spo2Percentage%, FEV1=$fev1Liters L, Arrhythmia=$isArrhythmiaDetected.',
      contextModule: 'Doctor',
      patientId: patientId,
    );

    return {
      'patientId': patientId,
      'riskScore': isHypertensionRisk || isRespiratoryDeterioration ? 0.72 : 0.12,
      'clinicalAlerts': [
        if (isHypertensionRisk) '🚨 Stage 1 Hypertension Alert ($systolic/$diastolic mmHg)',
        if (isRespiratoryDeterioration) '🚨 Respiratory Deterioration Warning (SpO2: $spo2Percentage%)',
        if (isArrhythmiaDetected) '🚨 Cardiac Abnormality / Arrhythmia Detected',
      ],
      'hypertensionRisk': isHypertensionRisk ? 'Stage 1 Essential Hypertension' : 'Normotensive',
      'diabetesTrend': glucoseMgDl > 140.0 ? 'Elevated Post-Prandial Glucose' : 'Normal Glycemic Control',
      'respiratoryDeterioration': isRespiratoryDeterioration ? 'Mild Airway Obstruction' : 'Normal Pulmonary Function',
      'cardiacAbnormality': isArrhythmiaDetected ? 'Arrhythmia Irregularity Flag' : 'Normal Sinus Rhythm',
      'explainableAiSummary': aiSummary,
      'disclaimer': 'AI-generated clinical assistance. Final medical decisions remain with licensed healthcare professionals.',
    };
  }
}
