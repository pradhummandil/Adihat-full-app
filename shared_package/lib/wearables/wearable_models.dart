/// Wearable Data Sources
enum WearableSource {
  googleFit,
  appleHealth,
  fitbit,
  garmin,
  samsungHealth,
  bluetoothBle,
}

/// Connection State Enum
enum WearableConnectionState {
  disconnected,
  connecting,
  connected,
  error,
}

/// Sync Status Enum
enum WearableSyncStatus {
  success,
  failed,
  inProgress,
  partial,
}

/// Wearable Permission Types
enum WearablePermission {
  heartRate,
  steps,
  sleep,
  spO2,
  bloodPressure,
  calories,
}

/// Vital Metric Category
enum VitalMetricType {
  heartRate,
  spO2,
  bloodPressure,
  sleep,
  activitySteps,
}

/// Live Heart Rate Reading Model
class HeartRateReading {
  final double bpm;
  final DateTime timestamp;

  HeartRateReading({
    required this.bpm,
    required this.timestamp,
  });
}

/// Connected Wearable Device Model
class WearableDevice {
  final String deviceId;
  final String patientId;
  final WearableSource source;
  final String deviceName;
  final int batteryLevelPercentage;
  final bool isSynced;
  final DateTime lastSyncedAt;

  WearableDevice({
    required this.deviceId,
    required this.patientId,
    required this.source,
    required this.deviceName,
    required this.batteryLevelPercentage,
    required this.isSynced,
    required this.lastSyncedAt,
  });

  Map<String, dynamic> toJson() => {
        'deviceId': deviceId,
        'patientId': patientId,
        'source': source.name,
        'deviceName': deviceName,
        'batteryLevelPercentage': batteryLevelPercentage,
        'isSynced': isSynced,
        'lastSyncedAt': lastSyncedAt.toIso8601String(),
      };
}

/// Real-time Wearable Biometric Telemetry Stream Data
class WearableTelemetryData {
  final String telemetryId;
  final String patientId;
  final WearableSource source;
  final int heartRateBpm;
  final double spO2Percentage;
  final int systolicBp;
  final int diastolicBp;
  final double sleepHours;
  final double deepSleepHours;
  final int stepsCount;
  final int activeCalories;
  final DateTime recordedAt;

  WearableTelemetryData({
    required this.telemetryId,
    required this.patientId,
    required this.source,
    required this.heartRateBpm,
    required this.spO2Percentage,
    required this.systolicBp,
    required this.diastolicBp,
    required this.sleepHours,
    required this.deepSleepHours,
    required this.stepsCount,
    required this.activeCalories,
    required this.recordedAt,
  });

  Map<String, dynamic> toJson() => {
        'telemetryId': telemetryId,
        'patientId': patientId,
        'source': source.name,
        'heartRateBpm': heartRateBpm,
        'spO2Percentage': spO2Percentage,
        'systolicBp': systolicBp,
        'diastolicBp': diastolicBp,
        'sleepHours': sleepHours,
        'deepSleepHours': deepSleepHours,
        'stepsCount': stepsCount,
        'activeCalories': activeCalories,
        'recordedAt': recordedAt.toIso8601String(),
      };
}

/// Gemini AI Wearable Telemetry Analysis Result Model
class AiWearableAnalysisResult {
  final String analysisId;
  final String patientId;
  final String overallHealthStatus;
  final String arrhythmiaRiskScore;
  final String sleepQualityScore;
  final String hypertensionAlert;
  final List<String> recommendations;
  final DateTime analyzedAt;

  AiWearableAnalysisResult({
    required this.analysisId,
    required this.patientId,
    required this.overallHealthStatus,
    required this.arrhythmiaRiskScore,
    required this.sleepQualityScore,
    required this.hypertensionAlert,
    required this.recommendations,
    required this.analyzedAt,
  });

  Map<String, dynamic> toJson() => {
        'analysisId': analysisId,
        'patientId': patientId,
        'overallHealthStatus': overallHealthStatus,
        'arrhythmiaRiskScore': arrhythmiaRiskScore,
        'sleepQualityScore': sleepQualityScore,
        'hypertensionAlert': hypertensionAlert,
        'recommendations': recommendations,
        'analyzedAt': analyzedAt.toIso8601String(),
      };
}
