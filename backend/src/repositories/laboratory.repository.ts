import { Injectable } from '@nestjs/common';
import { db } from '../config/firebase.config';

@Injectable()
export class LaboratoryRepository {
  private get ordersCollection() {
    return db().collection('lab_orders');
  }

  private get reportsCollection() {
    return db().collection('laboratory_reports');
  }

  async createOrder(data: any) {
    const orderId = data.orderId || `LAB-ORD-${Date.now()}`;
    const payload = {
      orderId,
      patientId: data.patientId || 'PADHE35100',
      patientName: data.patientName || 'Patient',
      requestingDoctor: data.requestingDoctor || 'Dr. John',
      department: data.department || 'Biochemistry',
      priority: data.priority || 'Normal',
      requestedTests: data.requestedTests || ['HbA1c', 'Lipid Profile'],
      status: data.status || 'Requested',
      createdAt: new Date().toISOString(),
    };

    await this.ordersCollection.doc(orderId).set(payload);
    return payload;
  }

  async updateStatus(orderId: string, status: string) {
    await this.ordersCollection.doc(orderId).update({
      status,
      updatedAt: new Date().toISOString(),
    });
    return { orderId, status };
  }

  async uploadReport(reportData: any) {
    const reportId = reportData.reportId || `RPT-${Date.now()}`;
    const payload = {
      reportId,
      orderId: reportData.orderId || '',
      patientId: reportData.patientId || 'PADHE35100',
      patientName: reportData.patientName || 'Patient',
      doctorName: reportData.doctorName || 'Dr. John',
      department: reportData.department || 'Biochemistry',
      results: reportData.results || [
        { testParameter: 'HbA1c', observedValue: '7.4', unit: '%', referenceRange: '4.0 - 5.6', isAbnormal: true, isCritical: false },
      ],
      pathologistSignature: reportData.pathologistSignature || 'Dr. S. K. Roy (MD Path)',
      hasCriticalValues: reportData.hasCriticalValues || false,
      aiSummary: reportData.aiSummary || 'HbA1c level of 7.4% indicates elevated average blood sugar.',
      validatedAt: new Date().toISOString(),
    };

    await this.reportsCollection.doc(reportId).set(payload);
    if (reportData.orderId) {
      await this.updateStatus(reportData.orderId, 'Report Ready');
    }
    return payload;
  }

  async verifyReport(reportId: string, pathologistSignature: string) {
    await this.reportsCollection.doc(reportId).update({
      pathologistSignature,
      isValidated: true,
      validatedAt: new Date().toISOString(),
    });
    return { reportId, isValidated: true, pathologistSignature };
  }
}
