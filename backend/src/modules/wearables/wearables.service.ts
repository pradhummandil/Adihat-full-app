import { Injectable } from '@nestjs/common';
import { WearablesRepository } from './wearables.repository';

@Injectable()
export class WearablesService {
  constructor(private readonly wearablesRepository: WearablesRepository) {}

  async connectDevice(deviceDto: any) {
    return this.wearablesRepository.connectDevice(deviceDto);
  }

  async ingestTelemetry(telemetryDto: any) {
    return this.wearablesRepository.ingestTelemetry(telemetryDto);
  }

  async getPatientDevices(patientId: string) {
    return this.wearablesRepository.getPatientDevices(patientId);
  }

  async getPatientTelemetry(patientId: string) {
    return this.wearablesRepository.getPatientTelemetry(patientId);
  }

  async runAiAnalysis(patientId: string) {
    return this.wearablesRepository.runAiAnalysis(patientId);
  }

  async getWearablesAnalytics() {
    return this.wearablesRepository.getWearablesAnalytics();
  }
}
