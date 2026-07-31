import { Injectable } from '@nestjs/common';
import { db } from '../config/firebase.config';

@Injectable()
export class AdminRepository {
  private get auditCollection() {
    return db().collection('audit_logs');
  }

  async getAuditLogs() {
    const snapshot = await this.auditCollection.limit(20).get();
    if (snapshot.empty) {
      return [
        {
          logId: 'LOG-1001',
          userId: 'SUPER-ADMIN-01',
          role: 'Super Admin',
          action: 'DISPATCH_OVERRIDE',
          module: 'EMS Dispatch',
          details: 'Emergency SOS request SOS-9901 rerouted to Trauma Unit.',
          timestamp: new Date().toISOString(),
        },
      ];
    }
    return snapshot.docs.map((doc) => ({ logId: doc.id, ...doc.data() }));
  }

  async createAuditLog(logData: any) {
    const logId = logData.logId || `LOG-${Date.now()}`;
    const payload = {
      logId,
      userId: logData.userId || 'SUPER-ADMIN-01',
      role: logData.role || 'Super Admin',
      action: logData.action || 'ADMIN_ACTION',
      module: logData.module || 'Governance',
      details: logData.details || 'Enterprise parameter updated.',
      timestamp: new Date().toISOString(),
    };

    await this.auditCollection.doc(logId).set(payload);
    return payload;
  }

  async getDashboardMetrics() {
    return {
      totalPatients: 14250,
      totalDoctors: 348,
      totalHospitals: 42,
      totalLabs: 68,
      totalPharmacies: 112,
      activeAmbulances: 85,
      totalAppointments: 1840,
      totalEmergencies: 124,
      totalRevenue: 1485000.0,
      aiRequestsToday: 4210,
      systemStatus: 'HEALTHY',
    };
  }

  async toggleUserStatus(userId: string, isSuspended: boolean) {
    await db().collection('patients').doc(userId).set(
      {
        isSuspended,
        updatedAt: new Date().toISOString(),
      },
      { merge: true },
    );

    await this.createAuditLog({
      action: isSuspended ? 'SUSPEND_USER' : 'ACTIVATE_USER',
      module: 'User Management',
      details: `User ${userId} governance status updated to suspended=${isSuspended}`,
    });

    return { userId, isSuspended };
  }

  async getAnalyticsSummary() {
    return {
      monthlyRevenueTrend: [
        { month: 'Jan', revenue: 1100000 },
        { month: 'Feb', revenue: 1250000 },
        { month: 'Mar', revenue: 1485000 },
      ],
      aiTokenUsageToday: 4210,
      activeUsers24h: 3840,
      uptimePercentage: '99.98%',
    };
  }
}
