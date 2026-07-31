export 'cohort_model.dart';
export 'registry_model.dart';
export 'risk_model.dart';

class PopulationHealthDashboardModel {
  final int totalMonitoredPatients;
  final int highRiskCohortCount;
  final double averageReadmissionRate;
  final double preventiveCareComplianceRate;

  PopulationHealthDashboardModel({
    required this.totalMonitoredPatients,
    required this.highRiskCohortCount,
    required this.averageReadmissionRate,
    required this.preventiveCareComplianceRate,
  });

  Map<String, dynamic> toJson() => {
        'totalMonitoredPatients': totalMonitoredPatients,
        'highRiskCohortCount': highRiskCohortCount,
        'averageReadmissionRate': averageReadmissionRate,
        'preventiveCareComplianceRate': preventiveCareComplianceRate,
      };
}
