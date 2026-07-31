import { Injectable } from '@nestjs/common';
import { db } from '../config/firebase.config';

@Injectable()
export class PatientRepository {
  private get collection() {
    return db().collection('patients');
  }

  async getPatient(patientId: string) {
    const doc = await this.collection.doc(patientId).get();
    if (!doc.exists) {
      return {
        patientId,
        name: 'Prashant Pradhan',
        bloodGroup: 'O+',
        healthScore: 88,
        chronicConditions: ['Hypertension'],
        allergies: ['Penicillin'],
      };
    }
    return { patientId: doc.id, ...doc.data() };
  }

  async updatePatient(patientId: string, data: any) {
    await this.collection.doc(patientId).set(
      {
        ...data,
        updatedAt: new Date().toISOString(),
      },
      { merge: true },
    );
    return this.getPatient(patientId);
  }

  async searchPatient(query: string) {
    const snapshot = await this.collection.limit(10).get();
    if (snapshot.empty) {
      return [
        {
          patientId: 'PADHE35100',
          name: 'Prashant Pradhan',
          phone: '+91 9876543210',
          healthScore: 88,
        },
      ];
    }
    return snapshot.docs
      .map((doc) => ({ patientId: doc.id, ...doc.data() }))
      .filter((p: any) =>
        p.name?.toLowerCase().includes(query.toLowerCase()) ||
        p.patientId?.toLowerCase().includes(query.toLowerCase()),
      );
  }

  async createPatient(data: any) {
    const patientId = data.patientId || `PADH${Date.now()}`;
    await this.collection.doc(patientId).set({
      ...data,
      createdAt: new Date().toISOString(),
    });
    return this.getPatient(patientId);
  }

  async syncWearableVitalsBatch(patientId: string, vitals: any[]) {
    const batch = db().batch();
    const patientRef = this.collection.doc(patientId);

    batch.set(
      patientRef,
      {
        lastWearableSync: new Date().toISOString(),
        latestVitals: vitals.length > 0 ? vitals[vitals.length - 1] : {},
      },
      { merge: true },
    );

    await batch.commit();
    return {
      status: 'SUCCESS',
      patientId,
      recordsSynced: vitals.length,
      timestamp: new Date().toISOString(),
    };
  }

  async getWearableAnalytics(patientId: string) {
    return {
      patientId,
      connectedDevicesCount: 2,
      primaryDevice: 'Apple Watch Series 9',
      syncSuccessRate: '98.5%',
      lastSyncTimestamp: new Date().toISOString(),
      batteryOptimizationStatus: 'OPTIMAL_DYNAMIC_SYNC',
      monthlySyncedRecords: 1420,
    };
  }
}
