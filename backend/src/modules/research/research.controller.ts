import { Controller, Get, Post, Body, Param } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { ResearchService } from './research.service';

@ApiTags('Enterprise Clinical Research & Trial Protocol Services')
@Controller('research')
export class ResearchController {
  constructor(private readonly researchService: ResearchService) {}

  @Get('trials')
  @ApiOperation({ summary: 'Fetch Active Clinical Trials (Phase I-IV)' })
  async getClinicalTrials() {
    return this.researchService.getClinicalTrials();
  }

  @Post('trials')
  @ApiOperation({ summary: 'Create New Clinical Trial Study Protocol' })
  async createTrial(@Body() trialDto: any) {
    return this.researchService.createTrial(trialDto);
  }

  @Post('eligibility/match')
  @ApiOperation({ summary: 'Match Patient EHR Data Against Inclusion/Exclusion Criteria with Gemini AI Score' })
  async matchEligibility(@Body() body: { patientId: string; trialId: string }) {
    return this.researchService.matchEligibility(body.patientId, body.trialId);
  }

  @Post('participant/recruiting')
  @ApiOperation({ summary: 'Enroll Eligible Patient into Clinical Trial Study' })
  async enrollParticipant(@Body() enrollmentDto: any) {
    return this.researchService.enrollParticipant(enrollmentDto);
  }

  @Post('consent')
  @ApiOperation({ summary: 'Register Digital eConsent Signature for Protocol' })
  async recordConsent(@Body() consentDto: any) {
    return this.researchService.recordConsent(consentDto);
  }

  @Get('trial/:trialId/timeline')
  @ApiOperation({ summary: 'Fetch Trial Milestone Timeline (Enrollment, Dosing, Endpoint, Audit)' })
  async getTrialTimeline(@Param('trialId') trialId: string) {
    return this.researchService.getTrialTimeline(trialId);
  }

  @Get('fhir/research-study/:trialId')
  @ApiOperation({ summary: 'Export FHIR ResearchStudy & ResearchSubject JSON Resource' })
  async exportFhirResearchStudy(@Param('trialId') trialId: string) {
    return this.researchService.exportFhirResearchStudy(trialId);
  }

  @Get('dashboard')
  @ApiOperation({ summary: 'Fetch Clinical Research Command Dashboard Overview' })
  async getResearchDashboard() {
    return this.researchService.getResearchDashboard();
  }

  @Get('analytics')
  @ApiOperation({ summary: 'Fetch Real-Time Clinical Research Telemetry Metrics' })
  async getResearchAnalytics() {
    return this.researchService.getResearchAnalytics();
  }
}
