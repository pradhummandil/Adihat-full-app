import { Controller, Get, Post, Put, Body, Param } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { AmbulanceRepository } from '../../repositories/ambulance.repository';

@ApiTags('Emergency Ambulance Services')
@Controller('ambulances')
export class AmbulanceController {
  constructor(private readonly ambulanceRepository: AmbulanceRepository) {}

  @Post('sos')
  @ApiOperation({ summary: 'Trigger Emergency SOS Request' })
  async triggerSos(@Body() sosDto: any) {
    return this.ambulanceRepository.triggerSos(sosDto);
  }

  @Put('requests/:id/dispatch')
  @ApiOperation({ summary: 'Dispatch Ambulance Unit to Incident Location' })
  async dispatchAmbulance(
    @Param('id') id: string,
    @Body() body: { fleetId: string },
  ) {
    return this.ambulanceRepository.dispatchAmbulance(id, body.fleetId || 'AMB-108');
  }

  @Get('fleet')
  @ApiOperation({ summary: 'Fetch Real-Time Ambulance Fleet Status' })
  async getFleet() {
    return this.ambulanceRepository.getFleet();
  }

  @Put('requests/:id/eta')
  @ApiOperation({ summary: 'Update En-Route Ambulance ETA' })
  async updateEta(
    @Param('id') id: string,
    @Body() body: { estimatedEta: string },
  ) {
    return this.ambulanceRepository.updateEta(id, body.estimatedEta || '5 mins');
  }

  @Post('paramedic-report')
  @ApiOperation({ summary: 'Save En-Route Paramedic Clinical Vitals & Handover Notes' })
  async saveParamedicReport(@Body() reportDto: any) {
    return this.ambulanceRepository.saveParamedicReport(reportDto);
  }
}
