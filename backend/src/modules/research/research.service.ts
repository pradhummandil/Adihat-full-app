import { Injectable } from '@nestjs/common';
import { ResearchRepository } from './research.repository';

@Injectable()
export class ResearchService {
  constructor(private readonly researchRepository: ResearchRepository) {}

  async getClinicalTrials() {
    return this.researchRepository.getClinicalTrials();
  }

  async createTrial(trialDto: any) {
    return this.researchRepository.createTrial(trialDto);
  }

  async matchEligibility(patientId: string, trialId: string) {
    return this.researchRepository.matchEligibility(patientId, trialId);
  }

  async enrollParticipant(enrollmentDto: any) {
    return this.researchRepository.enrollParticipant(enrollmentDto);
  }

  async recordConsent(consentDto: any) {
    return this.researchRepository.recordConsent(consentDto);
  }

  async getTrialTimeline(trialId: string) {
    return this.researchRepository.getTrialTimeline(trialId);
  }

  async exportFhirResearchStudy(trialId: string) {
    return this.researchRepository.exportFhirResearchStudy(trialId);
  }

  async getResearchDashboard() {
    return this.researchRepository.getResearchDashboard();
  }

  async getResearchAnalytics() {
    return this.researchRepository.getResearchAnalytics();
  }
}
