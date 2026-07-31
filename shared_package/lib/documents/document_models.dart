/// Document Category enum for ecosystem Document Management System
enum DocumentCategory {
  medicalDocument,
  consentForm,
  insurance,
  report,
  scan,
}

extension DocumentCategoryExtension on DocumentCategory {
  String get displayName {
    switch (this) {
      case DocumentCategory.medicalDocument:
        return 'Medical Documents';
      case DocumentCategory.consentForm:
        return 'Consent Forms';
      case DocumentCategory.insurance:
        return 'Insurance & Claims';
      case DocumentCategory.report:
        return 'Diagnostic Reports';
      case DocumentCategory.scan:
        return 'Imaging & Scans';
    }
  }

  String get folderName {
    switch (this) {
      case DocumentCategory.medicalDocument:
        return 'medical_docs';
      case DocumentCategory.consentForm:
        return 'consent_forms';
      case DocumentCategory.insurance:
        return 'insurance';
      case DocumentCategory.report:
        return 'reports';
      case DocumentCategory.scan:
        return 'scans';
    }
  }
}

/// Document Version Model
class DocumentVersion {
  final int versionNumber;
  final String fileUrl;
  final String uploadedBy;
  final DateTime uploadedAt;
  final String changelog;
  final int fileSizeKB;

  DocumentVersion({
    required this.versionNumber,
    required this.fileUrl,
    required this.uploadedBy,
    required this.uploadedAt,
    required this.changelog,
    required this.fileSizeKB,
  });

  Map<String, dynamic> toJson() => {
        'versionNumber': versionNumber,
        'fileUrl': fileUrl,
        'uploadedBy': uploadedBy,
        'uploadedAt': uploadedAt.toIso8601String(),
        'changelog': changelog,
        'fileSizeKB': fileSizeKB,
      };

  factory DocumentVersion.fromJson(Map<String, dynamic> json) => DocumentVersion(
        versionNumber: json['versionNumber'] as int? ?? 1,
        fileUrl: json['fileUrl'] as String? ?? '',
        uploadedBy: json['uploadedBy'] as String? ?? '',
        uploadedAt: json['uploadedAt'] != null
            ? DateTime.tryParse(json['uploadedAt'].toString()) ?? DateTime.now()
            : DateTime.now(),
        changelog: json['changelog'] as String? ?? '',
        fileSizeKB: json['fileSizeKB'] as int? ?? 100,
      );
}

/// Digital Signature Model
class DigitalSignature {
  final String signatureId;
  final String signerId;
  final String signerName;
  final String signerRole;
  final String signatureHash;
  final DateTime timestamp;
  final String certificateId;
  final bool isValid;

  DigitalSignature({
    required this.signatureId,
    required this.signerId,
    required this.signerName,
    required this.signerRole,
    required this.signatureHash,
    required this.timestamp,
    required this.certificateId,
    this.isValid = true,
  });

  Map<String, dynamic> toJson() => {
        'signatureId': signatureId,
        'signerId': signerId,
        'signerName': signerName,
        'signerRole': signerRole,
        'signatureHash': signatureHash,
        'timestamp': timestamp.toIso8601String(),
        'certificateId': certificateId,
        'isValid': isValid,
      };

  factory DigitalSignature.fromJson(Map<String, dynamic> json) => DigitalSignature(
        signatureId: json['signatureId'] as String? ?? '',
        signerId: json['signerId'] as String? ?? '',
        signerName: json['signerName'] as String? ?? '',
        signerRole: json['signerRole'] as String? ?? '',
        signatureHash: json['signatureHash'] as String? ?? '',
        timestamp: json['timestamp'] != null
            ? DateTime.tryParse(json['timestamp'].toString()) ?? DateTime.now()
            : DateTime.now(),
        certificateId: json['certificateId'] as String? ?? 'CERT-RSA-2048',
        isValid: json['isValid'] as bool? ?? true,
      );
}

/// Document Audit Trail Entry Model
class DocumentAuditLog {
  final String logId;
  final String action; // created, viewed, version_added, signed, permissions_updated, downloaded
  final String performedBy;
  final String userRole;
  final DateTime timestamp;
  final String ipAddress;
  final String? details;

  DocumentAuditLog({
    required this.logId,
    required this.action,
    required this.performedBy,
    required this.userRole,
    required this.timestamp,
    required this.ipAddress,
    this.details,
  });

  Map<String, dynamic> toJson() => {
        'logId': logId,
        'action': action,
        'performedBy': performedBy,
        'userRole': userRole,
        'timestamp': timestamp.toIso8601String(),
        'ipAddress': ipAddress,
        if (details != null) 'details': details,
      };

  factory DocumentAuditLog.fromJson(Map<String, dynamic> json) => DocumentAuditLog(
        logId: json['logId'] as String? ?? '',
        action: json['action'] as String? ?? 'viewed',
        performedBy: json['performedBy'] as String? ?? '',
        userRole: json['userRole'] as String? ?? '',
        timestamp: json['timestamp'] != null
            ? DateTime.tryParse(json['timestamp'].toString()) ?? DateTime.now()
            : DateTime.now(),
        ipAddress: json['ipAddress'] as String? ?? '127.0.0.1',
        details: json['details'] as String?,
      );
}

/// Role-Based Permission Configuration Model
class DocumentRolePermissions {
  final List<String> allowedRoles;
  final bool canRead;
  final bool canWrite;
  final bool canDelete;
  final bool canSign;

  DocumentRolePermissions({
    required this.allowedRoles,
    this.canRead = true,
    this.canWrite = true,
    this.canDelete = false,
    this.canSign = true,
  });

  Map<String, dynamic> toJson() => {
        'allowedRoles': allowedRoles,
        'canRead': canRead,
        'canWrite': canWrite,
        'canDelete': canDelete,
        'canSign': canSign,
      };

  factory DocumentRolePermissions.fromJson(Map<String, dynamic> json) => DocumentRolePermissions(
        allowedRoles: (json['allowedRoles'] as List<dynamic>?)?.map((e) => e.toString()).toList() ??
            ['patient', 'doctor', 'admin', 'hospital_staff', 'lab_tech'],
        canRead: json['canRead'] as bool? ?? true,
        canWrite: json['canWrite'] as bool? ?? true,
        canDelete: json['canDelete'] as bool? ?? false,
        canSign: json['canSign'] as bool? ?? true,
      );
}

/// Primary Managed Document Model
class ManagedDocument {
  final String documentId;
  final String patientId;
  final String title;
  final String description;
  final DocumentCategory category;
  final int currentVersion;
  final List<DocumentVersion> versionHistory;
  final List<DigitalSignature> digitalSignatures;
  final List<DocumentAuditLog> auditLogs;
  final DocumentRolePermissions permissions;
  final String storagePath;
  final String previewUrl;
  final String mimeType;
  final int fileSizeKB;
  final DateTime createdAt;
  final DateTime updatedAt;

  ManagedDocument({
    required this.documentId,
    required this.patientId,
    required this.title,
    required this.description,
    required this.category,
    required this.currentVersion,
    required this.versionHistory,
    required this.digitalSignatures,
    required this.auditLogs,
    required this.permissions,
    required this.storagePath,
    required this.previewUrl,
    required this.mimeType,
    required this.fileSizeKB,
    required this.createdAt,
    required this.updatedAt,
  });

  ManagedDocument copyWith({
    String? documentId,
    String? patientId,
    String? title,
    String? description,
    DocumentCategory? category,
    int? currentVersion,
    List<DocumentVersion>? versionHistory,
    List<DigitalSignature>? digitalSignatures,
    List<DocumentAuditLog>? auditLogs,
    DocumentRolePermissions? permissions,
    String? storagePath,
    String? previewUrl,
    String? mimeType,
    int? fileSizeKB,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ManagedDocument(
      documentId: documentId ?? this.documentId,
      patientId: patientId ?? this.patientId,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      currentVersion: currentVersion ?? this.currentVersion,
      versionHistory: versionHistory ?? this.versionHistory,
      digitalSignatures: digitalSignatures ?? this.digitalSignatures,
      auditLogs: auditLogs ?? this.auditLogs,
      permissions: permissions ?? this.permissions,
      storagePath: storagePath ?? this.storagePath,
      previewUrl: previewUrl ?? this.previewUrl,
      mimeType: mimeType ?? this.mimeType,
      fileSizeKB: fileSizeKB ?? this.fileSizeKB,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'documentId': documentId,
        'patientId': patientId,
        'title': title,
        'description': description,
        'category': category.name,
        'currentVersion': currentVersion,
        'versionHistory': versionHistory.map((v) => v.toJson()).toList(),
        'digitalSignatures': digitalSignatures.map((s) => s.toJson()).toList(),
        'auditLogs': auditLogs.map((a) => a.toJson()).toList(),
        'permissions': permissions.toJson(),
        'storagePath': storagePath,
        'previewUrl': previewUrl,
        'mimeType': mimeType,
        'fileSizeKB': fileSizeKB,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory ManagedDocument.fromJson(Map<String, dynamic> json) {
    return ManagedDocument(
      documentId: json['documentId'] as String? ?? '',
      patientId: json['patientId'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      category: DocumentCategory.values.firstWhere(
        (e) => e.name == json['category'],
        orElse: () => DocumentCategory.medicalDocument,
      ),
      currentVersion: json['currentVersion'] as int? ?? 1,
      versionHistory: (json['versionHistory'] as List<dynamic>?)
              ?.map((e) => DocumentVersion.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      digitalSignatures: (json['digitalSignatures'] as List<dynamic>?)
              ?.map((e) => DigitalSignature.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      auditLogs: (json['auditLogs'] as List<dynamic>?)
              ?.map((e) => DocumentAuditLog.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      permissions: json['permissions'] != null
          ? DocumentRolePermissions.fromJson(json['permissions'] as Map<String, dynamic>)
          : DocumentRolePermissions(allowedRoles: ['patient', 'doctor', 'admin']),
      storagePath: json['storagePath'] as String? ?? '',
      previewUrl: json['previewUrl'] as String? ?? '',
      mimeType: json['mimeType'] as String? ?? 'application/pdf',
      fileSizeKB: json['fileSizeKB'] as int? ?? 100,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'].toString()) ?? DateTime.now()
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'].toString()) ?? DateTime.now()
          : DateTime.now(),
    );
  }
}
