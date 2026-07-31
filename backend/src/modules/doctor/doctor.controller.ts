import { Controller, Get, Param, Put, Body, Query } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { DoctorRepository } from '../../repositories/doctor.repository';

@ApiTags('Doctor Services')
@Controller('doctors')
export class DoctorController {
  constructor(private readonly doctorRepository: DoctorRepository) {}

  @Get('search')
  @ApiOperation({ summary: 'Search Doctors by Name or Specialty' })
  async searchDoctor(@Query('q') query: string) {
    return this.doctorRepository.searchDoctor(query || '');
  }

  @Get(':id')
  @ApiOperation({ summary: 'Fetch Doctor Profile Details' })
  async getDoctor(@Param('id') id: string) {
    return this.doctorRepository.getDoctor(id);
  }

  @Put(':id')
  @ApiOperation({ summary: 'Update Doctor Profile Information' })
  async updateDoctor(@Param('id') id: string, @Body() data: any) {
    return this.doctorRepository.updateDoctor(id, data);
  }

  @Put(':id/availability')
  @ApiOperation({ summary: 'Toggle Doctor Real-Time Availability' })
  async setAvailability(
    @Param('id') id: string,
    @Body() body: { isAvailable: boolean },
  ) {
    return this.doctorRepository.availability(id, body.isAvailable);
  }
}
