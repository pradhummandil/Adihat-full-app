import { Controller, Get, Post, Put, Body, Param, Query } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { AppointmentRepository } from '../../repositories/appointment.repository';
import { CreateAppointmentDto } from '../../dto/create-appointment.dto';

@ApiTags('Appointment Services')
@Controller('appointments')
export class AppointmentController {
  constructor(private readonly appointmentRepository: AppointmentRepository) {}

  @Get('stream/:id')
  @ApiOperation({ summary: 'Stream Appointments by Patient ID or Doctor ID' })
  async streamAppointments(@Param('id') id: string) {
    return this.appointmentRepository.streamAppointments(id);
  }

  @Get('emergency-queue')
  @ApiOperation({ summary: 'Fetch Live Emergency Consultation Queue' })
  async emergencyQueue() {
    return this.appointmentRepository.emergencyQueue();
  }

  @Post('book')
  @ApiOperation({ summary: 'Book Doctor Consultation' })
  async createAppointment(@Body() bookingDto: CreateAppointmentDto) {
    return this.appointmentRepository.createAppointment(bookingDto);
  }

  @Put(':id/status')
  @ApiOperation({ summary: 'Update Appointment Status (Accepted, Cancelled, Completed)' })
  async updateStatus(
    @Param('id') id: string,
    @Body() body: { status: string },
  ) {
    return this.appointmentRepository.updateStatus(id, body.status);
  }

  @Put(':id/cancel')
  @ApiOperation({ summary: 'Cancel Scheduled Appointment' })
  async cancelAppointment(@Param('id') id: string) {
    return this.appointmentRepository.cancelAppointment(id);
  }
}
