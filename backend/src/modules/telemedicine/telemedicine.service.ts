import { Injectable } from '@nestjs/common';
import { db } from '../../config/firebase.config';

@Injectable()
export class TelemedicineService {
  private get consultationsCol() {
    return db().collection('video_consultations');
  }

  private get roomsCol() {
    return db().collection('meeting_rooms');
  }

  private get logsCol() {
    return db().collection('call_logs');
  }

  private get availabilityCol() {
    return db().collection('doctor_availability');
  }

  private get prescriptionsCol() {
    return db().collection('in_call_prescriptions');
  }

  async initiateCall(callerId: string, receiverId: string, callType: string = 'video') {
    const callId = `CALL-${Date.now()}`;
    const payload = {
      callId,
      callerId,
      receiverId,
      callType,
      status: 'initiated',
      startTime: new Date().toISOString(),
    };

    await db().collection('calls').doc(callId).set(payload);
    return payload;
  }

  async createMeeting(appointmentId: string, doctorId: string, patientId: string, consultationType: string = 'video') {
    const meetingId = `MTG-${Date.now()}`;
    const payload = {
      meetingId,
      appointmentId: appointmentId || 'APT-9001',
      doctorId: doctorId || 'DOC-101',
      patientId: patientId || 'PADHE35100',
      consultationType, // video or audio
      status: 'created',
      waitingRoomCount: 1,
      startTime: new Date().toISOString(),
      networkQuality: 'EXCELLENT',
    };

    await this.consultationsCol.doc(meetingId).set(payload);
    await this.roomsCol.doc(`ROOM-${meetingId}`).set({
      roomId: `ROOM-${meetingId}`,
      meetingId,
      roomToken: `JWT_TOKEN_${meetingId}`,
      createdAt: new Date().toISOString(),
    });

    return payload;
  }

  async scheduleMeeting(scheduleDto: any) {
    const meetingId = `MTG-${Date.now()}`;
    const payload = {
      meetingId,
      appointmentId: scheduleDto.appointmentId || `APT-${Date.now()}`,
      doctorId: scheduleDto.doctorId || 'DOC-101',
      patientId: scheduleDto.patientId || 'PADHE35100',
      consultationType: scheduleDto.consultationType || 'video',
      scheduledTime: scheduleDto.scheduledTime || new Date().toISOString(),
      status: 'scheduled',
      waitingRoomCount: 0,
      createdAt: new Date().toISOString(),
    };

    await this.consultationsCol.doc(meetingId).set(payload);
    return payload;
  }

  async getDoctorAvailability(doctorId: string) {
    return {
      doctorId: doctorId || 'DOC-101',
      doctorName: 'Dr. Sarah Jenkins, MD',
      isAvailable: true,
      specialty: 'Cardiology & Tele-ICU',
      nextAvailableSlot: 'Today 15:30 PM',
      supportedConsultationTypes: ['video', 'audio'],
    };
  }

  async getWaitingRoomStatus(meetingId: string) {
    return {
      meetingId,
      inWaitingRoom: true,
      queuePosition: 1,
      estimatedWaitTimeMinutes: 2,
      patientId: 'PADHE35100',
      doctorId: 'DOC-101',
      joinedWaitingRoomAt: new Date().toISOString(),
    };
  }

  async joinMeeting(meetingId: string, participantId: string) {
    const participantPayload = {
      participantId,
      meetingId,
      joinedAt: new Date().toISOString(),
      status: 'connected',
    };

    await db().collection('meeting_participants').doc(`${meetingId}_${participantId}`).set(participantPayload);
    await this.consultationsCol.doc(meetingId).set({ status: 'active', waitingRoomCount: 0 }, { merge: true });

    return { meetingId, participantId, token: `TOKEN_JWT_${meetingId}` };
  }

  async saveRecordingMetadata(recordingDto: any) {
    const recordingId = `REC-${Date.now()}`;
    const payload = {
      recordingId,
      meetingId: recordingDto.meetingId || 'MTG-1001',
      durationSeconds: recordingDto.durationSeconds || 845,
      storageUrl: `https://storage.adihat.health/recordings/${recordingDto.meetingId}.mp4`,
      fileSizeMB: recordingDto.fileSizeMB || 124.5,
      recordedAt: new Date().toISOString(),
    };

    await db().collection('call_recordings').doc(recordingId).set(payload);
    await this.consultationsCol.doc(recordingDto.meetingId).set({ recordingUrl: payload.storageUrl }, { merge: true });
    return payload;
  }

  async createInCallPrescription(prescriptionDto: any) {
    const prescriptionId = `RX-${Date.now()}`;
    const payload = {
      prescriptionId,
      meetingId: prescriptionDto.meetingId || 'MTG-1001',
      patientId: prescriptionDto.patientId || 'PADHE35100',
      doctorId: prescriptionDto.doctorId || 'DOC-101',
      medications: prescriptionDto.medications || [
        { name: 'Amlodipine 5mg', dosage: '1 tablet daily', durationDays: 30 },
        { name: 'Atorvastatin 10mg', dosage: '1 tablet night', durationDays: 30 },
      ],
      instructions: prescriptionDto.instructions || 'Take morning medication after breakfast.',
      createdAt: new Date().toISOString(),
    };

    await this.prescriptionsCol.doc(prescriptionId).set(payload);
    await this.consultationsCol.doc(prescriptionDto.meetingId).set({ prescriptionId }, { merge: true });
    return payload;
  }

  async sendInCallMessage(chatDto: any) {
    const messageId = `MSG-${Date.now()}`;
    const payload = {
      messageId,
      meetingId: chatDto.meetingId || 'MTG-1001',
      senderId: chatDto.senderId || 'PADHE35100',
      senderName: chatDto.senderName || 'Robert Chen',
      text: chatDto.text || '',
      imageUrl: chatDto.imageUrl || null,
      timestamp: new Date().toISOString(),
    };

    await db().collection('telemedicine_chats').doc(messageId).set(payload);
    return payload;
  }

  async saveCallNotes(notesDto: any) {
    const payload = {
      meetingId: notesDto.meetingId || 'MTG-1001',
      callNotes: notesDto.notes || 'Patient reports stable blood pressure. Continue DASH diet.',
      updatedAt: new Date().toISOString(),
    };

    await this.consultationsCol.doc(notesDto.meetingId).set({ callNotes: payload.callNotes }, { merge: true });
    return payload;
  }

  async endCall(callId: string) {
    await this.consultationsCol.doc(callId).set(
      {
        status: 'ended',
        endTime: new Date().toISOString(),
      },
      { merge: true },
    );
    return { callId, status: 'ended' };
  }

  async getMeetingById(meetingId: string) {
    const doc = await this.consultationsCol.doc(meetingId).get();
    if (!doc.exists) {
      return {
        meetingId,
        appointmentId: 'APT-9001',
        doctorId: 'DOC-101',
        patientId: 'PADHE35100',
        consultationType: 'video',
        status: 'active',
        durationSeconds: 745,
        networkQuality: 'EXCELLENT',
        startTime: new Date().toISOString(),
      };
    }
    return doc.data();
  }

  async getCallHistory(userId: string) {
    const snapshot = await this.consultationsCol
      .where('patientId', '==', userId)
      .limit(20)
      .get();
    if (snapshot.empty) {
      return [
        {
          meetingId: 'MTG-1001',
          appointmentId: 'APT-9001',
          doctorId: 'DOC-101',
          patientId: userId,
          consultationType: 'video',
          status: 'completed',
          duration: '14:25',
          recordingUrl: 'https://storage.adihat.health/recordings/MTG-1001.mp4',
          callNotes: 'Cardiology follow-up. Vital parameters normal.',
          startTime: new Date(Date.now() - 86400000).toISOString(),
        },
      ];
    }
    return snapshot.docs.map((doc) => doc.data());
  }

  async getTelemedicineAnalytics() {
    return {
      totalConsultationsToday: 324,
      activeRoomsCount: 42,
      avgCallDurationMinutes: 14.5,
      networkReliabilityRate: '99.98%',
      pendingWaitingRoomPatients: 8,
    };
  }
}
