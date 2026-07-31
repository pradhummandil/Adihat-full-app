import { Controller, Get, Post, Body, Param } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { RpmService } from './rpm.service';

@ApiTags('Enterprise Remote Patient Monitoring (RPM) Services')
@Controller('rpm')
export class RpmController {
  constructor(private readonly rpmService: RpmService) {}

  @Post('vitals')
  @ApiOperation({ summary: 'Ingest Live Vitals & Trigger Automated Abnormal Alert Detection' })
  async ingestVitals(@Body() vitalsDto: any) {
    return this.rpmService.ingestVitals(vitalsDto);
  }

  @Get('patient/:patientId')
  @ApiOperation({ summary: 'Fetch Continuous RPM Vitals Stream & Compliance History' })
  async getPatientRpmData(@Param('patientId') patientId: string) {
    return this.rpmService.getPatientRpmData(patientId);
  }

  @Get('alerts/doctor/:doctorId')
  @ApiOperation({ summary: 'Fetch Doctor Abnormal RPM Alerts Feed' })
  async getDoctorAlerts(@Param('doctorId') doctorId: string) {
    return this.rpmService.getDoctorAlerts(doctorId);
  }

  @Post('compliance')
  @ApiOperation({ summary: 'Log Daily Patient Medication Compliance & Adherence' })
  async logMedicationCompliance(@Body() complianceDto: any) {
    return this.rpmService.logMedicationCompliance(complianceDto);
  }

  @Post('ai-risk')
  @ApiOperation({ summary: 'Run Gemini AI 30-Day Readmission & Decompensation Risk Prediction' })
  async runAiRiskPrediction(@Body() body: { patientId: string }) {
    return this.rpmService.runAiRiskPrediction(body.patientId);
  }

  @Get('hospital/dashboard')
  @ApiOperation({ summary: 'Fetch Hospital Tele-ICU RPM Command Dashboard Overview' })
  async getHospitalRpmDashboard() {
    return this.rpmService.getHospitalRpmDashboard();
  }

  @Get('analytics')
  @ApiOperation({ summary: 'Fetch Global RPM Telemetry Analytics' })
  async getRpmAnalytics() {
    return this.rpmService.getRpmAnalytics();
  }
}
