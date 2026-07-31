import { Injectable } from '@nestjs/common';
import { InsuranceRepository } from './insurance.repository';

@Injectable()
export class InsuranceService {
  constructor(private readonly insuranceRepository: InsuranceRepository) {}

  async validatePolicy(policyNumber: string, patientId: string) {
    return this.insuranceRepository.validatePolicy(policyNumber, patientId);
  }

  async submitPreAuth(preAuthDto: any) {
    return this.insuranceRepository.submitPreAuth(preAuthDto);
  }

  async fileClaim(claimDto: any) {
    return this.insuranceRepository.fileClaim(claimDto);
  }

  async adjudicateClaim(claimId: string, status: string, approvedAmount?: number) {
    return this.insuranceRepository.adjudicateClaim(claimId, status, approvedAmount);
  }

  async getPatientClaims(patientId: string) {
    return this.insuranceRepository.getPatientClaims(patientId);
  }

  async getInsuranceProviders() {
    return this.insuranceRepository.getInsuranceProviders();
  }

  async attachClaimDocuments(claimId: string, documents: string[]) {
    return this.insuranceRepository.attachClaimDocuments(claimId, documents);
  }

  async getInsuranceAnalytics() {
    return this.insuranceRepository.getInsuranceAnalytics();
  }
}
