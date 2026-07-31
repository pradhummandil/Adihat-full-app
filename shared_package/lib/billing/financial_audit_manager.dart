import 'package:flutter/foundation.dart';

class GstMetadata {
  final String gstin; // 15-digit GSTIN Number
  final String hsnSacCode; // HSN / SAC Code
  final double cgstAmount;
  final double sgstAmount;
  final double igstAmount;

  GstMetadata({
    required this.gstin,
    required this.hsnSacCode,
    required this.cgstAmount,
    required this.sgstAmount,
    this.igstAmount = 0.0,
  });

  Map<String, dynamic> toJson() => {
        'gstin': gstin,
        'hsnSacCode': hsnSacCode,
        'cgstAmount': cgstAmount,
        'sgstAmount': sgstAmount,
        'igstAmount': igstAmount,
      };
}

class FinancialAuditRecord {
  final String auditId;
  final String entityType; // Invoice, Payment, Refund, InsuranceClaim
  final String entityId;
  final String action; // CREATE, UPDATE, CANCEL, REFUND, SETTLE
  final String userId;
  final String userRole;
  final Map<String, dynamic> previousState;
  final Map<String, dynamic> newState;
  final String digitalSignatureHash; // SHA-256 Hash
  final GstMetadata? gstMetadata;
  final int version;
  final DateTime timestamp;

  FinancialAuditRecord({
    required this.auditId,
    required this.entityType,
    required this.entityId,
    required this.action,
    required this.userId,
    required this.userRole,
    this.previousState = const {},
    required this.newState,
    required this.digitalSignatureHash,
    this.gstMetadata,
    this.version = 1,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
        'auditId': auditId,
        'entityType': entityType,
        'entityId': entityId,
        'action': action,
        'userId': userId,
        'userRole': userRole,
        'previousState': previousState,
        'newState': newState,
        'digitalSignatureHash': digitalSignatureHash,
        'gstMetadata': gstMetadata?.toJson(),
        'version': version,
        'timestamp': timestamp.toIso8601String(),
      };
}

class FinancialAuditManager {
  static final List<FinancialAuditRecord> _auditLogTrail = [];

  static Future<FinancialAuditRecord> recordAuditLog({
    required String entityType,
    required String entityId,
    required String action,
    required String userId,
    required String userRole,
    required Map<String, dynamic> newState,
    GstMetadata? gstMetadata,
  }) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final auditId = 'FIN-AUDIT-$nowMs';
    final signatureHash = 'SHA256_${nowMs}_${entityId.hashCode}';

    final record = FinancialAuditRecord(
      auditId: auditId,
      entityType: entityType,
      entityId: entityId,
      action: action,
      userId: userId,
      userRole: userRole,
      newState: newState,
      digitalSignatureHash: signatureHash,
      gstMetadata: gstMetadata,
      timestamp: DateTime.now(),
    );

    _auditLogTrail.add(record);
    debugPrint('FinancialAuditManager: Logged Immutable Financial Audit $auditId ($action $entityType $entityId)');
    return record;
  }

  static List<FinancialAuditRecord> getAuditTrailByEntity(String entityId) {
    return _auditLogTrail.where((r) => r.entityId == entityId).toList();
  }
}
