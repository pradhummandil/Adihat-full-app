class CohortModel {
  final String cohortId; // CHT-xxxx
  final String cohortName; // Type 2 Diabetics > 50, Hypertensive Seniors, Pediatric Asthma
  final String criteriaDescription;
  final int totalPatientCount;
  final String riskCategory; // LOW, MODERATE, HIGH, CRITICAL
  final DateTime createdAt;

  CohortModel({
    required this.cohortId,
    required this.cohortName,
    required this.criteriaDescription,
    required this.totalPatientCount,
    required this.riskCategory,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'cohortId': cohortId,
        'cohortName': cohortName,
        'criteriaDescription': criteriaDescription,
        'totalPatientCount': totalPatientCount,
        'riskCategory': riskCategory,
        'createdAt': createdAt.toIso8601String(),
      };
}
