import { Injectable } from '@nestjs/common';
import { db } from '../config/firebase.config';

@Injectable()
export class AppointmentRepository {
  private get collection() {
    return db().collection('appointments');
  }

  async createAppointment(data: any) {
    const appointmentId = data.appointmentId || `APT-${Date.now()}`;
    const payload = {
      appointmentId,
      patientId: data.patientId || 'PADHE35100',
      patientName: data.patientName || 'Patient',
      doctorId: data.doctorId || 'DOC-101',
      doctorName: data.doctorName || 'Dr. John',
      specialty: data.specialty || 'General',
      date: data.date || 'Today',
      timeSlot: data.timeSlot || '11:30 AM',
      consultationType: data.consultationType || 'Physical',
      status: data.status || 'Pending',
      createdAt: new Date().toISOString(),
    };

    await this.collection.doc(appointmentId).set(payload);
    return payload;
  }

  async cancelAppointment(appointmentId: string) {
    await this.collection.doc(appointmentId).update({
      status: 'Cancelled',
      cancelledAt: new Date().toISOString(),
    });
    return { appointmentId, status: 'Cancelled' };
  }

  async updateStatus(appointmentId: string, status: string) {
    await this.collection.doc(appointmentId).update({
      status,
      updatedAt: new Date().toISOString(),
    });
    return { appointmentId, status };
  }

  async streamAppointments(queryId: string) {
    const snapshot = await this.collection.limit(20).get();
    if (snapshot.empty) {
      return [
        {
          appointmentId: 'APT-9001',
          patientId: 'PADHE35100',
          patientName: 'Prashant Pradhan',
          doctorId: 'DOC-101',
          doctorName: 'Dr. John',
          specialty: 'Cardiologist',
          date: 'Today',
          timeSlot: '11:30 AM',
          consultationType: 'Physical',
          status: 'Accepted',
        },
      ];
    }
    return snapshot.docs
      .map((doc) => ({ appointmentId: doc.id, ...doc.data() }))
      .filter(
        (a: any) =>
          a.patientId === queryId ||
          a.doctorId === queryId ||
          queryId === 'ALL',
      );
  }

  async emergencyQueue() {
    const snapshot = await this.collection.limit(10).get();
    if (snapshot.empty) {
      return [
        {
          appointmentId: 'APT-EMG-01',
          patientId: 'PADHE35100',
          patientName: 'Prashant Pradhan',
          consultationType: 'Emergency',
          severity: 'Critical Level 1',
          status: 'Pending',
        },
      ];
    }
    return snapshot.docs
      .map((doc) => ({ appointmentId: doc.id, ...doc.data() }))
      .filter((a: any) => a.consultationType === 'Emergency' || a.status === 'Pending');
  }
}
