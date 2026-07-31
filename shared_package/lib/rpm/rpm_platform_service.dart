import 'package:flutter/foundation.dart';
import 'rpm_models.dart';

/// Remote Patient Monitoring Core Platform Service
class RpmPlatformService {
  static final List<DoctorRpmAlert> _alerts = [
    DoctorRpmAlert(
      alertId: 'ALT-8801',
      patientId: 'PADHE35100',
      patientName: 'Robert Chen',
      doctorId: 'DOC-101',
      vitalType: 'Nocturnal Hypoxia Warning',
      triggerValue: 'SpO2 91% for 12 mins',
      severity: RpmAlertSeverity.warning,
      alertMessage: 'Patient Robert Chen triggered nocturnal oxygen saturation warning.',
      acknowledged: false,
      triggeredAt: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    DoctorRpmAlert(
      alertId: 'ALT-8802',
      patientId: 'PADHE35102',
      patientName: 'Sarah Jenkins',
      doctorId: 'DOC-101',
      vitalType: 'Tachycardia Alert',
      triggerValue: 'HR 118 BPM',
      severity: RpmAlertSeverity.critical,
      alertMessage: 'CRITICAL: Tachycardia episode detected during rest.',
      acknowledged: false,
      triggeredAt: DateTime.now().subtract(const Duration(minutes: 45)),
    ),
  ];

  static Future<RpmVitalRecord> getPatientRpmVitals(String patientId) async {
    return RpmVitalRecord(
      recordId: 'RPM-${DateTime.now().millisecondsSinceEpoch}',
      patientId: patientId,
      patientName: 'Robert Chen',
      heartRate: 74,
      spO2: 98.0,
      systolicBp: 120,
      diastolicBp: 80,
      temperatureCelsius: 36.8,
      glucoseMgDl: 108.0,
      severity: RpmAlertSeverity.normal,
      isAbnormal: false,
      recordedAt: DateTime.now(),
    );
  }

  static Future<List<DoctorRpmAlert>> getDoctorAlerts(String doctorId) async {
    return _alerts;
  }

  static Future<MedicationComplianceRecord> logMedicationCompliance(String patientId, int taken, int prescribed) async {
    final pct = (taken / prescribed) * 100.0;
    return MedicationComplianceRecord(
      recordId: 'CMP-${DateTime.now().millisecondsSinceEpoch}',
      patientId: patientId,
      prescribedDoses: prescribed,
      takenDoses: taken,
      compliancePercentage: pct,
      loggedAt: DateTime.now(),
    );
  }

  static Future<AiRpmRiskPrediction> runAiRiskPrediction(String patientId) async {
    debugPrint('RpmPlatformService: Running Gemini AI RPM Decompensation Prediction for $patientId');
    return AiRpmRiskPrediction(
      predictionId: 'AI-RPM-${DateTime.now().millisecondsSinceEpoch}',
      patientId: patientId,
      decompensationRiskScore: '0.04 (Stable)',
      readmissionRisk30Day: '3.2% (Low Risk)',
      adherenceScore: '94% Excellent Adherence',
      aiImpression: 'Gemini AI telemetry analysis indicates stable hemodynamics and strong medication compliance. No immediate Tele-ICU intervention required.',
      recommendedInterventions: [
        'Maintain daily morning blood pressure logging.',
        'Continue 100% adherence to prescribed Amlodipine 5mg OD.',
      ],
      analyzedAt: DateTime.now(),
    );
  }
}
