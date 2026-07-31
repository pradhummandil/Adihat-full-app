import { Controller, Get, Post, Body, Param } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { GovernmentService } from './government.service';

@ApiTags('Government Healthcare Integration, ABDM, ABHA & Universal Immunization')
@Controller('government')
export class GovernmentController {
  constructor(private readonly governmentService: GovernmentService) {}

  @Post('abdm/abha/generate')
  @ApiOperation({ summary: 'Generate / Link ABHA Health Number (14-digit) & ABHA Address' })
  async generateAbhaAddress(@Body() body: { patientId: string }) {
    return this.governmentService.generateAbhaAddress(body.patientId);
  }

  @Post('abdm/consent/request')
  @ApiOperation({ summary: 'Request ABDM Health Information Exchange (HIP/HIU) Consent' })
  async requestAbdmConsent(@Body() consentDto: any) {
    return this.governmentService.requestAbdmConsent(consentDto);
  }

  @Post('vaccination/register')
  @ApiOperation({ summary: 'Register Vaccine Dose in National Universal Immunization Registry' })
  async registerVaccination(@Body() vaccineDto: any) {
    return this.governmentService.registerVaccination(vaccineDto);
  }

  @Get('vaccination/patient/:patientId')
  @ApiOperation({ summary: 'Fetch Patient Vaccination History & QR Digital Certificates' })
  async getPatientVaccinations(@Param('patientId') patientId: string) {
    return this.governmentService.getPatientVaccinations(patientId);
  }

  @Post('reporting/public-health')
  @ApiOperation({ summary: 'Submit Mandatory Public Health & Disease Surveillance Report' })
  async submitPublicHealthReport(@Body() reportDto: any) {
    return this.governmentService.submitPublicHealthReport(reportDto);
  }

  @Get('fhir/abdm-bundle/:patientId')
  @ApiOperation({ summary: 'Export ABDM Compliant FHIR R4 Health Document Bundle' })
  async generateAbdmFhirBundle(@Param('patientId') patientId: string) {
    return this.governmentService.generateAbdmFhirBundle(patientId);
  }

  @Get('dashboard')
  @ApiOperation({ summary: 'Fetch National Health Portal & Surveillance Dashboard Overview' })
  async getGovernmentDashboard() {
    return this.governmentService.getGovernmentDashboard();
  }

  @Get('audit')
  @ApiOperation({ summary: 'Fetch Government Healthcare Audit Compliance Trail' })
  async getGovernmentAuditLogs() {
    return this.governmentService.getGovernmentAuditLogs();
  }
}
