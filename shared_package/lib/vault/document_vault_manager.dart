import 'package:flutter/foundation.dart';

enum DocumentType { pdf, image, ctScan, mriScan, prescription, dischargeSummary, insurance, hospitalBill }

class VaultDocumentItem {
  final String documentId;
  final String patientId; // PADHxxxxxx
  final String fileName;
  final DocumentType documentType;
  final String folderName; // Prescriptions, Lab Reports, Imaging, Bills, Discharge Summaries
  final List<String> tags;
  final String fileUrl; // Firebase Storage URL under patient_documents/
  final int fileSizeKB;
  final bool isFavorite;
  final List<String> sharedDoctorIds;
  final DateTime uploadedAt;

  VaultDocumentItem({
    required this.documentId,
    required this.patientId,
    required this.fileName,
    required this.documentType,
    required this.folderName,
    this.tags = const [],
    required this.fileUrl,
    required this.fileSizeKB,
    this.isFavorite = false,
    this.sharedDoctorIds = const [],
    required this.uploadedAt,
  });

  Map<String, dynamic> toJson() => {
        'documentId': documentId,
        'patientId': patientId,
        'fileName': fileName,
        'documentType': documentType.name,
        'folderName': folderName,
        'tags': tags,
        'fileUrl': fileUrl,
        'fileSizeKB': fileSizeKB,
        'isFavorite': isFavorite,
        'sharedDoctorIds': sharedDoctorIds,
        'uploadedAt': uploadedAt.toIso8601String(),
      };
}

class DocumentVaultManager {
  static final List<VaultDocumentItem> _vaultDocuments = [];

  static Future<VaultDocumentItem> uploadDocument({
    required String patientId,
    required String fileName,
    required DocumentType documentType,
    required String folderName,
    List<String> tags = const [],
  }) async {
    final docId = 'DOC-VAULT-${DateTime.now().millisecondsSinceEpoch}';
    final doc = VaultDocumentItem(
      documentId: docId,
      patientId: patientId,
      fileName: fileName,
      documentType: documentType,
      folderName: folderName,
      tags: tags,
      fileUrl: 'https://storage.adihat.health/patient_documents/$patientId/$docId.pdf',
      fileSizeKB: 1420,
      uploadedAt: DateTime.now(),
    );

    _vaultDocuments.add(doc);
    debugPrint('DocumentVaultManager: Uploaded document $fileName to patient_documents/$patientId/');
    return doc;
  }

  static Future<bool> shareAccessWithDoctor(String documentId, String doctorId) async {
    debugPrint('DocumentVaultManager: Shared Access to Document $documentId with Doctor $doctorId');
    return true;
  }
}
