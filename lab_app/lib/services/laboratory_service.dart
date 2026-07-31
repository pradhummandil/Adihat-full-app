import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/lab_models.dart';

class LaboratoryService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Creates a new diagnostic lab order in Firestore collection `lab_orders`
  static Future<bool> createLabOrder(LabOrderModel order) async {
    try {
      await _firestore
          .collection('lab_orders')
          .doc(order.orderId)
          .set(order.toMap());

      await _firestore.collection('laboratory_notifications').add({
        'title': 'New Diagnostic Lab Order',
        'message':
            '${order.department} tests requested for ${order.patientName} (${order.patientId}) by ${order.requestingDoctor}.',
        'type': 'NewOrder',
        'createdAt': FieldValue.serverTimestamp(),
      });

      debugPrint('Lab Order ${order.orderId} created successfully.');
      return true;
    } catch (e) {
      debugPrint('Error creating lab order: $e');
      return false;
    }
  }

  /// Real-time stream of all laboratory test orders
  static Stream<List<LabOrderModel>> streamLabOrders() {
    return _firestore
        .collection('lab_orders')
        .snapshots()
        .map((snapshot) {
      if (snapshot.docs.isEmpty) {
        return [
          const LabOrderModel(
            orderId: 'LAB-ORD-501',
            patientId: 'PADHE35100',
            patientName: 'Prashant Pradhan',
            requestingDoctor: 'Dr. John (Cardiologist)',
            department: 'Biochemistry',
            priority: 'Emergency',
            requestedTests: ['HbA1c', 'Lipid Profile', 'Serum Creatinine'],
            status: 'Processing',
          ),
          const LabOrderModel(
            orderId: 'LAB-ORD-502',
            patientId: 'PADH9823A',
            patientName: 'Ramesh Kumar',
            requestingDoctor: 'Dr. Anshika Gupta',
            department: 'Hematology',
            priority: 'Normal',
            requestedTests: ['Complete Blood Count (CBC)'],
            status: 'Requested',
          ),
        ];
      }
      return snapshot.docs
          .map((doc) => LabOrderModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  /// Updates lab order status
  static Future<bool> updateOrderStatus(String orderId, String status) async {
    try {
      await _firestore
          .collection('lab_orders')
          .doc(orderId)
          .update({'status': status, 'lastUpdated': FieldValue.serverTimestamp()});
      return true;
    } catch (e) {
      debugPrint('Error updating order status: $e');
      return false;
    }
  }
}
