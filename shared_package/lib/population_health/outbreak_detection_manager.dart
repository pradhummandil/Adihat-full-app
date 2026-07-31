import 'package:flutter/foundation.dart';

enum OutbreakDiseaseType {
  influenza,
  covid,
  dengue,
  malaria,
  cholera,
  foodPoisoning,
  heatwave,
  airPollution,
}

class OutbreakAlertRecord {
  final String alertId;
  final OutbreakDiseaseType diseaseType;
  final String region;
  final int activeCases;
  final int thresholdBaseline;
  final double growthRatePercentage;
  final String warningLevel; // WATCH, ADVISORY, WARNING, EMERGENCY
  final DateTime detectedAt;

  OutbreakAlertRecord({
    required this.alertId,
    required this.diseaseType,
    required this.region,
    required this.activeCases,
    required this.thresholdBaseline,
    required this.growthRatePercentage,
    required this.warningLevel,
    required this.detectedAt,
  });

  Map<String, dynamic> toJson() => {
        'alertId': alertId,
        'diseaseType': diseaseType.name,
        'region': region,
        'activeCases': activeCases,
        'thresholdBaseline': thresholdBaseline,
        'growthRatePercentage': growthRatePercentage,
        'warningLevel': warningLevel,
        'detectedAt': detectedAt.toIso8601String(),
      };
}

class OutbreakDetectionManager {
  static final List<OutbreakAlertRecord> _activeAlerts = [];

  static Future<OutbreakAlertRecord?> checkThresholdAlerts({
    required OutbreakDiseaseType diseaseType,
    required String region,
    required int currentCaseCount,
    required int baselineThreshold,
  }) async {
    if (currentCaseCount > baselineThreshold) {
      final alertId = 'OUTBREAK-${DateTime.now().millisecondsSinceEpoch}';
      final growthRate = ((currentCaseCount - baselineThreshold) / baselineThreshold) * 100;

      final alert = OutbreakAlertRecord(
        alertId: alertId,
        diseaseType: diseaseType,
        region: region,
        activeCases: currentCaseCount,
        thresholdBaseline: baselineThreshold,
        growthRatePercentage: growthRate,
        warningLevel: growthRate > 100 ? 'EMERGENCY' : 'WARNING',
        detectedAt: DateTime.now(),
      );

      _activeAlerts.add(alert);
      debugPrint('OutbreakDetectionManager: 🚨 Early Warning Outbreak Alert $alertId for ${diseaseType.name.toUpperCase()} in $region!');
      return alert;
    }
    return null;
  }

  static List<OutbreakAlertRecord> detectSpatialClusters(String region) {
    return _activeAlerts.where((a) => a.region == region).toList();
  }
}
