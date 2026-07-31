import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/lab_models.dart';

class ReportGenerationService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Saves generated digital lab report in Firestore collection `laboratory_reports`
  static Future<bool> saveLabReport(LabReportModel report) async {
    try {
      await _firestore
          .collection('laboratory_reports')
          .doc(report.reportId)
          .set(report.toMap());

      // Update lab order status to 'Report Ready'
      await _firestore
          .collection('lab_orders')
          .doc(report.orderId)
          .update({'status': 'Report Ready'});

      // Log notification
      await _firestore.collection('laboratory_notifications').add({
        'title': report.hasCriticalValues
            ? '🚨 CRITICAL LAB REPORT READY'
            : 'Lab Report Validated',
        'message':
            '${report.department} report validated for ${report.patientName} (${report.patientId}).',
        'patientId': report.patientId,
        'hasCritical': report.hasCriticalValues,
        'createdAt': FieldValue.serverTimestamp(),
      });

      debugPrint('Lab Report ${report.reportId} saved successfully.');
      return true;
    } catch (e) {
      debugPrint('Error saving lab report: $e');
      return false;
    }
  }

  /// Real-time stream of reports for a specific patient
  static Stream<List<LabReportModel>> streamPatientReports(String patientId) {
    return _firestore
        .collection('laboratory_reports')
        .where('patientId', isEqualTo: patientId)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => LabReportModel.fromMap(doc.data(), doc.id))
            .toList());
  }
}
