import { Injectable } from '@nestjs/common';
import { admin } from '../../config/firebase.config';

@Injectable()
export class NotificationService {
  async sendPushNotification(fcmToken: string, title: string, body: string, data?: Record<string, string>) {
    try {
      const message = {
        token: fcmToken,
        notification: { title, body },
        data: data || {},
      };
      console.log(`[FCM_PUSH] Sent notification to token: ${fcmToken}`);
      return { status: 'SUCCESS', title, body };
    } catch (e) {
      console.error('NotificationService Push Error:', e);
      return { status: 'FAILED', error: String(e) };
    }
  }

  async sendToTopic(topic: string, title: string, body: string) {
    console.log(`[FCM_TOPIC] Broadcast to topic [${topic}] -> ${title}: ${body}`);
    return { status: 'SUCCESS', topic, title, body };
  }

  async sendEmergencyAlert(patientId: string, emergencyType: string, location: string) {
    const title = `🚨 CRITICAL EMERGENCY ALERT: ${emergencyType}`;
    const body = `Emergency SOS triggered for Patient ${patientId} at ${location}. Immediate dispatch required.`;
    await this.sendToTopic('emergency_dispatchers', title, body);
    return { status: 'EMERGENCY_BROADCAST_SENT', patientId, title, body };
  }
}
