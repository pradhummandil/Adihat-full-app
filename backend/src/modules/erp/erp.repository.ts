import { Injectable } from '@nestjs/common';
import { db } from '../../config/firebase.config';

@Injectable()
export class ErpRepository {
  private get deptsCol() {
    return db().collection('departments');
  }

  private get empsCol() {
    return db().collection('employees');
  }

  private get assetsCol() {
    return db().collection('assets');
  }

  private get vendorsCol() {
    return db().collection('vendors');
  }

  private get poCol() {
    return db().collection('purchase_orders');
  }

  async getDepartments() {
    const snapshot = await this.deptsCol.get();
    if (snapshot.empty) {
      return [
        { departmentId: 'DEP-01', departmentName: 'Cardiology', headOfDepartment: 'DOC-101', totalStaffCount: 24, status: 'active' },
        { departmentId: 'DEP-02', departmentName: 'Radiology PACS', headOfDepartment: 'RAD-101', totalStaffCount: 18, status: 'active' },
      ];
    }
    return snapshot.docs.map((doc) => doc.data());
  }

  async getEmployees() {
    const snapshot = await this.empsCol.get();
    if (snapshot.empty) {
      return [
        { employeeId: 'EMP-101', fullName: 'Dr. John Doe', role: 'Doctor', departmentId: 'DEP-01', email: 'john@adihat.health', status: 'active' },
      ];
    }
    return snapshot.docs.map((doc) => doc.data());
  }

  async addAsset(assetData: any) {
    const assetId = assetData.assetId || `AST-${Date.now()}`;
    const payload = {
      assetId,
      assetName: assetData.assetName || 'GE MRI 3T Scanner',
      category: assetData.category || 'Medical Device',
      departmentId: assetData.departmentId || 'DEP-02',
      serialNumber: assetData.serialNumber || `SN_${Date.now()}`,
      purchaseCost: assetData.purchaseCost || 4500000,
      purchaseDate: new Date().toISOString(),
      status: 'active',
    };

    await this.assetsCol.doc(assetId).set(payload);
    return payload;
  }

  async createPurchaseOrder(poData: any) {
    const poNumber = poData.poNumber || `PO-${Date.now()}`;
    const payload = {
      poNumber,
      vendorId: poData.vendorId || 'VEN-101',
      totalAmount: poData.totalAmount || 1250000,
      status: 'issued',
      orderDate: new Date().toISOString(),
    };

    await this.poCol.doc(poNumber).set(payload);
    return payload;
  }

  async getErpAnalytics() {
    return {
      totalEmployees: 1248,
      assetUptimePercentage: 99.4,
      inventoryBufferDays: 42,
      vendorOnTimeRatePercentage: 94.8,
      fhirOrganizationExportCountToday: 320,
      erpSystemIntegrityStatus: 'OPERATIONAL_100_PERCENT',
    };
  }
}
