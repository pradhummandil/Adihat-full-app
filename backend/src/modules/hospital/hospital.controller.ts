import { Controller, Get, Param } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { HospitalRepository } from '../../repositories/hospital.repository';

@ApiTags('Hospital Services')
@Controller('hospitals')
export class HospitalController {
  constructor(private readonly hospitalRepository: HospitalRepository) {}

  @Get(':id')
  @ApiOperation({ summary: 'Fetch Hospital Profile' })
  async getHospitalProfile(@Param('id') id: string) {
    return this.hospitalRepository.getHospitalProfile(id);
  }

  @Get(':id/departments')
  @ApiOperation({ summary: 'Fetch Hospital Departments' })
  async getDepartments(@Param('id') id: string) {
    return this.hospitalRepository.getDepartments(id);
  }

  @Get(':id/wards')
  @ApiOperation({ summary: 'Fetch Hospital Wards' })
  async getWards(@Param('id') id: string) {
    return this.hospitalRepository.getWards(id);
  }

  @Get(':id/beds')
  @ApiOperation({ summary: 'Fetch Live Hospital Beds Occupancy Grid' })
  async getBeds(@Param('id') id: string) {
    return this.hospitalRepository.getBeds(id);
  }

  @Get(':id/occupancy')
  @ApiOperation({ summary: 'Fetch Hospital Occupancy Statistics' })
  async getOccupancyStats(@Param('id') id: string) {
    return this.hospitalRepository.getOccupancyStats(id);
  }
}
