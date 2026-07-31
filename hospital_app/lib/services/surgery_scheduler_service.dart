import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/hospital_models.dart';

class SurgerySchedulerService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Schedules a surgery in Firestore collection `surgeries`
  static Future<bool> scheduleSurgery(SurgeryModel surgery) async {
    try {
      await _firestore
          .collection('surgeries')
          .doc(surgery.surgeryId)
          .set(surgery.toMap());

      await _firestore.collection('hospital_notifications').add({
        'title': 'New OT Surgery Scheduled',
        'message':
            '${surgery.procedureName} scheduled in ${surgery.otRoom} for ${surgery.patientName} under ${surgery.leadSurgeon}.',
        'type': 'Surgery',
        'createdAt': FieldValue.serverTimestamp(),
      });

      debugPrint('Surgery ${surgery.surgeryId} scheduled successfully.');
      return true;
    } catch (e) {
      debugPrint('Error scheduling surgery: $e');
      return false;
    }
  }

  /// Real-time stream of scheduled OT surgeries
  static Stream<List<SurgeryModel>> streamSurgeries() {
    return _firestore.collection('surgeries').snapshots().map((snapshot) {
      if (snapshot.docs.isEmpty) {
        return [
          const SurgeryModel(
            surgeryId: 'OT-SURG-101',
            otRoom: 'OT Suite 1',
            patientName: 'Prashant Pradhan',
            patientId: 'PADHE35100',
            leadSurgeon: 'Dr. John (Cardiologist)',
            procedureName: 'Coronary Stenting & Angioplasty',
            scheduledTime: 'Today, 02:30 PM',
            status: 'Scheduled',
          ),
          const SurgeryModel(
            surgeryId: 'OT-SURG-102',
            otRoom: 'OT Suite 2',
            patientName: 'Ramesh Kumar',
            patientId: 'PADH9823A',
            leadSurgeon: 'Dr. Anshika Gupta',
            procedureName: 'Emergency Abdominal Repair',
            scheduledTime: 'Today, 04:00 PM',
            status: 'Scheduled',
          ),
        ];
      }
      return snapshot.docs
          .map((doc) => SurgeryModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }
}
