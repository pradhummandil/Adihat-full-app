import { Controller, Get, Post, Patch, Body, Param } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { EhrService } from './ehr.service';

@ApiTags('Longitudinal Electronic Health Record (EHR) Services')
@Controller('ehr')
export class EhrController {
  constructor(private readonly ehrService: EhrService) {}

  @Get('analytics')
  @ApiOperation({ summary: 'Fetch Enterprise Longitudinal EHR Telemetry & Analytics' })
  async getEhrAnalytics() {
    return this.ehrService.getEhrAnalytics();
  }

  @Get(':patientId')
  @ApiOperation({ summary: 'Fetch Longitudinal Patient EHR Record' })
  async getEhrRecord(@Param('patientId') patientId: string) {
    return this.ehrService.getEhrRecord(patientId);
  }

  @Post('create')
  @ApiOperation({ summary: 'Create New Longitudinal EHR Record' })
  async createEhrRecord(@Body() dto: any) {
    return this.ehrService.createEhrRecord(dto);
  }

  @Patch('update')
  @ApiOperation({ summary: 'Update Existing Longitudinal EHR Record' })
  async updateEhrRecord(@Body() dto: { patientId: string; data: any }) {
    return this.ehrService.updateEhrRecord(dto.patientId, dto.data);
  }

  @Get('history/:patientId')
  @ApiOperation({ summary: 'Fetch Longitudinal EHR Revision History' })
  async getEhrHistory(@Param('patientId') patientId: string) {
    return this.ehrService.getEhrHistory(patientId);
  }
}
