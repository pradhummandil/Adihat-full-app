import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/hospital_models.dart';

class AdmissionService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Creates a new patient admission in Firestore collection `admissions`
  static Future<bool> createAdmission(AdmissionModel admission) async {
    try {
      await _firestore
          .collection('admissions')
          .doc(admission.admissionId)
          .set(admission.toMap());

      // Update corresponding bed status to 'Occupied'
      await _firestore.collection('beds').doc('B-${admission.bedNumber}').set({
        'status': 'Occupied',
        'patientId': admission.patientId,
        'patientName': admission.patientName,
        'lastUpdated': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      // Log notification
      await _firestore.collection('hospital_notifications').add({
        'title': 'New Patient Admitted',
        'message':
            '${admission.patientName} admitted to ${admission.department} (${admission.bedNumber}) under ${admission.attendingDoctor}.',
        'type': 'Admission',
        'createdAt': FieldValue.serverTimestamp(),
      });

      debugPrint('Admission ${admission.admissionId} created successfully.');
      return true;
    } catch (e) {
      debugPrint('Error creating admission: $e');
      return false;
    }
  }

  /// Real-time stream of all admissions
  static Stream<List<AdmissionModel>> streamAdmissions() {
    return _firestore
        .collection('admissions')
        .snapshots()
        .map((snapshot) {
      if (snapshot.docs.isEmpty) {
        return [
          const AdmissionModel(
            admissionId: 'ADM-901',
            patientId: 'PADHE35100',
            patientName: 'Prashant Pradhan',
            admissionType: 'IPD',
            department: 'Cardiology',
            bedNumber: 'ICU-01',
            attendingDoctor: 'Dr. John',
            admissionDate: 'Today, 08:30 AM',
            status: 'Admitted',
          ),
          const AdmissionModel(
            admissionId: 'ADM-902',
            patientId: 'PADH9823A',
            patientName: 'Ramesh Kumar',
            admissionType: 'Emergency',
            department: 'Emergency',
            bedNumber: 'GEN-101',
            attendingDoctor: 'Dr. Anshika Gupta',
            admissionDate: 'Today, 09:15 AM',
            status: 'Admitted',
          ),
        ];
      }
      return snapshot.docs
          .map((doc) => AdmissionModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  /// Transfers patient to a new ward/ICU/department
  static Future<bool> transferPatient({
    required String admissionId,
    required String fromWard,
    required String toWard,
    required String newBedNumber,
  }) async {
    try {
      await _firestore.collection('patient_transfers').add({
        'admissionId': admissionId,
        'fromWard': fromWard,
        'toWard': toWard,
        'newBedNumber': newBedNumber,
        'timestamp': FieldValue.serverTimestamp(),
      });

      await _firestore.collection('admissions').doc(admissionId).update({
        'department': toWard,
        'bedNumber': newBedNumber,
        'status': 'Transferred',
      });

      debugPrint('Patient transfer logged for $admissionId: $fromWard -> $toWard');
      return true;
    } catch (e) {
      debugPrint('Error transferring patient: $e');
      return false;
    }
  }
}
