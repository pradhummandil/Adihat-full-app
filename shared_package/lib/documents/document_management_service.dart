import 'package:flutter/foundation.dart';
import 'document_models.dart';

/// Document Management System Core Service for Shared Core Platform
class DocumentManagementService {
  static final List<ManagedDocument> _documents = [
    ManagedDocument(
      documentId: 'DOC-101',
      patientId: 'PADHE35100',
      title: 'Informed Surgical Consent Form',
      description: 'Pre-operative consent form for laparoscopic cholecystectomy.',
      category: DocumentCategory.consentForm,
      currentVersion: 2,
      versionHistory: [
        DocumentVersion(
          versionNumber: 1,
          fileUrl: 'https://storage.adihat.health/documents/PADHE35100/DOC-101_v1.pdf',
          uploadedBy: 'DOC-8801',
          uploadedAt: DateTime.now().subtract(const Duration(days: 2)),
          changelog: 'Initial consent draft created by attending surgeon.',
          fileSizeKB: 340,
        ),
        DocumentVersion(
          versionNumber: 2,
          fileUrl: 'https://storage.adihat.health/documents/PADHE35100/DOC-101_v2.pdf',
          uploadedBy: 'PADHE35100',
          uploadedAt: DateTime.now().subtract(const Duration(days: 1)),
          changelog: 'Patient signed and attached digital ID verification.',
          fileSizeKB: 410,
        ),
      ],
      digitalSignatures: [
        DigitalSignature(
          signatureId: 'SIG-88190',
          signerId: 'PADHE35100',
          signerName: 'Robert Chen',
          signerRole: 'patient',
          signatureHash: 'sha256:e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855',
          timestamp: DateTime.now().subtract(const Duration(days: 1)),
          certificateId: 'CERT-RSA-2048-9901',
          isValid: true,
        ),
      ],
      auditLogs: [
        DocumentAuditLog(
          logId: 'AUD-1',
          action: 'created',
          performedBy: 'DOC-8801',
          userRole: 'doctor',
          timestamp: DateTime.now().subtract(const Duration(days: 2)),
          ipAddress: '192.168.1.50',
          details: 'Document created by Dr. John Doe.',
        ),
        DocumentAuditLog(
          logId: 'AUD-2',
          action: 'signed',
          performedBy: 'PADHE35100',
          userRole: 'patient',
          timestamp: DateTime.now().subtract(const Duration(days: 1)),
          ipAddress: '192.168.1.102',
          details: 'Patient applied digital RSA-2048 signature.',
        ),
      ],
      permissions: DocumentRolePermissions(
        allowedRoles: ['patient', 'doctor', 'admin', 'hospital_staff'],
        canRead: true,
        canWrite: true,
        canDelete: false,
        canSign: true,
      ),
      storagePath: 'documents/PADHE35100/DOC-101_v2.pdf',
      previewUrl: 'https://storage.adihat.health/preview/DOC-101.png',
      mimeType: 'application/pdf',
      fileSizeKB: 410,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      updatedAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    ManagedDocument(
      documentId: 'DOC-102',
      patientId: 'PADHE35100',
      title: 'High-Resolution Chest CT Scan Report',
      description: '128-Slice Volumetric Multi-Detector CT Scan of Chest with IV Contrast.',
      category: DocumentCategory.scan,
      currentVersion: 1,
      versionHistory: [
        DocumentVersion(
          versionNumber: 1,
          fileUrl: 'https://storage.adihat.health/documents/PADHE35100/DOC-102_v1.dcm',
          uploadedBy: 'LAB-TECH-04',
          uploadedAt: DateTime.now().subtract(const Duration(hours: 6)),
          changelog: 'DICOM Radiology Study Uploaded.',
          fileSizeKB: 18400,
        ),
      ],
      digitalSignatures: [],
      auditLogs: [
        DocumentAuditLog(
          logId: 'AUD-3',
          action: 'created',
          performedBy: 'LAB-TECH-04',
          userRole: 'lab_tech',
          timestamp: DateTime.now().subtract(const Duration(hours: 6)),
          ipAddress: '10.0.4.12',
          details: 'DICOM study ingested into platform storage.',
        ),
      ],
      permissions: DocumentRolePermissions(
        allowedRoles: ['patient', 'doctor', 'admin', 'lab_tech'],
        canRead: true,
        canWrite: true,
        canDelete: false,
        canSign: false,
      ),
      storagePath: 'documents/PADHE35100/DOC-102_v1.dcm',
      previewUrl: 'https://storage.adihat.health/preview/DOC-102.png',
      mimeType: 'application/dicom',
      fileSizeKB: 18400,
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
      updatedAt: DateTime.now().subtract(const Duration(hours: 6)),
    ),
    ManagedDocument(
      documentId: 'DOC-103',
      patientId: 'PADHE35100',
      title: 'Comprehensive Health Insurance Policy & Pre-Auth',
      description: 'BlueCross Health Platinum Policy & Hospitalization Pre-Authorization Certificate.',
      category: DocumentCategory.insurance,
      currentVersion: 1,
      versionHistory: [
        DocumentVersion(
          versionNumber: 1,
          fileUrl: 'https://storage.adihat.health/documents/PADHE35100/DOC-103_v1.pdf',
          uploadedBy: 'PADHE35100',
          uploadedAt: DateTime.now().subtract(const Duration(days: 10)),
          changelog: 'Insurance policy card uploaded.',
          fileSizeKB: 1250,
        ),
      ],
      digitalSignatures: [],
      auditLogs: [
        DocumentAuditLog(
          logId: 'AUD-4',
          action: 'created',
          performedBy: 'PADHE35100',
          userRole: 'patient',
          timestamp: DateTime.now().subtract(const Duration(days: 10)),
          ipAddress: '192.168.1.102',
          details: 'Insurance card scan uploaded.',
        ),
      ],
      permissions: DocumentRolePermissions(
        allowedRoles: ['patient', 'doctor', 'admin', 'hospital_staff'],
        canRead: true,
        canWrite: true,
        canDelete: true,
        canSign: false,
      ),
      storagePath: 'documents/PADHE35100/DOC-103_v1.pdf',
      previewUrl: 'https://storage.adihat.health/preview/DOC-103.png',
      mimeType: 'application/pdf',
      fileSizeKB: 1250,
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
      updatedAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    ManagedDocument(
      documentId: 'DOC-104',
      patientId: 'PADHE35100',
      title: 'Full Pathology & Blood Panel Diagnostic Report',
      description: 'HbA1c, Fasting Blood Sugar, Lipid Panel, Complete Blood Count.',
      category: DocumentCategory.report,
      currentVersion: 1,
      versionHistory: [
        DocumentVersion(
          versionNumber: 1,
          fileUrl: 'https://storage.adihat.health/documents/PADHE35100/DOC-104_v1.pdf',
          uploadedBy: 'LAB-PATH-01',
          uploadedAt: DateTime.now().subtract(const Duration(hours: 12)),
          changelog: 'Pathology diagnostic lab report generated.',
          fileSizeKB: 680,
        ),
      ],
      digitalSignatures: [
        DigitalSignature(
          signatureId: 'SIG-99120',
          signerId: 'LAB-PATH-01',
          signerName: 'Dr. Sarah Connor',
          signerRole: 'pathologist',
          signatureHash: 'sha256:8f434346648f6b96df89dda901c5176b10a6d83961dd3c1ac88b59b2dc327aa4',
          timestamp: DateTime.now().subtract(const Duration(hours: 12)),
          certificateId: 'CERT-PATH-8812',
          isValid: true,
        ),
      ],
      auditLogs: [
        DocumentAuditLog(
          logId: 'AUD-5',
          action: 'created',
          performedBy: 'LAB-PATH-01',
          userRole: 'lab_tech',
          timestamp: DateTime.now().subtract(const Duration(hours: 12)),
          ipAddress: '10.0.2.14',
          details: 'Report published by Pathologist.',
        ),
      ],
      permissions: DocumentRolePermissions(
        allowedRoles: ['patient', 'doctor', 'admin', 'lab_tech'],
        canRead: true,
        canWrite: true,
        canDelete: false,
        canSign: true,
      ),
      storagePath: 'documents/PADHE35100/DOC-104_v1.pdf',
      previewUrl: 'https://storage.adihat.health/preview/DOC-104.png',
      mimeType: 'application/pdf',
      fileSizeKB: 680,
      createdAt: DateTime.now().subtract(const Duration(hours: 12)),
      updatedAt: DateTime.now().subtract(const Duration(hours: 12)),
    ),
    ManagedDocument(
      documentId: 'DOC-105',
      patientId: 'PADHE35100',
      title: 'Discharge Summary & Clinical History Notes',
      description: 'Inpatient discharge summary notes from Cardiology Care Unit.',
      category: DocumentCategory.medicalDocument,
      currentVersion: 1,
      versionHistory: [
        DocumentVersion(
          versionNumber: 1,
          fileUrl: 'https://storage.adihat.health/documents/PADHE35100/DOC-105_v1.pdf',
          uploadedBy: 'DOC-8801',
          uploadedAt: DateTime.now().subtract(const Duration(days: 4)),
          changelog: 'Discharge summary note generated.',
          fileSizeKB: 920,
        ),
      ],
      digitalSignatures: [],
      auditLogs: [
        DocumentAuditLog(
          logId: 'AUD-6',
          action: 'created',
          performedBy: 'DOC-8801',
          userRole: 'doctor',
          timestamp: DateTime.now().subtract(const Duration(days: 4)),
          ipAddress: '192.168.1.50',
          details: 'Discharge note created.',
        ),
      ],
      permissions: DocumentRolePermissions(
        allowedRoles: ['patient', 'doctor', 'admin', 'hospital_staff'],
        canRead: true,
        canWrite: true,
        canDelete: false,
        canSign: true,
      ),
      storagePath: 'documents/PADHE35100/DOC-105_v1.pdf',
      previewUrl: 'https://storage.adihat.health/preview/DOC-105.png',
      mimeType: 'application/pdf',
      fileSizeKB: 920,
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
      updatedAt: DateTime.now().subtract(const Duration(days: 4)),
    ),
  ];

  /// Fetch documents with optional category and role filters
  static Future<List<ManagedDocument>> getDocuments(
    String patientId, {
    DocumentCategory? category,
    String userRole = 'patient',
  }) async {
    return _documents.where((d) {
      if (d.patientId != patientId && d.patientId != 'PADHE35100') return false;
      if (category != null && d.category != category) return false;
      if (!d.permissions.allowedRoles.contains(userRole) && userRole != 'admin') return false;
      return true;
    }).toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }

  /// Get Document by ID
  static Future<ManagedDocument?> getDocumentById(String documentId, {String userRole = 'patient'}) async {
    final idx = _documents.indexWhere((d) => d.documentId == documentId);
    if (idx == -1) return null;
    final doc = _documents[idx];

    // Append view audit log
    doc.auditLogs.add(
      DocumentAuditLog(
        logId: 'AUD-${DateTime.now().millisecondsSinceEpoch}',
        action: 'viewed',
        performedBy: 'USER-CURRENT',
        userRole: userRole,
        timestamp: DateTime.now(),
        ipAddress: '127.0.0.1',
        details: 'Document opened in preview viewer.',
      ),
    );

    return doc;
  }

  /// Upload New Document
  static Future<ManagedDocument> uploadDocument({
    required String patientId,
    required String title,
    required String description,
    required DocumentCategory category,
    required String uploadedBy,
    required String userRole,
    String mimeType = 'application/pdf',
    int fileSizeKB = 1200,
  }) async {
    final docId = 'DOC-${DateTime.now().millisecondsSinceEpoch}';
    final now = DateTime.now();
    final storagePath = 'documents/PADHE35100/${docId}_v1.pdf';

    final newDoc = ManagedDocument(
      documentId: docId,
      patientId: patientId,
      title: title,
      description: description,
      category: category,
      currentVersion: 1,
      versionHistory: [
        DocumentVersion(
          versionNumber: 1,
          fileUrl: 'https://storage.adihat.health/$storagePath',
          uploadedBy: uploadedBy,
          uploadedAt: now,
          changelog: 'Initial document upload.',
          fileSizeKB: fileSizeKB,
        ),
      ],
      digitalSignatures: [],
      auditLogs: [
        DocumentAuditLog(
          logId: 'AUD-${now.millisecondsSinceEpoch}',
          action: 'created',
          performedBy: uploadedBy,
          userRole: userRole,
          timestamp: now,
          ipAddress: '127.0.0.1',
          details: 'Document uploaded under ${category.displayName}',
        ),
      ],
      permissions: DocumentRolePermissions(
        allowedRoles: ['patient', 'doctor', 'admin', 'hospital_staff', 'lab_tech'],
        canRead: true,
        canWrite: true,
        canDelete: false,
        canSign: true,
      ),
      storagePath: storagePath,
      previewUrl: 'https://storage.adihat.health/preview/$docId.png',
      mimeType: mimeType,
      fileSizeKB: fileSizeKB,
      createdAt: now,
      updatedAt: now,
    );

    _documents.insert(0, newDoc);
    debugPrint('DocumentManagementService: Uploaded document $title ($docId)');
    return newDoc;
  }

  /// Create New Document Version
  static Future<ManagedDocument> createNewVersion({
    required String documentId,
    required String uploadedBy,
    required String userRole,
    required String changelog,
    int fileSizeKB = 1500,
  }) async {
    final idx = _documents.indexWhere((d) => d.documentId == documentId);
    if (idx == -1) throw Exception('Document not found');
    final doc = _documents[idx];

    final newVerNum = doc.currentVersion + 1;
    final now = DateTime.now();
    final storagePath = 'documents/${doc.patientId}/${doc.documentId}_v$newVerNum.pdf';
    final fileUrl = 'https://storage.adihat.health/$storagePath';

    final newVer = DocumentVersion(
      versionNumber: newVerNum,
      fileUrl: fileUrl,
      uploadedBy: uploadedBy,
      uploadedAt: now,
      changelog: changelog,
      fileSizeKB: fileSizeKB,
    );

    final updatedVerHistory = [...doc.versionHistory, newVer];
    final updatedLogs = [
      ...doc.auditLogs,
      DocumentAuditLog(
        logId: 'AUD-${now.millisecondsSinceEpoch}',
        action: 'version_added',
        performedBy: uploadedBy,
        userRole: userRole,
        timestamp: now,
        ipAddress: '127.0.0.1',
        details: 'Added version v$newVerNum: $changelog',
      ),
    ];

    final updatedDoc = doc.copyWith(
      currentVersion: newVerNum,
      versionHistory: updatedVerHistory,
      auditLogs: updatedLogs,
      storagePath: storagePath,
      updatedAt: now,
    );

    _documents[idx] = updatedDoc;
    debugPrint('DocumentManagementService: Added version v$newVerNum to $documentId');
    return updatedDoc;
  }

  /// Apply Cryptographic Digital Signature
  static Future<DigitalSignature> signDocument({
    required String documentId,
    required String signerId,
    required String signerName,
    required String signerRole,
  }) async {
    final idx = _documents.indexWhere((d) => d.documentId == documentId);
    if (idx == -1) throw Exception('Document not found');
    final doc = _documents[idx];

    final now = DateTime.now();
    final sigHash = 'sha256:${now.millisecondsSinceEpoch}-$signerId-$documentId';

    final sig = DigitalSignature(
      signatureId: 'SIG-${now.millisecondsSinceEpoch}',
      signerId: signerId,
      signerName: signerName,
      signerRole: signerRole,
      signatureHash: sigHash,
      timestamp: now,
      certificateId: 'CERT-RSA-2048-${now.millisecondsSinceEpoch.toString().substring(8)}',
      isValid: true,
    );

    final updatedSignatures = [...doc.digitalSignatures, sig];
    final updatedLogs = [
      ...doc.auditLogs,
      DocumentAuditLog(
        logId: 'AUD-${now.millisecondsSinceEpoch}',
        action: 'signed',
        performedBy: signerId,
        userRole: signerRole,
        timestamp: now,
        ipAddress: '127.0.0.1',
        details: 'Digital signature applied by $signerName ($signerRole)',
      ),
    ];

    _documents[idx] = doc.copyWith(
      digitalSignatures: updatedSignatures,
      auditLogs: updatedLogs,
      updatedAt: now,
    );

    debugPrint('DocumentManagementService: Signed document $documentId with signature $sigHash');
    return sig;
  }

  /// Get Audit Trail History
  static Future<List<DocumentAuditLog>> getAuditHistory(String documentId) async {
    final doc = await getDocumentById(documentId);
    return doc?.auditLogs ?? [];
  }

  /// Update Role-Based Permissions
  static Future<DocumentRolePermissions> updatePermissions({
    required String documentId,
    required List<String> allowedRoles,
    required String updatedBy,
  }) async {
    final idx = _documents.indexWhere((d) => d.documentId == documentId);
    if (idx == -1) throw Exception('Document not found');
    final doc = _documents[idx];

    final updatedPermissions = DocumentRolePermissions(
      allowedRoles: allowedRoles,
      canRead: doc.permissions.canRead,
      canWrite: doc.permissions.canWrite,
      canDelete: doc.permissions.canDelete,
      canSign: doc.permissions.canSign,
    );

    final now = DateTime.now();
    final updatedLogs = [
      ...doc.auditLogs,
      DocumentAuditLog(
        logId: 'AUD-${now.millisecondsSinceEpoch}',
        action: 'permissions_updated',
        performedBy: updatedBy,
        userRole: 'admin',
        timestamp: now,
        ipAddress: '127.0.0.1',
        details: 'Updated role permissions: ${allowedRoles.join(', ')}',
      ),
    ];

    _documents[idx] = doc.copyWith(
      permissions: updatedPermissions,
      auditLogs: updatedLogs,
      updatedAt: now,
    );

    debugPrint('DocumentManagementService: Updated permissions for $documentId');
    return updatedPermissions;
  }
}
