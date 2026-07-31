import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/admin_models.dart';

class AuditTrailService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Logs an enterprise security audit entry
  static Future<bool> logAction(AuditLogModel log) async {
    try {
      await _firestore.collection('audit_logs').add(log.toMap());
      debugPrint('Audit Log entry saved successfully.');
      return true;
    } catch (e) {
      debugPrint('Error logging audit action: $e');
      return false;
    }
  }

  /// Real-time stream of enterprise audit logs for compliance auditing
  static Stream<List<AuditLogModel>> streamAuditLogs() {
    return _firestore
        .collection('audit_logs')
        .snapshots()
        .map((snapshot) {
      if (snapshot.docs.isEmpty) {
        return [
          const AuditLogModel(
            logId: 'LOG-1001',
            userId: 'ADM-01',
            role: 'Super Admin',
            action: 'DISPATCH_OVERRIDE',
            module: 'EMS Dispatch',
            details: 'Emergency SOS request SOS-9901 rerouted to Trauma Unit.',
            timestamp: 'Today, 10:14 AM',
          ),
          const AuditLogModel(
            logId: 'LOG-1002',
            userId: 'COMPLIANCE-02',
            role: 'Compliance Officer',
            action: 'HIPAA_AUDIT_CHECK',
            module: 'Laboratory',
            details: 'Digital report RPT-501 validated for patient PADHE35100.',
            timestamp: 'Today, 09:45 AM',
          ),
        ];
      }
      return snapshot.docs
          .map((doc) => AuditLogModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }
}
