import { Controller, Get, Post, Put, Param, Body, Query } from '@nestjs/common';
import { ApiTags, ApiOperation, ApiQuery } from '@nestjs/swagger';
import { DocumentsService, DocumentCategory } from './documents.service';

@ApiTags('Document Management System')
@Controller('documents')
export class DocumentsController {
  constructor(private readonly documentsService: DocumentsService) {}

  @Post('upload')
  @ApiOperation({ summary: 'Upload New Document (Medical Docs, Consent Forms, Insurance, Reports, Scans)' })
  async uploadDocument(
    @Body()
    body: {
      patientId: string;
      title: string;
      description: string;
      category: DocumentCategory;
      uploadedBy: string;
      userRole: string;
      mimeType?: string;
      fileSizeKB?: number;
    },
  ) {
    return this.documentsService.uploadDocument(body);
  }

  @Get()
  @ApiOperation({ summary: 'Query Documents with Category & Patient Filters' })
  @ApiQuery({ name: 'patientId', required: false })
  @ApiQuery({ name: 'category', required: false, enum: DocumentCategory })
  @ApiQuery({ name: 'userRole', required: false })
  async getDocuments(
    @Query('patientId') patientId?: string,
    @Query('category') category?: DocumentCategory,
    @Query('userRole') userRole?: string,
  ) {
    return this.documentsService.getDocuments(patientId, category, userRole || 'patient');
  }

  @Get(':id')
  @ApiOperation({ summary: 'Fetch Managed Document Details by Document ID' })
  @ApiQuery({ name: 'performedBy', required: false })
  @ApiQuery({ name: 'userRole', required: false })
  async getDocumentById(
    @Param('id') id: string,
    @Query('performedBy') performedBy?: string,
    @Query('userRole') userRole?: string,
  ) {
    return this.documentsService.getDocumentById(id, performedBy || 'user', userRole || 'patient');
  }

  @Post(':id/version')
  @ApiOperation({ summary: 'Upload New Document Version' })
  async addVersion(
    @Param('id') id: string,
    @Body() body: { uploadedBy: string; userRole: string; changelog: string; fileSizeKB?: number },
  ) {
    return this.documentsService.addVersion(id, body.uploadedBy, body.userRole, body.changelog, body.fileSizeKB);
  }

  @Post(':id/sign')
  @ApiOperation({ summary: 'Apply Verified Digital Signature to Document' })
  async signDocument(
    @Param('id') id: string,
    @Body() body: { signerId: string; signerName: string; signerRole: string },
  ) {
    return this.documentsService.signDocument(id, body.signerId, body.signerName, body.signerRole);
  }

  @Get(':id/audit')
  @ApiOperation({ summary: 'Retrieve Immutable Document Audit History Trail' })
  async getAuditHistory(@Param('id') id: string) {
    return this.documentsService.getAuditHistory(id);
  }

  @Get(':id/preview')
  @ApiOperation({ summary: 'Generate Document Preview & Thumbnail Payload' })
  async getPreview(@Param('id') id: string) {
    return this.documentsService.getPreview(id);
  }

  @Put(':id/permissions')
  @ApiOperation({ summary: 'Update Role-Based Access Permissions' })
  async updatePermissions(
    @Param('id') id: string,
    @Body() body: { allowedRoles: string[]; updatedBy: string },
  ) {
    return this.documentsService.updatePermissions(id, body.allowedRoles, body.updatedBy);
  }
}
