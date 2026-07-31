import {
  WebSocketGateway,
  WebSocketServer,
  SubscribeMessage,
  MessageBody,
  ConnectedSocket,
} from '@nestjs/websockets';
import { Server, Socket } from 'socket.io';

@WebSocketGateway({
  cors: {
    origin: '*',
  },
  namespace: 'events',
})
export class EventsGateway {
  @WebSocketServer()
  server: Server;

  @SubscribeMessage('subscribe_appointments')
  handleAppointmentEvent(
    @MessageBody() data: { patientId: string },
    @ConnectedSocket() client: Socket,
  ) {
    console.log(`🔌 [WS] Client ${client.id} subscribed to appointments for ${data.patientId}`);
    client.emit('appointment_update', {
      event: 'APPOINTMENT_ACCEPTED',
      appointmentId: 'APT-9001',
      status: 'Accepted',
      timestamp: new Date().toISOString(),
    });
  }

  @SubscribeMessage('subscribe_emergency')
  handleEmergencyEvent(
    @MessageBody() data: { ambulanceId?: string },
    @ConnectedSocket() client: Socket,
  ) {
    console.log(`🔌 [WS] Client ${client.id} subscribed to live emergency dispatch feed`);
    client.emit('emergency_update', {
      event: 'AMBULANCE_EN_ROUTE',
      requestId: 'SOS-9901',
      eta: '5 mins',
      assignedFleetId: data.ambulanceId || 'AMB-108',
      timestamp: new Date().toISOString(),
    });
  }

  @SubscribeMessage('subscribe_doctor_queue')
  handleDoctorQueueEvent(
    @MessageBody() data: { doctorId: string },
    @ConnectedSocket() client: Socket,
  ) {
    console.log(`🔌 [WS] Client ${client.id} subscribed to live doctor consultation queue for ${data.doctorId}`);
    client.emit('queue_update', {
      event: 'PATIENT_IN_CONSULTATION',
      doctorId: data.doctorId,
      currentToken: 14,
      waitingCount: 6,
      timestamp: new Date().toISOString(),
    });
  }

  @SubscribeMessage('subscribe_notifications')
  handleNotificationEvent(
    @MessageBody() data: { userId: string },
    @ConnectedSocket() client: Socket,
  ) {
    console.log(`🔌 [WS] Client ${client.id} subscribed to real-time notifications for ${data.userId}`);
    client.emit('notification_update', {
      event: 'NEW_LAB_REPORT_READY',
      title: 'Diagnostic Test Report Published',
      body: 'HbA1c test report is ready for viewing.',
      timestamp: new Date().toISOString(),
    });
  }
}
