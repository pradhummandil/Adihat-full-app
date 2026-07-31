import { Injectable } from '@nestjs/common';
import { GovernmentRepository } from './government.repository';

@Injectable()
export class GovernmentService {
  constructor(private readonly governmentRepository: GovernmentRepository) {}

  async generateAbhaAddress(patientId: string) {
    return this.governmentRepository.generateAbhaAddress(patientId);
  }

  async requestAbdmConsent(consentDto: any) {
    return this.governmentRepository.requestAbdmConsent(consentDto);
  }

  async registerVaccination(vaccineDto: any) {
    return this.governmentRepository.registerVaccination(vaccineDto);
  }

  async getPatientVaccinations(patientId: string) {
    return this.governmentRepository.getPatientVaccinations(patientId);
  }

  async submitPublicHealthReport(reportDto: any) {
    return this.governmentRepository.submitPublicHealthReport(reportDto);
  }

  async generateAbdmFhirBundle(patientId: string) {
    return this.governmentRepository.generateAbdmFhirBundle(patientId);
  }

  async getGovernmentDashboard() {
    return this.governmentRepository.getGovernmentDashboard();
  }

  async getGovernmentAuditLogs() {
    return this.governmentRepository.getGovernmentAuditLogs();
  }
}
