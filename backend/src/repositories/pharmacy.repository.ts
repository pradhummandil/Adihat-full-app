import { Injectable } from '@nestjs/common';
import { db } from '../config/firebase.config';

@Injectable()
export class PharmacyRepository {
  private get ordersCollection() {
    return db().collection('pharmacy_orders');
  }

  private get inventoryCollection() {
    return db().collection('pharmacy_inventory');
  }

  async getPrescriptions(patientId: string) {
    const snapshot = await this.ordersCollection
      .where('patientId', isEqualTo: patientId)
      .get();
    if (snapshot.empty) {
      return [
        {
          orderId: 'PH-ORD-801',
          prescriptionId: 'RX-9901',
          patientId,
          patientName: 'Prashant Pradhan',
          prescribingDoctor: 'Dr. John',
          medicines: [
            { name: 'Amlodipine 5mg', dosage: '1 daily', qty: 30 },
            { name: 'Metformin 500mg', dosage: '2 daily', qty: 60 },
          ],
          status: 'Received',
          fulfillmentType: 'Home Delivery',
          totalAmount: 280.0,
        },
      ];
    }
    return snapshot.docs.map((doc) => ({ orderId: doc.id, ...doc.data() }));
  }

  async getInventory() {
    const snapshot = await this.inventoryCollection.limit(20).get();
    if (snapshot.empty) {
      return [
        { itemCode: 'SKU-AM5', medicineName: 'Amlodipine 5mg', stockQuantity: 450, unitPrice: 4.5 },
        { itemCode: 'SKU-MET500', medicineName: 'Metformin 500mg', stockQuantity: 18, unitPrice: 3.0 },
      ];
    }
    return snapshot.docs.map((doc) => ({ itemCode: doc.id, ...doc.data() }));
  }

  async updateStock(itemCode: string, quantityDeducted: number) {
    const docRef = this.inventoryCollection.doc(itemCode);
    const doc = await docRef.get();
    const current = doc.exists ? doc.data()?.stockQuantity || 100 : 100;
    const updated = Math.max(0, current - quantityDeducted);
    await docRef.set({ stockQuantity: updated, lastUpdated: new Date().toISOString() }, { merge: true });
    return { itemCode, stockQuantity: updated };
  }

  async fulfillOrder(orderId: string, status: string) {
    await this.ordersCollection.doc(orderId).set(
      {
        status,
        fulfilledAt: new Date().toISOString(),
      },
      { merge: true },
    );
    return { orderId, status };
  }

  async trackDelivery(orderId: string) {
    const doc = await this.ordersCollection.doc(orderId).get();
    return {
      orderId,
      status: doc.exists ? doc.data()?.status || 'Out for Delivery' : 'Out for Delivery',
      courierName: 'ADIHAT Express Meds',
      estimatedArrival: '35 mins',
      trackingCode: `TRK-${orderId}`,
    };
  }
}
