import 'package:flutter/foundation.dart';

class CohortFilterCriteria {
  final int? minAge;
  final int? maxAge;
  final String? gender;
  final String? region;
  final String? diseaseICD;
  final String? riskGroup; // LOW, MODERATE, HIGH, CRITICAL
  final double? minBmi;
  final double? maxBmi;
  final bool? smokingStatus;
  final bool? alcoholUsage;
  final bool? isPregnant;
  final List<String> comorbidities;

  CohortFilterCriteria({
    this.minAge,
    this.maxAge,
    this.gender,
    this.region,
    this.diseaseICD,
    this.riskGroup,
    this.minBmi,
    this.maxBmi,
    this.smokingStatus,
    this.alcoholUsage,
    this.isPregnant,
    this.comorbidities = const [],
  });

  Map<String, dynamic> toJson() => {
        'minAge': minAge,
        'maxAge': maxAge,
        'gender': gender,
        'region': region,
        'diseaseICD': diseaseICD,
        'riskGroup': riskGroup,
        'minBmi': minBmi,
        'maxBmi': maxBmi,
        'smokingStatus': smokingStatus,
        'alcoholUsage': alcoholUsage,
        'isPregnant': isPregnant,
        'comorbidities': comorbidities,
      };
}

class CohortStatisticsResult {
  final String cohortName;
  final int totalCount;
  final double averageAge;
  final double malePercentage;
  final double femalePercentage;
  final double averageBmi;
  final double highRiskPercentage;
  final Map<String, int> topComorbiditiesCount;

  CohortStatisticsResult({
    required this.cohortName,
    required this.totalCount,
    required this.averageAge,
    required this.malePercentage,
    required this.femalePercentage,
    required this.averageBmi,
    required this.highRiskPercentage,
    required this.topComorbiditiesCount,
  });

  Map<String, dynamic> toJson() => {
        'cohortName': cohortName,
        'totalCount': totalCount,
        'averageAge': averageAge,
        'malePercentage': malePercentage,
        'femalePercentage': femalePercentage,
        'averageBmi': averageBmi,
        'highRiskPercentage': highRiskPercentage,
        'topComorbiditiesCount': topComorbiditiesCount,
      };
}

class CohortAnalyticsManager {
  static Future<CohortStatisticsResult> generateCohortStatistics({
    required String cohortName,
    required CohortFilterCriteria criteria,
  }) async {
    debugPrint('CohortAnalyticsManager: Generating cohort analytics for $cohortName');

    return CohortStatisticsResult(
      cohortName: cohortName,
      totalCount: 1420,
      averageAge: 56.4,
      malePercentage: 54.2,
      femalePercentage: 45.8,
      averageBmi: 27.8,
      highRiskPercentage: 32.5,
      topComorbiditiesCount: {
        'Hypertension': 1120,
        'Dyslipidemia': 890,
        'Chronic Kidney Disease': 410,
      },
    );
  }
}
