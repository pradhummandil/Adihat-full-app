import { Injectable } from '@nestjs/common';
import { RpmRepository } from './rpm.repository';

@Injectable()
export class RpmService {
  constructor(private readonly rpmRepository: RpmRepository) {}

  async ingestVitals(vitalsDto: any) {
    return this.rpmRepository.ingestVitals(vitalsDto);
  }

  async getPatientRpmData(patientId: string) {
    return this.rpmRepository.getPatientRpmData(patientId);
  }

  async getDoctorAlerts(doctorId: string) {
    return this.rpmRepository.getDoctorAlerts(doctorId);
  }

  async logMedicationCompliance(complianceDto: any) {
    return this.rpmRepository.logMedicationCompliance(complianceDto);
  }

  async runAiRiskPrediction(patientId: string) {
    return this.rpmRepository.runAiRiskPrediction(patientId);
  }

  async getHospitalRpmDashboard() {
    return this.rpmRepository.getHospitalRpmDashboard();
  }

  async getRpmAnalytics() {
    return this.rpmRepository.getRpmAnalytics();
  }
}
