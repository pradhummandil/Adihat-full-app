class PatientTwinModel {
  final String twinId; // TWIN-PADHxxxxxx
  final String patientId; // PADHxxxxxx
  final double currentHealthScore; // 0 - 100
  final double simulatedHealthScore30Days;
  final double simulatedHealthScore90Days;
  final double simulatedHealthScore180Days;
  final DateTime generatedAt;

  PatientTwinModel({
    required this.twinId,
    required this.patientId,
    required this.currentHealthScore,
    required this.simulatedHealthScore30Days,
    required this.simulatedHealthScore90Days,
    required this.simulatedHealthScore180Days,
    required this.generatedAt,
  });

  Map<String, dynamic> toJson() => {
        'twinId': twinId,
        'patientId': patientId,
        'currentHealthScore': currentHealthScore,
        'simulatedHealthScore30Days': simulatedHealthScore30Days,
        'simulatedHealthScore90Days': simulatedHealthScore90Days,
        'simulatedHealthScore180Days': simulatedHealthScore180Days,
        'generatedAt': generatedAt.toIso8601String(),
      };
}
