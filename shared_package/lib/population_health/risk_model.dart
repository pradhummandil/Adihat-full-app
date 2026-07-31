class RiskModel {
  final String riskId;
  final String patientId; // PADHxxxxxx
  final double overallRiskScore; // 0.0 - 1.0
  final double readmissionRisk; // 0.0 - 1.0
  final double chronicComplicationRisk; // 0.0 - 1.0
  final String riskTier; // LOW, MODERATE, HIGH, VERY_HIGH
  final DateTime evaluatedAt;

  RiskModel({
    required this.riskId,
    required this.patientId,
    required this.overallRiskScore,
    required this.readmissionRisk,
    required this.chronicComplicationRisk,
    required this.riskTier,
    required this.evaluatedAt,
  });

  Map<String, dynamic> toJson() => {
        'riskId': riskId,
        'patientId': patientId,
        'overallRiskScore': overallRiskScore,
        'readmissionRisk': readmissionRisk,
        'chronicComplicationRisk': chronicComplicationRisk,
        'riskTier': riskTier,
        'evaluatedAt': evaluatedAt.toIso8601String(),
      };
}
