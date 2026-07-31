import 'package:flutter/material.dart';
import 'document_models.dart';
import 'document_management_service.dart';

/// Full Interactive Document Management System Console Widget
class DocumentManagerWidget extends StatefulWidget {
  final String patientId;
  final String userRole;
  final String currentUserId;

  const DocumentManagerWidget({
    super.key,
    this.patientId = 'PADHE35100',
    this.userRole = 'patient',
    this.currentUserId = 'PADHE35100',
  });

  @override
  State<DocumentManagerWidget> createState() => _DocumentManagerWidgetState();
}

class _DocumentManagerWidgetState extends State<DocumentManagerWidget> {
  DocumentCategory? _selectedCategory;
  List<ManagedDocument> _documents = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDocuments();
  }

  Future<void> _loadDocuments() async {
    setState(() => _isLoading = true);
    final docs = await DocumentManagementService.getDocuments(
      widget.patientId,
      category: _selectedCategory,
      userRole: widget.userRole,
    );
    if (mounted) {
      setState(() {
        _documents = docs;
        _isLoading = false;
      });
    }
  }

  void _showUploadDialog() {
    final titleController = TextEditingController();
    final descController = TextEditingController();
    DocumentCategory category = _selectedCategory ?? DocumentCategory.medicalDocument;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (dialogCtx, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Upload New Document', style: TextStyle(fontWeight: FontWeight.bold)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(labelText: 'Document Title', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: descController,
                  decoration: const InputDecoration(labelText: 'Description / Notes', border: OutlineInputBorder()),
                  maxLines: 2,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<DocumentCategory>(
                  initialValue: category,
                  decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
                  items: DocumentCategory.values
                      .map((cat) => DropdownMenuItem(
                            value: cat,
                            child: Text(cat.displayName),
                          ))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) setDialogState(() => category = val);
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: const Text('Cancel')),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF005AC4)),
              onPressed: () async {
                if (titleController.text.trim().isNotEmpty) {
                  final messenger = ScaffoldMessenger.of(context);
                  final nav = Navigator.of(dialogCtx);
                  await DocumentManagementService.uploadDocument(
                    patientId: widget.patientId,
                    title: titleController.text.trim(),
                    description: descController.text.trim(),
                    category: category,
                    uploadedBy: widget.currentUserId,
                    userRole: widget.userRole,
                  );
                  nav.pop();
                  _loadDocuments();
                  messenger.showSnackBar(
                    const SnackBar(content: Text('Document uploaded successfully!')),
                  );
                }
              },
              child: const Text('Upload', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  void _showVersionHistoryDialog(ManagedDocument doc) {
    final changelogController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Version History (${doc.title})', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ...doc.versionHistory.map((v) => Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: v.versionNumber == doc.currentVersion ? const Color(0xFF005AC4) : Colors.grey.shade300),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Version v${v.versionNumber}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                            Text('${v.fileSizeKB} KB', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(v.changelog, style: const TextStyle(fontSize: 12)),
                        Text('Uploaded by ${v.uploadedBy} on ${_formatDate(v.uploadedAt)}', style: const TextStyle(fontSize: 10, color: Colors.grey)),
                      ],
                    ),
                  )),
              const Divider(),
              TextField(
                controller: changelogController,
                decoration: const InputDecoration(hintText: 'Changelog note for new version...', border: OutlineInputBorder()),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF005AC4)),
            onPressed: () async {
              if (changelogController.text.trim().isNotEmpty) {
                final messenger = ScaffoldMessenger.of(context);
                final nav = Navigator.of(ctx);
                await DocumentManagementService.createNewVersion(
                  documentId: doc.documentId,
                  uploadedBy: widget.currentUserId,
                  userRole: widget.userRole,
                  changelog: changelogController.text.trim(),
                );
                nav.pop();
                _loadDocuments();
                messenger.showSnackBar(
                  const SnackBar(content: Text('New version created!')),
                );
              }
            },
            child: const Text('Add Version', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showSignaturesDialog(ManagedDocument doc) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.verified, color: Colors.green),
            SizedBox(width: 8),
            Text('Digital Signatures', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (doc.digitalSignatures.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text('No digital signatures applied yet.', style: TextStyle(color: Colors.grey)),
                )
              else
                ...doc.digitalSignatures.map((sig) => Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.green.shade300),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('${sig.signerName} (${sig.signerRole.toUpperCase()})', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.green)),
                              const Icon(Icons.check_circle, size: 16, color: Colors.green),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text('Certificate: ${sig.certificateId}', style: const TextStyle(fontSize: 10, color: Colors.black54)),
                          Text('Hash: ${sig.signatureHash}', style: const TextStyle(fontSize: 9, fontFamily: 'monospace', color: Colors.grey)),
                          Text('Timestamp: ${_formatDate(sig.timestamp)}', style: const TextStyle(fontSize: 10, color: Colors.grey)),
                        ],
                      ),
                    )),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close')),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            onPressed: () async {
              final messenger = ScaffoldMessenger.of(context);
              final nav = Navigator.of(ctx);
              await DocumentManagementService.signDocument(
                documentId: doc.documentId,
                signerId: widget.currentUserId,
                signerName: widget.currentUserId == 'PADHE35100' ? 'Robert Chen' : 'Dr. John Doe',
                signerRole: widget.userRole,
              );
              nav.pop();
              _loadDocuments();
              messenger.showSnackBar(
                const SnackBar(content: Text('Cryptographic digital signature applied!')),
              );
            },
            icon: const Icon(Icons.draw, size: 16),
            label: const Text('Sign Document', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showAuditDialog(ManagedDocument doc) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Immutable Audit History', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: doc.auditLogs.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, idx) {
              final log = doc.auditLogs[idx];
              return ListTile(
                dense: true,
                leading: CircleAvatar(
                  radius: 12,
                  backgroundColor: _getAuditActionColor(log.action).withValues(alpha: 0.2),
                  child: Icon(_getAuditActionIcon(log.action), size: 12, color: _getAuditActionColor(log.action)),
                ),
                title: Text('${log.action.toUpperCase()} by ${log.performedBy}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                subtitle: Text('${log.details ?? ''}\n${_formatDate(log.timestamp)} • IP: ${log.ipAddress}', style: const TextStyle(fontSize: 10, color: Colors.grey)),
              );
            },
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close')),
        ],
      ),
    );
  }

  void _showPreviewDialog(ManagedDocument doc) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(doc.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade900,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.description, size: 48, color: Colors.white70),
                  const SizedBox(height: 8),
                  Text('Document Preview (${doc.mimeType})', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                  const SizedBox(height: 4),
                  Text('Version v${doc.currentVersion} • ${doc.fileSizeKB} KB', style: const TextStyle(color: Colors.white54, fontSize: 10)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Text('Storage URL:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
            SelectableText(doc.versionHistory.last.fileUrl, style: const TextStyle(fontSize: 10, color: Colors.blue)),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text('Document Management System', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFF005AC4),
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.white),
            tooltip: 'Upload Document',
            onPressed: _showUploadDialog,
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _loadDocuments,
          ),
        ],
      ),
      body: Column(
        children: [
          // Category filter bar
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildCategoryFilterChip('All Documents', null),
                  ...DocumentCategory.values.map(
                    (cat) => _buildCategoryFilterChip(cat.displayName, cat),
                  ),
                ],
              ),
            ),
          ),
          const Divider(height: 1),

          // Main Documents List
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator(color: Color(0xFF005AC4)))
                : _documents.isEmpty
                    ? const Center(child: Text('No documents found in this category.', style: TextStyle(color: Colors.grey)))
                    : ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: _documents.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final doc = _documents[index];
                          return _buildDocumentCard(doc);
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilterChip(String label, DocumentCategory? cat) {
    final isSelected = _selectedCategory == cat;
    return GestureDetector(
      onTap: () {
        setState(() => _selectedCategory = cat);
        _loadDocuments();
      },
      child: Container(
        margin: const EdgeInsets.only(right: 6),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF005AC4) : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }

  Widget _buildDocumentCard(ManagedDocument doc) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(_getCategoryIcon(doc.category), color: const Color(0xFF005AC4), size: 20),
                  const SizedBox(width: 8),
                  Text(
                    doc.category.displayName.toUpperCase(),
                    style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF005AC4)),
                  ),
                ],
              ),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(6)),
                    child: Text('v${doc.currentVersion}', style: TextStyle(color: Colors.blue.shade800, fontWeight: FontWeight.bold, fontSize: 10)),
                  ),
                  const SizedBox(width: 6),
                  if (doc.digitalSignatures.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(6)),
                      child: const Row(
                        children: [
                          Icon(Icons.verified, size: 10, color: Colors.green),
                          SizedBox(width: 2),
                          Text('Signed', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 10)),
                        ],
                      ),
                    ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(doc.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF1E293B))),
          const SizedBox(height: 4),
          Text(doc.description, style: const TextStyle(fontSize: 12, color: Colors.black54)),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${doc.fileSizeKB} KB • Updated ${_formatDate(doc.updatedAt)}', style: const TextStyle(fontSize: 11, color: Colors.grey)),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove_red_eye, size: 18, color: Colors.grey),
                    tooltip: 'Preview',
                    onPressed: () => _showPreviewDialog(doc),
                  ),
                  IconButton(
                    icon: const Icon(Icons.history, size: 18, color: Colors.grey),
                    tooltip: 'Version History',
                    onPressed: () => _showVersionHistoryDialog(doc),
                  ),
                  IconButton(
                    icon: const Icon(Icons.draw, size: 18, color: Colors.grey),
                    tooltip: 'Digital Signatures',
                    onPressed: () => _showSignaturesDialog(doc),
                  ),
                  IconButton(
                    icon: const Icon(Icons.receipt_long, size: 18, color: Colors.grey),
                    tooltip: 'Audit History',
                    onPressed: () => _showAuditDialog(doc),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(DocumentCategory cat) {
    switch (cat) {
      case DocumentCategory.medicalDocument:
        return Icons.medical_services;
      case DocumentCategory.consentForm:
        return Icons.assignment_turned_in;
      case DocumentCategory.insurance:
        return Icons.shield;
      case DocumentCategory.report:
        return Icons.insert_drive_file;
      case DocumentCategory.scan:
        return Icons.biotech;
    }
  }

  IconData _getAuditActionIcon(String action) {
    switch (action) {
      case 'created':
        return Icons.add_circle;
      case 'viewed':
        return Icons.visibility;
      case 'version_added':
        return Icons.system_update;
      case 'signed':
        return Icons.verified;
      case 'permissions_updated':
        return Icons.lock;
      default:
        return Icons.info;
    }
  }

  Color _getAuditActionColor(String action) {
    switch (action) {
      case 'created':
        return Colors.blue;
      case 'viewed':
        return Colors.grey;
      case 'version_added':
        return Colors.amber;
      case 'signed':
        return Colors.green;
      case 'permissions_updated':
        return Colors.purple;
      default:
        return Colors.black;
    }
  }

  String _formatDate(DateTime dt) {
    return '${dt.day}/${dt.month}/${dt.year} ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  }
}
