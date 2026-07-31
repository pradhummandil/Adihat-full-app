import { Controller, Get, Post, Body, Param } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { WearablesService } from './wearables.service';

@ApiTags('Enterprise Wearables, IoT Vitals & Biometric Stream Services')
@Controller('wearables')
export class WearablesController {
  constructor(private readonly wearablesService: WearablesService) {}

  @Post('device/connect')
  @ApiOperation({ summary: 'Connect / Pair Wearable Device Source (Google Fit, Apple Health, Fitbit, Garmin, Samsung, BLE)' })
  async connectDevice(@Body() deviceDto: any) {
    return this.wearablesService.connectDevice(deviceDto);
  }

  @Post('sync')
  @ApiOperation({ summary: 'Ingest Batch / Realtime Biometric Telemetry Stream (HR, SpO2, BP, Sleep, Steps)' })
  async ingestTelemetry(@Body() telemetryDto: any) {
    return this.wearablesService.ingestTelemetry(telemetryDto);
  }

  @Get('devices/:patientId')
  @ApiOperation({ summary: 'Fetch Paired Wearable Devices for Patient' })
  async getPatientDevices(@Param('patientId') patientId: string) {
    return this.wearablesService.getPatientDevices(patientId);
  }

  @Get('telemetry/:patientId')
  @ApiOperation({ summary: 'Fetch Real-time Biometric Vitals Stream for Patient' })
  async getPatientTelemetry(@Param('patientId') patientId: string) {
    return this.wearablesService.getPatientTelemetry(patientId);
  }

  @Post('ai-analyze')
  @ApiOperation({ summary: 'Run Gemini AI Telemetry Analysis (Arrhythmia & Sleep Apnea Risk Screening)' })
  async runAiAnalysis(@Body() body: { patientId: string }) {
    return this.wearablesService.runAiAnalysis(body.patientId);
  }

  @Get('analytics')
  @ApiOperation({ summary: 'Fetch Global Wearable IoT Telemetry Metrics' })
  async getWearablesAnalytics() {
    return this.wearablesService.getWearablesAnalytics();
  }
}
