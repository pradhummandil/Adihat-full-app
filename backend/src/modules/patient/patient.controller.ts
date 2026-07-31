import { Controller, Get, Param, Post, Body, Put, Query } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { PatientRepository } from '../../repositories/patient.repository';

@ApiTags('Patient Services & Wearable Sync')
@Controller('patients')
export class PatientController {
  constructor(private readonly patientRepository: PatientRepository) {}

  @Get('search')
  @ApiOperation({ summary: 'Search Patients by Name or PADH ID' })
  async searchPatient(@Query('q') query: string) {
    return this.patientRepository.searchPatient(query || '');
  }

  @Get(':id')
  @ApiOperation({ summary: 'Fetch Longitudinal Patient Profile by PADH ID' })
  async getPatientProfile(@Param('id') id: string) {
    return this.patientRepository.getPatient(id);
  }

  @Put(':id')
  @ApiOperation({ summary: 'Update Patient Demographic Profile' })
  async updatePatient(@Param('id') id: string, @Body() data: any) {
    return this.patientRepository.updatePatient(id, data);
  }

  @Post()
  @ApiOperation({ summary: 'Create New Patient Profile' })
  async createPatient(@Body() data: any) {
    return this.patientRepository.createPatient(data);
  }

  @Post(':id/wearables/sync')
  @ApiOperation({ summary: 'Batch Sync Wearable Sensor Vitals to Patient Timeline' })
  async syncWearableVitals(
    @Param('id') id: string,
    @Body() body: { vitals: any[] },
  ) {
    return this.patientRepository.syncWearableVitalsBatch(id, body.vitals || []);
  }

  @Get(':id/wearables/analytics')
  @ApiOperation({ summary: 'Fetch Wearable Platform Sync Telemetry & Device Analytics' })
  async getWearableAnalytics(@Param('id') id: string) {
    return this.patientRepository.getWearableAnalytics(id);
  }
}
