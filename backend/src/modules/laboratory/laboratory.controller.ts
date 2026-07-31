import { Controller, Get, Post, Put, Body, Param } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { LaboratoryRepository } from '../../repositories/laboratory.repository';

@ApiTags('Laboratory Services')
@Controller('laboratories')
export class LaboratoryController {
  constructor(private readonly labRepository: LaboratoryRepository) {}

  @Post('orders')
  @ApiOperation({ summary: 'Create New Diagnostic Lab Order' })
  async createOrder(@Body() orderDto: any) {
    return this.labRepository.createOrder(orderDto);
  }

  @Put('orders/:id/status')
  @ApiOperation({ summary: 'Update Lab Order Processing Status' })
  async updateStatus(
    @Param('id') id: string,
    @Body() body: { status: string },
  ) {
    return this.labRepository.updateStatus(id, body.status);
  }

  @Post('reports')
  @ApiOperation({ summary: 'Upload Diagnostic Test Report' })
  async uploadReport(@Body() reportDto: any) {
    return this.labRepository.uploadReport(reportDto);
  }

  @Put('reports/:id/verify')
  @ApiOperation({ summary: 'Pathologist Digital Report Verification' })
  async verifyReport(
    @Param('id') id: string,
    @Body() body: { pathologistSignature: string },
  ) {
    return this.labRepository.verifyReport(id, body.pathologistSignature);
  }
}
