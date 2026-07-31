import { Controller, Post, Body } from '@nestjs/common';
import { ApiTags, ApiOperation } from '@nestjs/swagger';
import { NotificationService } from './notification.service';

@ApiTags('Notification Services')
@Controller('notifications')
export class NotificationController {
  constructor(private readonly notificationService: NotificationService) {}

  @Post('push')
  @ApiOperation({ summary: 'Send FCM Push Notification to Single Device' })
  async sendPush(@Body() body: { fcmToken: string; title: string; body: string; data?: Record<string, string> }) {
    return this.notificationService.sendPushNotification(body.fcmToken, body.title, body.body, body.data);
  }

  @Post('topic')
  @ApiOperation({ summary: 'Broadcast FCM Notification to Topic Group' })
  async sendTopic(@Body() body: { topic: string; title: string; body: string }) {
    return this.notificationService.sendToTopic(body.topic, body.title, body.body);
  }

  @Post('emergency-alert')
  @ApiOperation({ summary: 'Broadcast Critical Emergency Dispatch Alert' })
  async sendEmergencyAlert(@Body() body: { patientId: string; emergencyType: string; location: string }) {
    return this.notificationService.sendEmergencyAlert(body.patientId, body.emergencyType, body.location);
  }
}
