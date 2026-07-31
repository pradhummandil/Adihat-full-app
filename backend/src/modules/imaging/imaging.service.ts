import { Injectable } from '@nestjs/common';
import { ImagingRepository } from './imaging.repository';

@Injectable()
export class ImagingService {
  constructor(private readonly imagingRepository: ImagingRepository) {}

  async getStudiesByPatientId(patientId: string) {
    return this.imagingRepository.getStudiesByPatientId(patientId);
  }

  async getStudyByUid(studyUid: string) {
    return this.imagingRepository.getStudyByUid(studyUid);
  }

  async createRadiologyReport(reportDto: any) {
    return this.imagingRepository.saveRadiologyReport(reportDto);
  }

  async getReportByStudyUid(studyUid: string) {
    return this.imagingRepository.getReportByStudyUid(studyUid);
  }

  async getImagingAnalytics() {
    return this.imagingRepository.getImagingAnalytics();
  }

  async getDicomMetadata(studyUid: string) {
    return this.imagingRepository.getDicomMetadata(studyUid);
  }

  async runAiAnalysis(studyUid: string) {
    return this.imagingRepository.runAiAnalysis(studyUid);
  }

  async saveAnnotation(annotationDto: any) {
    return this.imagingRepository.saveAnnotation(annotationDto);
  }
}
