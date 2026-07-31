/// Disease Heatmap Point Model
class DiseaseHeatmapPoint {
  final String pointId;
  final String region;
  final String diseaseName;
  final double intensity; // 0.0 to 1.0
  final double latitude;
  final double longitude;
  final int casesCount;
  final String riskLevel; // CRITICAL, HIGH, MODERATE, LOW

  DiseaseHeatmapPoint({
    required this.pointId,
    required this.region,
    required this.diseaseName,
    required this.intensity,
    required this.latitude,
    required this.longitude,
    required this.casesCount,
    required this.riskLevel,
  });

  Map<String, dynamic> toJson() => {
        'pointId': pointId,
        'region': region,
        'diseaseName': diseaseName,
        'intensity': intensity,
        'latitude': latitude,
        'longitude': longitude,
        'casesCount': casesCount,
        'riskLevel': riskLevel,
      };

  factory DiseaseHeatmapPoint.fromJson(Map<String, dynamic> json) => DiseaseHeatmapPoint(
        pointId: json['pointId'] as String? ?? '',
        region: json['region'] as String? ?? '',
        diseaseName: json['diseaseName'] as String? ?? '',
        intensity: (json['intensity'] as num?)?.toDouble() ?? 0.5,
        latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
        longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
        casesCount: json['casesCount'] as int? ?? 0,
        riskLevel: json['riskLevel'] as String? ?? 'MODERATE',
      );
}

/// Risk Cluster Stratification Model
class RiskClusterItem {
  final String clusterId;
  final String clusterName;
  final String primaryCondition;
  final int patientCount;
  final double avgRiskScore;
  final String region;

  RiskClusterItem({
    required this.clusterId,
    required this.clusterName,
    required this.primaryCondition,
    required this.patientCount,
    required this.avgRiskScore,
    required this.region,
  });

  Map<String, dynamic> toJson() => {
        'clusterId': clusterId,
        'clusterName': clusterName,
        'primaryCondition': primaryCondition,
        'patientCount': patientCount,
        'avgRiskScore': avgRiskScore,
        'region': region,
      };

  factory RiskClusterItem.fromJson(Map<String, dynamic> json) => RiskClusterItem(
        clusterId: json['clusterId'] as String? ?? '',
        clusterName: json['clusterName'] as String? ?? '',
        primaryCondition: json['primaryCondition'] as String? ?? '',
        patientCount: json['patientCount'] as int? ?? 0,
        avgRiskScore: (json['avgRiskScore'] as num?)?.toDouble() ?? 50.0,
        region: json['region'] as String? ?? '',
      );
}

/// Vaccination Statistics Model
class VaccinationStatistics {
  final int totalVaccinated;
  final double coveragePercentage;
  final Map<String, int> vaccineBreakdown;

  VaccinationStatistics({
    required this.totalVaccinated,
    required this.coveragePercentage,
    required this.vaccineBreakdown,
  });

  Map<String, dynamic> toJson() => {
        'totalVaccinated': totalVaccinated,
        'coveragePercentage': coveragePercentage,
        'vaccineBreakdown': vaccineBreakdown,
      };

  factory VaccinationStatistics.fromJson(Map<String, dynamic> json) => VaccinationStatistics(
        totalVaccinated: json['totalVaccinated'] as int? ?? 0,
        coveragePercentage: (json['coveragePercentage'] as num?)?.toDouble() ?? 0.0,
        vaccineBreakdown: (json['vaccineBreakdown'] as Map<String, dynamic>?)
                ?.map((k, v) => MapEntry(k, (v as num).toInt())) ??
            {},
      );
}

/// Demographics Analytics Model
class DemographicsAnalytics {
  final Map<String, Map<String, dynamic>> ageBrackets;
  final Map<String, Map<String, dynamic>> genderBreakdown;

  DemographicsAnalytics({
    required this.ageBrackets,
    required this.genderBreakdown,
  });

  Map<String, dynamic> toJson() => {
        'ageBrackets': ageBrackets,
        'genderBreakdown': genderBreakdown,
      };

  factory DemographicsAnalytics.fromJson(Map<String, dynamic> json) {
    final ageMap = (json['ageBrackets'] as Map<String, dynamic>?)?.map(
          (k, v) => MapEntry(k, v as Map<String, dynamic>),
        ) ??
        {};
    final genderMap = (json['genderBreakdown'] as Map<String, dynamic>?)?.map(
          (k, v) => MapEntry(k, v as Map<String, dynamic>),
        ) ??
        {};

    return DemographicsAnalytics(
      ageBrackets: ageMap,
      genderBreakdown: genderMap,
    );
  }
}

/// Regional Health Report Model
class RegionalHealthReport {
  final String regionName;
  final String stateCode;
  final int monitoredPopulation;
  final int activeCases;
  final double hospitalizationRate;
  final String riskLevel;

  RegionalHealthReport({
    required this.regionName,
    required this.stateCode,
    required this.monitoredPopulation,
    required this.activeCases,
    required this.hospitalizationRate,
    required this.riskLevel,
  });

  Map<String, dynamic> toJson() => {
        'regionName': regionName,
        'stateCode': stateCode,
        'monitoredPopulation': monitoredPopulation,
        'activeCases': activeCases,
        'hospitalizationRate': hospitalizationRate,
        'riskLevel': riskLevel,
      };

  factory RegionalHealthReport.fromJson(Map<String, dynamic> json) => RegionalHealthReport(
        regionName: json['regionName'] as String? ?? '',
        stateCode: json['stateCode'] as String? ?? '',
        monitoredPopulation: json['monitoredPopulation'] as int? ?? 0,
        activeCases: json['activeCases'] as int? ?? 0,
        hospitalizationRate: (json['hospitalizationRate'] as num?)?.toDouble() ?? 0.0,
        riskLevel: json['riskLevel'] as String? ?? 'MODERATE',
      );
}

/// Predictive Outbreak Monitoring Alert Model
class PredictiveOutbreakAlert {
  final String alertId;
  final String diseaseName;
  final String predictedRegion;
  final double outbreakProbability;
  final String forecastedPeakDate;
  final String severity;
  final String recommendedAction;

  PredictiveOutbreakAlert({
    required this.alertId,
    required this.diseaseName,
    required this.predictedRegion,
    required this.outbreakProbability,
    required this.forecastedPeakDate,
    required this.severity,
    required this.recommendedAction,
  });

  Map<String, dynamic> toJson() => {
        'alertId': alertId,
        'diseaseName': diseaseName,
        'predictedRegion': predictedRegion,
        'outbreakProbability': outbreakProbability,
        'forecastedPeakDate': forecastedPeakDate,
        'severity': severity,
        'recommendedAction': recommendedAction,
      };

  factory PredictiveOutbreakAlert.fromJson(Map<String, dynamic> json) => PredictiveOutbreakAlert(
        alertId: json['alertId'] as String? ?? '',
        diseaseName: json['diseaseName'] as String? ?? '',
        predictedRegion: json['predictedRegion'] as String? ?? '',
        outbreakProbability: (json['outbreakProbability'] as num?)?.toDouble() ?? 0.0,
        forecastedPeakDate: json['forecastedPeakDate'] as String? ?? '',
        severity: json['severity'] as String? ?? 'MODERATE',
        recommendedAction: json['recommendedAction'] as String? ?? '',
      );
}

/// Aggregated Executive Population Health Summary Model
class PopulationDashboardSummary {
  final int totalMonitoredPatients;
  final int highRiskCohortCount;
  final double averageReadmissionRate;
  final double preventiveCareComplianceRate;
  final List<DiseaseHeatmapPoint> diseaseHeatmaps;
  final List<RiskClusterItem> riskClusters;
  final VaccinationStatistics vaccinationStats;
  final DemographicsAnalytics demographics;
  final List<RegionalHealthReport> regionalReports;
  final List<PredictiveOutbreakAlert> outbreakAlerts;

  PopulationDashboardSummary({
    required this.totalMonitoredPatients,
    required this.highRiskCohortCount,
    required this.averageReadmissionRate,
    required this.preventiveCareComplianceRate,
    required this.diseaseHeatmaps,
    required this.riskClusters,
    required this.vaccinationStats,
    required this.demographics,
    required this.regionalReports,
    required this.outbreakAlerts,
  });
}
