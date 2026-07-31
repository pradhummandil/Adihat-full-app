import { Injectable } from '@nestjs/common';
import { db } from '../config/firebase.config';

@Injectable()
export class AmbulanceRepository {
  private get requestsCollection() {
    return db().collection('emergency_requests');
  }

  private get fleetCollection() {
    return db().collection('ambulance_fleet');
  }

  private get reportsCollection() {
    return db().collection('paramedic_reports');
  }

  async triggerSos(data: any) {
    const requestId = data.requestId || `SOS-${Date.now()}`;
    const payload = {
      requestId,
      patientId: data.patientId || 'PADHE35100',
      patientName: data.patientName || 'Patient',
      emergencyType: data.emergencyType || 'Cardiac',
      severityLevel: data.severityLevel || 'Critical Level 1',
      locationAddress: data.locationAddress || 'Sector 4 Highway Crossing',
      status: 'SOS Triggered',
      assignedFleetId: data.assignedFleetId || 'AMB-108',
      destinationHospital: data.destinationHospital || 'ADIHAT Central Hospital',
      estimatedEta: '6 mins',
      createdAt: new Date().toISOString(),
    };

    await this.requestsCollection.doc(requestId).set(payload);
    return payload;
  }

  async dispatchAmbulance(requestId: string, fleetId: string) {
    await this.requestsCollection.doc(requestId).update({
      assignedFleetId: fleetId,
      status: 'En Route',
      dispatchedAt: new Date().toISOString(),
    });
    return { requestId, fleetId, status: 'En Route' };
  }

  async getFleet() {
    const snapshot = await this.fleetCollection.limit(10).get();
    if (snapshot.empty) {
      return [
        { fleetId: 'AMB-108', vehicleNumber: 'MH-12-EQ-108', vehicleType: 'Cardiac ALS', status: 'Assigned' },
        { fleetId: 'AMB-102', vehicleNumber: 'MH-12-EQ-102', vehicleType: 'Trauma ALS', status: 'Available' },
      ];
    }
    return snapshot.docs.map((doc) => ({ fleetId: doc.id, ...doc.data() }));
  }

  async updateEta(requestId: string, estimatedEta: string) {
    await this.requestsCollection.doc(requestId).update({
      estimatedEta,
      updatedAt: new Date().toISOString(),
    });
    return { requestId, estimatedEta };
  }

  async saveParamedicReport(reportData: any) {
    const reportId = reportData.reportId || `PMD-${Date.now()}`;
    const payload = {
      reportId,
      requestId: reportData.requestId || 'SOS-9901',
      patientId: reportData.patientId || 'PADHE35100',
      vitals: {
        bp: reportData.bp || '145/95',
        pulse: reportData.pulse || '108',
        spo2: reportData.spo2 || '94%',
      },
      paramedicNotes: reportData.paramedicNotes || 'Patient conscious. Oxygen therapy initiated.',
      handoverStatus: 'Completed',
      createdAt: new Date().toISOString(),
    };

    await this.reportsCollection.doc(reportId).set(payload);
    return payload;
  }
}
