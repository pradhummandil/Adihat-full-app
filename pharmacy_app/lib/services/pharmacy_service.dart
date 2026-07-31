import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/pharmacy_models.dart';

class PharmacyService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Creates a new pharmacy order in Firestore collection `pharmacy_orders`
  static Future<bool> createPharmacyOrder(PharmacyOrderModel order) async {
    try {
      await _firestore
          .collection('pharmacy_orders')
          .doc(order.orderId)
          .set(order.toMap());

      await _firestore.collection('pharmacy_notifications').add({
        'title': 'New Prescription Order',
        'message':
            'Prescription received for ${order.patientName} (${order.patientId}) from ${order.prescribingDoctor}.',
        'type': 'NewOrder',
        'createdAt': FieldValue.serverTimestamp(),
      });

      debugPrint('Pharmacy Order ${order.orderId} created successfully.');
      return true;
    } catch (e) {
      debugPrint('Error creating pharmacy order: $e');
      return false;
    }
  }

  /// Real-time stream of all pharmacy fulfillment orders
  static Stream<List<PharmacyOrderModel>> streamPharmacyOrders() {
    return _firestore
        .collection('pharmacy_orders')
        .snapshots()
        .map((snapshot) {
      if (snapshot.docs.isEmpty) {
        return [
          const PharmacyOrderModel(
            orderId: 'PH-ORD-801',
            prescriptionId: 'RX-9901',
            patientId: 'PADHE35100',
            patientName: 'Prashant Pradhan',
            prescribingDoctor: 'Dr. John (Cardiologist)',
            medicines: [
              {'name': 'Amlodipine 5mg', 'dosage': '1 daily', 'qty': 30},
              {'name': 'Metformin 500mg', 'dosage': '2 daily', 'qty': 60},
            ],
            status: 'Received',
            fulfillmentType: 'Home Delivery',
            totalAmount: 280.0,
          ),
          const PharmacyOrderModel(
            orderId: 'PH-ORD-802',
            prescriptionId: 'RX-9902',
            patientId: 'PADH9823A',
            patientName: 'Ramesh Kumar',
            prescribingDoctor: 'Dr. Anshika Gupta',
            medicines: [
              {'name': 'Atorvastatin 10mg', 'dosage': '1 daily at night', 'qty': 30},
            ],
            status: 'Dispensed',
            fulfillmentType: 'Counter Pickup',
            totalAmount: 150.0,
          ),
        ];
      }
      return snapshot.docs
          .map((doc) => PharmacyOrderModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  /// Updates pharmacy order status
  static Future<bool> updateOrderStatus(String orderId, String status) async {
    try {
      await _firestore.collection('pharmacy_orders').doc(orderId).update({
        'status': status,
        'lastUpdated': FieldValue.serverTimestamp(),
      });

      await _firestore.collection('pharmacy_notifications').add({
        'title': 'Order Status Updated',
        'message': 'Pharmacy Order $orderId status changed to $status.',
        'createdAt': FieldValue.serverTimestamp(),
      });

      return true;
    } catch (e) {
      debugPrint('Error updating pharmacy order status: $e');
      return false;
    }
  }
}
