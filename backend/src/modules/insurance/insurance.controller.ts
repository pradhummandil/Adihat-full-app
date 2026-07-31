import { Controller, Get, Post, Body, Param, Query } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { InsuranceService } from './insurance.service';

@ApiTags('Enterprise Insurance, Cashless Claims & Preauthorization Services')
@Controller('insurance')
export class InsuranceController {
  constructor(private readonly insuranceService: InsuranceService) {}

  @Post('validate-policy')
  @ApiOperation({ summary: 'Validate Insurance Policy & Cashless Eligibility' })
  async validatePolicy(@Body() body: { policyNumber: string; patientId: string }) {
    return this.insuranceService.validatePolicy(body.policyNumber, body.patientId);
  }

  @Post('preauth')
  @ApiOperation({ summary: 'Submit Hospital Cashless Preauthorization Request' })
  async submitPreAuth(@Body() preAuthDto: any) {
    return this.insuranceService.submitPreAuth(preAuthDto);
  }

  @Post('claims')
  @ApiOperation({ summary: 'File New Health Insurance Claim' })
  async fileClaim(@Body() claimDto: any) {
    return this.insuranceService.fileClaim(claimDto);
  }

  @Post('claims/:claimId/approve')
  @ApiOperation({ summary: 'Adjudicate / Approve Insurance Claim Settlement' })
  async adjudicateClaim(
    @Param('claimId') claimId: string,
    @Body() body: { status: string; approvedAmount?: number },
  ) {
    return this.insuranceService.adjudicateClaim(claimId, body.status, body.approvedAmount);
  }

  @Get('claims/patient/:patientId')
  @ApiOperation({ summary: 'Fetch Patient Claims History & Real-Time Track Status' })
  async getPatientClaims(@Param('patientId') patientId: string) {
    return this.insuranceService.getPatientClaims(patientId);
  }

  @Get('providers')
  @ApiOperation({ summary: 'Fetch Empaneled Insurance Providers & TPA Networks' })
  async getInsuranceProviders() {
    return this.insuranceService.getInsuranceProviders();
  }

  @Post('claims/:claimId/documents')
  @ApiOperation({ summary: 'Attach Hospital Bill & Medical Discharge Documents' })
  async attachClaimDocuments(@Param('claimId') claimId: string, @Body() body: { documents: string[] }) {
    return this.insuranceService.attachClaimDocuments(claimId, body.documents);
  }

  @Get('analytics')
  @ApiOperation({ summary: 'Fetch Real-Time Insurance Platform Telemetry & Analytics' })
  async getInsuranceAnalytics() {
    return this.insuranceService.getInsuranceAnalytics();
  }
}
