/// Alert Severity Levels
enum RpmAlertSeverity {
  normal,
  warning,
  critical,
}

/// Continuous RPM Vital Record Model
class RpmVitalRecord {
  final String recordId;
  final String patientId;
  final String patientName;
  final int heartRate;
  final double spO2;
  final int systolicBp;
  final int diastolicBp;
  final double temperatureCelsius;
  final double glucoseMgDl;
  final RpmAlertSeverity severity;
  final bool isAbnormal;
  final DateTime recordedAt;

  RpmVitalRecord({
    required this.recordId,
    required this.patientId,
    required this.patientName,
    required this.heartRate,
    required this.spO2,
    required this.systolicBp,
    required this.diastolicBp,
    required this.temperatureCelsius,
    required this.glucoseMgDl,
    required this.severity,
    required this.isAbnormal,
    required this.recordedAt,
  });

  Map<String, dynamic> toJson() => {
        'recordId': recordId,
        'patientId': patientId,
        'patientName': patientName,
        'heartRate': heartRate,
        'spO2': spO2,
        'systolicBp': systolicBp,
        'diastolicBp': diastolicBp,
        'temperatureCelsius': temperatureCelsius,
        'glucoseMgDl': glucoseMgDl,
        'severity': severity.name,
        'isAbnormal': isAbnormal,
        'recordedAt': recordedAt.toIso8601String(),
      };
}

/// Doctor Abnormal RPM Alert Item
class DoctorRpmAlert {
  final String alertId;
  final String patientId;
  final String patientName;
  final String doctorId;
  final String vitalType;
  final String triggerValue;
  final RpmAlertSeverity severity;
  final String alertMessage;
  final bool acknowledged;
  final DateTime triggeredAt;

  DoctorRpmAlert({
    required this.alertId,
    required this.patientId,
    required this.patientName,
    required this.doctorId,
    required this.vitalType,
    required this.triggerValue,
    required this.severity,
    required this.alertMessage,
    this.acknowledged = false,
    required this.triggeredAt,
  });

  Map<String, dynamic> toJson() => {
        'alertId': alertId,
        'patientId': patientId,
        'patientName': patientName,
        'doctorId': doctorId,
        'vitalType': vitalType,
        'triggerValue': triggerValue,
        'severity': severity.name,
        'alertMessage': alertMessage,
        'acknowledged': acknowledged,
        'triggeredAt': triggeredAt.toIso8601String(),
      };
}

/// Medication Compliance Log Model
class MedicationComplianceRecord {
  final String recordId;
  final String patientId;
  final int prescribedDoses;
  final int takenDoses;
  final double compliancePercentage;
  final DateTime loggedAt;

  MedicationComplianceRecord({
    required this.recordId,
    required this.patientId,
    required this.prescribedDoses,
    required this.takenDoses,
    required this.compliancePercentage,
    required this.loggedAt,
  });

  Map<String, dynamic> toJson() => {
        'recordId': recordId,
        'patientId': patientId,
        'prescribedDoses': prescribedDoses,
        'takenDoses': takenDoses,
        'compliancePercentage': compliancePercentage,
        'loggedAt': loggedAt.toIso8601String(),
      };
}

/// Gemini AI RPM Decompensation & Readmission Risk Prediction Model
class AiRpmRiskPrediction {
  final String predictionId;
  final String patientId;
  final String decompensationRiskScore;
  final String readmissionRisk30Day;
  final String adherenceScore;
  final String aiImpression;
  final List<String> recommendedInterventions;
  final DateTime analyzedAt;

  AiRpmRiskPrediction({
    required this.predictionId,
    required this.patientId,
    required this.decompensationRiskScore,
    required this.readmissionRisk30Day,
    required this.adherenceScore,
    required this.aiImpression,
    required this.recommendedInterventions,
    required this.analyzedAt,
  });

  Map<String, dynamic> toJson() => {
        'predictionId': predictionId,
        'patientId': patientId,
        'decompensationRiskScore': decompensationRiskScore,
        'readmissionRisk30Day': readmissionRisk30Day,
        'adherenceScore': adherenceScore,
        'aiImpression': aiImpression,
        'recommendedInterventions': recommendedInterventions,
        'analyzedAt': analyzedAt.toIso8601String(),
      };
}
