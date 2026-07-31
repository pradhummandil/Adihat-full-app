import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/hospital_models.dart';

class BedManagementService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Real-time stream of all hospital beds
  static Stream<List<BedModel>> streamBeds() {
    return _firestore.collection('beds').snapshots().map((snapshot) {
      if (snapshot.docs.isEmpty) {
        // Return default bed infrastructure if collection is initializing
        return [
          const BedModel(
              bedId: 'B-ICU-01',
              bedNumber: 'ICU-01',
              wardName: 'ICU',
              status: 'Occupied',
              patientId: 'PADHE35100',
              patientName: 'Prashant Pradhan'),
          const BedModel(
              bedId: 'B-ICU-02',
              bedNumber: 'ICU-02',
              wardName: 'ICU',
              status: 'Available'),
          const BedModel(
              bedId: 'B-GEN-101',
              bedNumber: 'GEN-101',
              wardName: 'General Ward',
              status: 'Occupied',
              patientId: 'PADH9823A',
              patientName: 'Ramesh Kumar'),
          const BedModel(
              bedId: 'B-GEN-102',
              bedNumber: 'GEN-102',
              wardName: 'General Ward',
              status: 'Cleaning'),
          const BedModel(
              bedId: 'B-PVT-201',
              bedNumber: 'PVT-201',
              wardName: 'Private Room',
              status: 'Available'),
        ];
      }
      return snapshot.docs
          .map((doc) => BedModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  /// Updates status of a bed in Firestore
  static Future<bool> updateBedStatus(
      String bedId, String status, {String? patientId, String? patientName}) async {
    try {
      await _firestore.collection('beds').doc(bedId).set({
        'status': status,
        'patientId': patientId,
        'patientName': patientName,
        'lastUpdated': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      debugPrint('Bed $bedId updated to $status');
      return true;
    } catch (e) {
      debugPrint('Error updating bed status: $e');
      return false;
    }
  }
}
