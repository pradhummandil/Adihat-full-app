import { Injectable } from '@nestjs/common';
import { PopulationRepository } from './population.repository';

@Injectable()
export class PopulationService {
  constructor(private readonly populationRepository: PopulationRepository) {}

  async getDashboardMetrics() {
    return this.populationRepository.getDashboardMetrics();
  }

  async getCohorts() {
    return this.populationRepository.getCohorts();
  }

  async createCohort(cohortDto: any) {
    return this.populationRepository.createCohort(cohortDto);
  }

  async getPatientRiskScore(patientId: string) {
    return this.populationRepository.getPatientRiskScore(patientId);
  }

  async getPopulationAnalytics() {
    return this.populationRepository.getPopulationAnalytics();
  }

  async getDiseaseHeatmaps() {
    return this.populationRepository.getDiseaseHeatmaps();
  }

  async getRiskClusters() {
    return this.populationRepository.getRiskClusters();
  }

  async getVaccinationStats() {
    return this.populationRepository.getVaccinationStats();
  }

  async getDemographicsAnalytics() {
    return this.populationRepository.getDemographicsAnalytics();
  }

  async getRegionalReports() {
    return this.populationRepository.getRegionalReports();
  }

  async getPredictiveOutbreakAlerts() {
    return this.populationRepository.getPredictiveOutbreakAlerts();
  }
}
