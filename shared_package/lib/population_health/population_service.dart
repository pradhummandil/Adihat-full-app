import 'cohort_model.dart';
import 'risk_model.dart';
import 'population_repository.dart';

class SharedPopulationService {
  final SharedPopulationRepository _repository = SharedPopulationRepository();

  Future<List<CohortModel>> fetchCohorts() => _repository.getCohorts();
  Future<CohortModel> addCohort(CohortModel cohort) => _repository.createCohort(cohort);
  Future<RiskModel> fetchRiskProfile(String patientId) => _repository.getPatientRisk(patientId);
}
