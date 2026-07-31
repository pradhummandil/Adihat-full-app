import { Controller, Post, Body, Get, Param, Query } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { TelemedicineService } from './telemedicine.service';

@ApiTags('Telemedicine Video & Audio Consultation Services')
@Controller('telemedicine')
export class TelemedicineController {
  constructor(private readonly telemedicineService: TelemedicineService) {}

  @Post('create')
  @ApiOperation({ summary: 'Create Telemedicine Video or Audio Consultation Room' })
  async createMeeting(@Body() body: { appointmentId: string; doctorId: string; patientId: string; consultationType?: string }) {
    return this.telemedicineService.createMeeting(body.appointmentId, body.doctorId, body.patientId, body.consultationType);
  }

  @Post('schedule')
  @ApiOperation({ summary: 'Schedule Telemedicine Video Consultation Slot' })
  async scheduleMeeting(@Body() scheduleDto: any) {
    return this.telemedicineService.scheduleMeeting(scheduleDto);
  }

  @Get('doctor/availability')
  @ApiOperation({ summary: 'Fetch Doctor Tele-Consultation Availability & Next Slots' })
  async getDoctorAvailability(@Query('doctorId') doctorId: string) {
    return this.telemedicineService.getDoctorAvailability(doctorId);
  }

  @Get('waiting-room/:meetingId')
  @ApiOperation({ summary: 'Fetch Waiting Room Lobby Status & Queue Position' })
  async getWaitingRoomStatus(@Param('meetingId') meetingId: string) {
    return this.telemedicineService.getWaitingRoomStatus(meetingId);
  }

  @Post('join')
  @ApiOperation({ summary: 'Join Active Telemedicine Consultation Room' })
  async joinMeeting(@Body() body: { meetingId: string; participantId: string }) {
    return this.telemedicineService.joinMeeting(body.meetingId, body.participantId);
  }

  @Post('recording/metadata')
  @ApiOperation({ summary: 'Log Call Recording Metadata & Cloud Storage Reference' })
  async saveRecordingMetadata(@Body() recordingDto: any) {
    return this.telemedicineService.saveRecordingMetadata(recordingDto);
  }

  @Post('prescription')
  @ApiOperation({ summary: 'Generate Digital Prescription During Live Telemedicine Call' })
  async createInCallPrescription(@Body() prescriptionDto: any) {
    return this.telemedicineService.createInCallPrescription(prescriptionDto);
  }

  @Post('chat/message')
  @ApiOperation({ summary: 'Send In-Call Live Chat Message or Image Attachment' })
  async sendInCallMessage(@Body() chatDto: any) {
    return this.telemedicineService.sendInCallMessage(chatDto);
  }

  @Post('call-notes')
  @ApiOperation({ summary: 'Save Clinical Consultation Call Notes' })
  async saveCallNotes(@Body() notesDto: any) {
    return this.telemedicineService.saveCallNotes(notesDto);
  }

  @Post('end')
  @ApiOperation({ summary: 'End Telemedicine Consultation Session' })
  async endMeeting(@Body() body: { meetingId: string }) {
    return this.telemedicineService.endCall(body.meetingId);
  }

  @Get('analytics')
  @ApiOperation({ summary: 'Fetch Realtime Telemedicine Telemetry & Analytics' })
  async getAnalytics() {
    return this.telemedicineService.getTelemedicineAnalytics();
  }

  @Get(':meetingId')
  @ApiOperation({ summary: 'Fetch Telemedicine Room Details by Meeting ID' })
  async getMeetingById(@Param('meetingId') meetingId: string) {
    return this.telemedicineService.getMeetingById(meetingId);
  }

  @Get('history/:patientId')
  @ApiOperation({ summary: 'Fetch Telemedicine Consultation History for Patient' })
  async getMeetingHistory(@Param('patientId') patientId: string) {
    return this.telemedicineService.getCallHistory(patientId);
  }
}
