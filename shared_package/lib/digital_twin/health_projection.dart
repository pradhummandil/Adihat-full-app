class HealthProjection {
  final String patientId;
  final String diseaseProgressionTrajectory; // SLOW_PROGRESSION, STABLE, REVERSAL_IMPROVEMENT
  final double predictedMedicationAdherenceRate; // 0.0 - 1.0
  final List<double> bmiTrendProjection; // 6-month projected values
  final List<double> bloodSugarTrendProjection; // 6-month projected mg/dL
  final List<double> bloodPressureTrendProjection; // Systolic mmHg 6-month
  final List<double> sleepTrendHoursProjection; // Hours 6-month
  final List<double> mentalWellnessScoreProjection; // 0-100 6-month
  final DateTime projectedDate;

  HealthProjection({
    required this.patientId,
    required this.diseaseProgressionTrajectory,
    required this.predictedMedicationAdherenceRate,
    required this.bmiTrendProjection,
    required this.bloodSugarTrendProjection,
    required this.bloodPressureTrendProjection,
    required this.sleepTrendHoursProjection,
    required this.mentalWellnessScoreProjection,
    required this.projectedDate,
  });

  Map<String, dynamic> toJson() => {
        'patientId': patientId,
        'diseaseProgressionTrajectory': diseaseProgressionTrajectory,
        'predictedMedicationAdherenceRate': predictedMedicationAdherenceRate,
        'bmiTrendProjection': bmiTrendProjection,
        'bloodSugarTrendProjection': bloodSugarTrendProjection,
        'bloodPressureTrendProjection': bloodPressureTrendProjection,
        'sleepTrendHoursProjection': sleepTrendHoursProjection,
        'mentalWellnessScoreProjection': mentalWellnessScoreProjection,
        'projectedDate': projectedDate.toIso8601String(),
      };
}
