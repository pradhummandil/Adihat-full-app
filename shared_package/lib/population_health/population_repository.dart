import 'package:flutter/foundation.dart';
import 'cohort_model.dart';
import 'risk_model.dart';

class SharedPopulationRepository {
  Future<List<CohortModel>> getCohorts() async {
    debugPrint('SharedPopulationRepository: Fetching population health cohorts');
    return [
      CohortModel(cohortId: 'CHT-01', cohortName: 'Type 2 Diabetics (HbA1c > 8%)', criteriaDescription: 'ICD E11 & HbA1c > 8%', totalPatientCount: 1420, riskCategory: 'HIGH', createdAt: DateTime.now()),
      CohortModel(cohortId: 'CHT-02', cohortName: 'Uncontrolled Hypertensive Seniors', criteriaDescription: 'ICD I10 & BP > 140/90', totalPatientCount: 2840, riskCategory: 'MODERATE', createdAt: DateTime.now()),
    ];
  }

  Future<CohortModel> createCohort(CohortModel cohort) async {
    debugPrint('SharedPopulationRepository: Created new cohort ${cohort.cohortId}');
    return cohort;
  }

  Future<RiskModel> getPatientRisk(String patientId) async {
    debugPrint('SharedPopulationRepository: Fetching risk profile for $patientId');
    return RiskModel(
      riskId: 'RSK-${DateTime.now().millisecondsSinceEpoch}',
      patientId: patientId,
      overallRiskScore: 0.38,
      readmissionRisk: 0.12,
      chronicComplicationRisk: 0.42,
      riskTier: 'MODERATE',
      evaluatedAt: DateTime.now(),
    );
  }
}
