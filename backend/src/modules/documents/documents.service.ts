import { Injectable, NotFoundException, ForbiddenException } from '@nestjs/common';

export enum DocumentCategory {
  MEDICAL_DOCUMENT = 'medicalDocument',
  CONSENT_FORM = 'consentForm',
  INSURANCE = 'insurance',
  REPORT = 'report',
  SCAN = 'scan',
}

export interface DocumentVersion {
  versionNumber: number;
  fileUrl: string;
  uploadedBy: string;
  uploadedAt: string;
  changelog: string;
  fileSizeKB: number;
}

export interface DigitalSignature {
  signatureId: string;
  signerId: string;
  signerName: string;
  signerRole: string;
  signatureHash: string;
  timestamp: string;
  certificateId: string;
  isValid: boolean;
}

export interface DocumentAuditLog {
  logId: string;
  action: 'created' | 'viewed' | 'version_added' | 'signed' | 'permissions_updated' | 'downloaded';
  performedBy: string;
  userRole: string;
  timestamp: string;
  ipAddress: string;
  details?: string;
}

export interface DocumentRolePermissions {
  allowedRoles: string[]; // ['patient', 'doctor', 'admin', 'hospital_staff', 'lab_tech']
  canRead: boolean;
  canWrite: boolean;
  canDelete: boolean;
  canSign: boolean;
}

export interface ManagedDocument {
  documentId: string;
  patientId: string;
  title: string;
  description: string;
  category: DocumentCategory;
  currentVersion: number;
  versionHistory: DocumentVersion[];
  digitalSignatures: DigitalSignature[];
  auditLogs: DocumentAuditLog[];
  permissions: DocumentRolePermissions;
  storagePath: string;
  previewUrl: string;
  mimeType: string;
  fileSizeKB: number;
  createdAt: string;
  updatedAt: string;
}

@Injectable()
export class DocumentsService {
  private documents: Map<string, ManagedDocument> = new Map();

  constructor() {
    this.seedMockDocuments();
  }

  private seedMockDocuments() {
    const doc1: ManagedDocument = {
      documentId: 'DOC-101',
      patientId: 'PADHE35100',
      title: 'Informed Surgical Consent Form',
      description: 'Pre-operative consent form for laparoscopic cholecystectomy.',
      category: DocumentCategory.CONSENT_FORM,
      currentVersion: 2,
      versionHistory: [
        {
          versionNumber: 1,
          fileUrl: 'https://storage.adihat.health/documents/PADHE35100/DOC-101_v1.pdf',
          uploadedBy: 'DOC-8801',
          uploadedAt: '2026-07-28T09:00:00Z',
          changelog: 'Initial consent draft created.',
          fileSizeKB: 340,
        },
        {
          versionNumber: 2,
          fileUrl: 'https://storage.adihat.health/documents/PADHE35100/DOC-101_v2.pdf',
          uploadedBy: 'PADHE35100',
          uploadedAt: '2026-07-29T11:15:00Z',
          changelog: 'Patient signed and attached identification.',
          fileSizeKB: 410,
        },
      ],
      digitalSignatures: [
        {
          signatureId: 'SIG-88190',
          signerId: 'PADHE35100',
          signerName: 'Robert Chen',
          signerRole: 'patient',
          signatureHash: 'sha256:e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855',
          timestamp: '2026-07-29T11:15:00Z',
          certificateId: 'CERT-RSA-2048-9901',
          isValid: true,
        },
      ],
      auditLogs: [
        {
          logId: 'AUD-1',
          action: 'created',
          performedBy: 'DOC-8801',
          userRole: 'doctor',
          timestamp: '2026-07-28T09:00:00Z',
          ipAddress: '192.168.1.50',
          details: 'Document created by attending surgeon.',
        },
        {
          logId: 'AUD-2',
          action: 'signed',
          performedBy: 'PADHE35100',
          userRole: 'patient',
          timestamp: '2026-07-29T11:15:00Z',
          ipAddress: '192.168.1.102',
          details: 'Patient applied digital signature.',
        },
      ],
      permissions: {
        allowedRoles: ['patient', 'doctor', 'admin', 'hospital_staff'],
        canRead: true,
        canWrite: true,
        canDelete: false,
        canSign: true,
      },
      storagePath: 'documents/PADHE35100/DOC-101_v2.pdf',
      previewUrl: 'https://storage.adihat.health/preview/DOC-101.png',
      mimeType: 'application/pdf',
      fileSizeKB: 410,
      createdAt: '2026-07-28T09:00:00Z',
      updatedAt: '2026-07-29T11:15:00Z',
    };

    const doc2: ManagedDocument = {
      documentId: 'DOC-102',
      patientId: 'PADHE35100',
      title: 'High-Resolution Chest CT Scan Report',
      description: '128-Slice Volumetric Multi-Detector CT Scan of Chest with IV Contrast.',
      category: DocumentCategory.SCAN,
      currentVersion: 1,
      versionHistory: [
        {
          versionNumber: 1,
          fileUrl: 'https://storage.adihat.health/documents/PADHE35100/DOC-102_v1.dcm',
          uploadedBy: 'LAB-TECH-04',
          uploadedAt: '2026-07-30T08:00:00Z',
          changelog: 'DICOM Imaging Series Uploaded.',
          fileSizeKB: 18400,
        },
      ],
      digitalSignatures: [],
      auditLogs: [
        {
          logId: 'AUD-3',
          action: 'created',
          performedBy: 'LAB-TECH-04',
          userRole: 'lab_tech',
          timestamp: '2026-07-30T08:00:00Z',
          ipAddress: '10.0.4.12',
          details: 'DICOM radiology study uploaded.',
        },
      ],
      permissions: {
        allowedRoles: ['patient', 'doctor', 'admin', 'lab_tech'],
        canRead: true,
        canWrite: true,
        canDelete: false,
        canSign: false,
      },
      storagePath: 'documents/PADHE35100/DOC-102_v1.dcm',
      previewUrl: 'https://storage.adihat.health/preview/DOC-102.png',
      mimeType: 'application/dicom',
      fileSizeKB: 18400,
      createdAt: '2026-07-30T08:00:00Z',
      updatedAt: '2026-07-30T08:00:00Z',
    };

    this.documents.set(doc1.documentId, doc1);
    this.documents.set(doc2.documentId, doc2);
  }

  async uploadDocument(data: {
    patientId: string;
    title: string;
    description: string;
    category: DocumentCategory;
    uploadedBy: string;
    userRole: string;
    mimeType?: string;
    fileSizeKB?: number;
  }): Promise<ManagedDocument> {
    const docId = `DOC-${Date.now()}`;
    const now = new Date().toISOString();
    const storagePath = `documents/${data.patientId}/${docId}_v1.pdf`;
    const fileUrl = `https://storage.adihat.health/${storagePath}`;

    const newDoc: ManagedDocument = {
      documentId: docId,
      patientId: data.patientId,
      title: data.title,
      description: data.description,
      category: data.category,
      currentVersion: 1,
      versionHistory: [
        {
          versionNumber: 1,
          fileUrl,
          uploadedBy: data.uploadedBy,
          uploadedAt: now,
          changelog: 'Initial document upload.',
          fileSizeKB: data.fileSizeKB || 1200,
        },
      ],
      digitalSignatures: [],
      auditLogs: [
        {
          logId: `AUD-${Date.now()}`,
          action: 'created',
          performedBy: data.uploadedBy,
          userRole: data.userRole,
          timestamp: now,
          ipAddress: '127.0.0.1',
          details: `Document uploaded under ${data.category}`,
        },
      ],
      permissions: {
        allowedRoles: ['patient', 'doctor', 'admin', 'hospital_staff', 'lab_tech'],
        canRead: true,
        canWrite: true,
        canDelete: false,
        canSign: true,
      },
      storagePath,
      previewUrl: `https://storage.adihat.health/preview/${docId}.png`,
      mimeType: data.mimeType || 'application/pdf',
      fileSizeKB: data.fileSizeKB || 1200,
      createdAt: now,
      updatedAt: now,
    };

    this.documents.set(docId, newDoc);
    return newDoc;
  }

  async getDocuments(
    patientId?: string,
    category?: DocumentCategory,
    userRole: string = 'patient',
  ): Promise<ManagedDocument[]> {
    let list = Array.from(this.documents.values());

    if (patientId) {
      list = list.filter((d) => d.patientId === patientId);
    }

    if (category) {
      list = list.filter((d) => d.category === category);
    }

    // Role-based permission check
    return list.filter((d) => d.permissions.allowedRoles.includes(userRole) || userRole === 'admin');
  }

  async getDocumentById(documentId: string, performedBy: string = 'user', userRole: string = 'patient'): Promise<ManagedDocument> {
    const doc = this.documents.get(documentId);
    if (!doc) {
      throw new NotFoundException(`Document #${documentId} not found.`);
    }

    if (!doc.permissions.allowedRoles.includes(userRole) && userRole !== 'admin') {
      throw new ForbiddenException('You do not have permission to access this document.');
    }

    // Append audit log for viewing
    doc.auditLogs.push({
      logId: `AUD-${Date.now()}`,
      action: 'viewed',
      performedBy,
      userRole,
      timestamp: new Date().toISOString(),
      ipAddress: '127.0.0.1',
      details: 'Document viewed.',
    });

    return doc;
  }

  async addVersion(
    documentId: string,
    uploadedBy: string,
    userRole: string,
    changelog: string,
    fileSizeKB: number = 1500,
  ): Promise<ManagedDocument> {
    const doc = await this.getDocumentById(documentId, uploadedBy, userRole);
    const newVerNum = doc.currentVersion + 1;
    const now = new Date().toISOString();
    const storagePath = `documents/${doc.patientId}/${doc.documentId}_v${newVerNum}.pdf`;
    const fileUrl = `https://storage.adihat.health/${storagePath}`;

    const newVer: DocumentVersion = {
      versionNumber: newVerNum,
      fileUrl,
      uploadedBy,
      uploadedAt: now,
      changelog,
      fileSizeKB,
    };

    doc.versionHistory.push(newVer);
    doc.currentVersion = newVerNum;
    doc.storagePath = storagePath;
    doc.updatedAt = now;

    doc.auditLogs.push({
      logId: `AUD-${Date.now()}`,
      action: 'version_added',
      performedBy: uploadedBy,
      userRole,
      timestamp: now,
      ipAddress: '127.0.0.1',
      details: `Added version v${newVerNum}: ${changelog}`,
    });

    return doc;
  }

  async signDocument(
    documentId: string,
    signerId: string,
    signerName: string,
    signerRole: string,
  ): Promise<DigitalSignature> {
    const doc = await this.getDocumentById(documentId, signerId, signerRole);
    const now = new Date().toISOString();
    const signatureHash = `sha256:${Date.now()}-${signerId}-${documentId}`;

    const sig: DigitalSignature = {
      signatureId: `SIG-${Date.now()}`,
      signerId,
      signerName,
      signerRole,
      signatureHash,
      timestamp: now,
      certificateId: `CERT-RSA-2048-${Date.now().toString().slice(-4)}`,
      isValid: true,
    };

    doc.digitalSignatures.push(sig);
    doc.updatedAt = now;

    doc.auditLogs.push({
      logId: `AUD-${Date.now()}`,
      action: 'signed',
      performedBy: signerId,
      userRole: signerRole,
      timestamp: now,
      ipAddress: '127.0.0.1',
      details: `Digital signature applied by ${signerName} (${signerRole})`,
    });

    return sig;
  }

  async getAuditHistory(documentId: string): Promise<DocumentAuditLog[]> {
    const doc = this.documents.get(documentId);
    if (!doc) {
      throw new NotFoundException(`Document #${documentId} not found.`);
    }
    return doc.auditLogs;
  }

  async getPreview(documentId: string): Promise<{ previewUrl: string; mimeType: string; totalVersions: number }> {
    const doc = this.documents.get(documentId);
    if (!doc) {
      throw new NotFoundException(`Document #${documentId} not found.`);
    }
    return {
      previewUrl: doc.previewUrl,
      mimeType: doc.mimeType,
      totalVersions: doc.versionHistory.length,
    };
  }

  async updatePermissions(
    documentId: string,
    allowedRoles: string[],
    updatedBy: string,
  ): Promise<DocumentRolePermissions> {
    const doc = this.documents.get(documentId);
    if (!doc) {
      throw new NotFoundException(`Document #${documentId} not found.`);
    }

    doc.permissions.allowedRoles = allowedRoles;
    doc.updatedAt = new Date().toISOString();

    doc.auditLogs.push({
      logId: `AUD-${Date.now()}`,
      action: 'permissions_updated',
      performedBy: updatedBy,
      userRole: 'admin',
      timestamp: new Date().toISOString(),
      ipAddress: '127.0.0.1',
      details: `Permissions updated to: ${allowedRoles.join(', ')}`,
    });

    return doc.permissions;
  }
}
