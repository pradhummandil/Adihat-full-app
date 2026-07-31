import { Controller, Get, Post, Body, Param } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { ImagingService } from './imaging.service';

@ApiTags('Enterprise PACS Medical Imaging & Radiology Services')
@Controller('imaging')
export class ImagingController {
  constructor(private readonly imagingService: ImagingService) {}

  @Get('analytics')
  @ApiOperation({ summary: 'Fetch Enterprise PACS Medical Imaging Telemetry & Analytics' })
  async getAnalytics() {
    return this.imagingService.getImagingAnalytics();
  }

  @Get('patient/:patientId')
  @ApiOperation({ summary: 'Fetch Patient DICOM Imaging Studies by PADH Patient ID' })
  async getStudiesByPatientId(@Param('patientId') patientId: string) {
    return this.imagingService.getStudiesByPatientId(patientId);
  }

  @Get('study/:studyUid')
  @ApiOperation({ summary: 'Fetch DICOM Study Metadata by Study Instance UID' })
  async getStudyByUid(@Param('studyUid') studyUid: string) {
    return this.imagingService.getStudyByUid(studyUid);
  }

  @Get('metadata/:studyUid')
  @ApiOperation({ summary: 'Fetch Detailed DICOM Header Tags & Modality Parameters' })
  async getDicomMetadata(@Param('studyUid') studyUid: string) {
    return this.imagingService.getDicomMetadata(studyUid);
  }

  @Post('analyze-ai')
  @ApiOperation({ summary: 'Run Gemini AI Radiomics Scan Analysis (Nodule & Fracture Detection)' })
  async runAiAnalysis(@Body() body: { studyUid: string }) {
    return this.imagingService.runAiAnalysis(body.studyUid);
  }

  @Post('annotation')
  @ApiOperation({ summary: 'Persist DICOM Measure & Freehand Image Annotation' })
  async saveAnnotation(@Body() annotationDto: any) {
    return this.imagingService.saveAnnotation(annotationDto);
  }

  @Post('report')
  @ApiOperation({ summary: 'Persist Radiology Impression Report for DICOM Study' })
  async createRadiologyReport(@Body() reportDto: any) {
    return this.imagingService.createRadiologyReport(reportDto);
  }

  @Get('report/:studyUid')
  @ApiOperation({ summary: 'Fetch Radiology Impression Report by Study Instance UID' })
  async getReportByStudyUid(@Param('studyUid') studyUid: string) {
    return this.imagingService.getReportByStudyUid(studyUid);
  }
}
