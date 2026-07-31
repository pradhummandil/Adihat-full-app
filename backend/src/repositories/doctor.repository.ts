import { Injectable } from '@nestjs/common';
import { db } from '../config/firebase.config';

@Injectable()
export class DoctorRepository {
  private get collection() {
    return db().collection('doctors');
  }

  async getDoctor(doctorId: string) {
    const doc = await this.collection.doc(doctorId).get();
    if (!doc.exists) {
      return {
        doctorId,
        name: 'Dr. John',
        specialty: 'Cardiologist',
        hospitalName: 'ADIHAT Central Hospital',
        rating: '4.9',
        isAvailable: true,
      };
    }
    return { doctorId: doc.id, ...doc.data() };
  }

  async searchDoctor(query: string) {
    const snapshot = await this.collection.limit(10).get();
    if (snapshot.empty) {
      return [
        {
          doctorId: 'DOC-101',
          name: 'Dr. John',
          specialty: 'Cardiologist',
          hospitalName: 'ADIHAT Central Hospital',
          rating: '4.9',
          isAvailable: true,
        },
        {
          doctorId: 'DOC-102',
          name: 'Dr. Anshika Gupta',
          specialty: 'General Physician',
          hospitalName: 'ADIHAT Emergency Care',
          rating: '4.8',
          isAvailable: true,
        },
      ];
    }
    return snapshot.docs
      .map((doc) => ({ doctorId: doc.id, ...doc.data() }))
      .filter((d: any) =>
        d.name?.toLowerCase().includes(query.toLowerCase()) ||
        d.specialty?.toLowerCase().includes(query.toLowerCase()),
      );
  }

  async updateDoctor(doctorId: string, data: any) {
    await this.collection.doc(doctorId).set(
      {
        ...data,
        updatedAt: new Date().toISOString(),
      },
      { merge: true },
    );
    return this.getDoctor(doctorId);
  }

  async availability(doctorId: string, isAvailable: boolean) {
    await this.collection.doc(doctorId).set(
      {
        isAvailable,
        lastAvailabilityUpdate: new Date().toISOString(),
      },
      { merge: true },
    );
    return { doctorId, isAvailable };
  }
}
