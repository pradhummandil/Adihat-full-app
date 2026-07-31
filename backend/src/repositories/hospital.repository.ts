import { Injectable } from '@nestjs/common';
import { db } from '../config/firebase.config';

@Injectable()
export class HospitalRepository {
  private get collection() {
    return db().collection('hospitals');
  }

  async getHospitalProfile(hospitalId: string) {
    const doc = await this.collection.doc(hospitalId).get();
    if (!doc.exists) {
      return {
        hospitalId,
        name: 'ADIHAT Central Hospital',
        address: 'Sector 4 Healthcare Expressway',
        traumaLevel: 'Level 1 Trauma Center',
        totalBeds: 250,
        availableBeds: 42,
      };
    }
    return { hospitalId: doc.id, ...doc.data() };
  }

  async getDepartments(hospitalId: string) {
    return [
      { departmentId: 'DEP-CARD', name: 'Cardiology', doctorCount: 12, occupancy: '82%' },
      { departmentId: 'DEP-NEURO', name: 'Neurology', doctorCount: 8, occupancy: '75%' },
      { departmentId: 'DEP-EMG', name: 'Emergency & Trauma', doctorCount: 15, occupancy: '94%' },
      { departmentId: 'DEP-ICU', name: 'Intensive Care Unit', doctorCount: 10, occupancy: '90%' },
    ];
  }

  async getWards(hospitalId: string) {
    return [
      { wardName: 'ICU', totalBeds: 20, occupiedBeds: 18, availableBeds: 2 },
      { wardName: 'General Ward', totalBeds: 150, occupiedBeds: 120, availableBeds: 30 },
      { wardName: 'Private Deluxe', totalBeds: 50, occupiedBeds: 40, availableBeds: 10 },
      { wardName: 'Emergency Trauma', totalBeds: 30, occupiedBeds: 28, availableBeds: 2 },
    ];
  }

  async getBeds(hospitalId: string) {
    const snapshot = await db().collection('beds').limit(20).get();
    if (snapshot.empty) {
      return [
        { bedId: 'B-ICU-01', bedNumber: 'ICU-01', wardName: 'ICU', status: 'Occupied', patientId: 'PADHE35100' },
        { bedId: 'B-ICU-02', bedNumber: 'ICU-02', wardName: 'ICU', status: 'Available' },
        { bedId: 'B-GEN-101', bedNumber: 'GEN-101', wardName: 'General Ward', status: 'Occupied', patientId: 'PADH9823A' },
      ];
    }
    return snapshot.docs.map((doc) => ({ bedId: doc.id, ...doc.data() }));
  }

  async getOccupancyStats(hospitalId: string) {
    return {
      hospitalId,
      occupancyRate: '84%',
      totalCapacity: 250,
      occupiedBeds: 208,
      availableBeds: 42,
      opdDailyVolume: 142,
      ipdDailyVolume: 48,
      icuUsageRate: '90%',
    };
  }
}
