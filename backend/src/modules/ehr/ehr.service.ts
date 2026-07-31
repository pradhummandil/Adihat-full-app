import { Injectable } from '@nestjs/common';
import { EhrRepository } from './ehr.repository';

@Injectable()
export class EhrService {
  constructor(private readonly ehrRepository: EhrRepository) {}

  async getEhrRecord(patientId: string) {
    return this.ehrRepository.getEhrByPatientId(patientId);
  }

  async createEhrRecord(dto: any) {
    return this.ehrRepository.createEhrRecord(dto);
  }

  async updateEhrRecord(patientId: string, dto: any) {
    return this.ehrRepository.updateEhrRecord(patientId, dto);
  }

  async getEhrHistory(patientId: string) {
    return this.ehrRepository.getEhrHistory(patientId);
  }

  async getEhrAnalytics() {
    return this.ehrRepository.getEhrAnalytics();
  }
}
