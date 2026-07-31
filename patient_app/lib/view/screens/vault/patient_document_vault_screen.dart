import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PatientDocumentVaultScreen extends StatefulWidget {
  const PatientDocumentVaultScreen({Key? key}) : super(key: key);

  @override
  State<PatientDocumentVaultScreen> createState() => _PatientDocumentVaultScreenState();
}

class _PatientDocumentVaultScreenState extends State<PatientDocumentVaultScreen> {
  final List<Map<String, dynamic>> _folders = [
    {'name': 'Prescriptions', 'count': 12, 'icon': Icons.medication, 'color': const Color(0xFF16833D)},
    {'name': 'Discharge Summaries', 'count': 3, 'icon': Icons.local_hospital, 'color': Colors.blue},
    {'name': 'CT & MRI Scans', 'count': 5, 'icon': Icons.camera_alt, 'color': Colors.purple},
    {'name': 'Hospital Bills', 'count': 8, 'icon': Icons.receipt, 'color': Colors.orange},
    {'name': 'Insurance Documents', 'count': 4, 'icon': Icons.verified_user, 'color': Colors.teal},
  ];

  final List<Map<String, dynamic>> _recentDocuments = [
    {
      'id': 'DOC-101',
      'title': 'Discharge Summary (Laparoscopic Surgery)',
      'folder': 'Discharge Summaries',
      'type': 'PDF',
      'size': '2.4 MB',
      'date': 'Oct 24, 2024',
      'isFavorite': true,
      'sharedWith': 'Dr. John Doe',
    },
    {
      'id': 'DOC-102',
      'title': 'CT Thorax PACS Scan Preview',
      'folder': 'CT & MRI Scans',
      'type': 'DICOM Image',
      'size': '14.8 MB',
      'date': 'Oct 18, 2024',
      'isFavorite': false,
      'sharedWith': 'Dr. Sarah Jenkins',
    },
    {
      'id': 'DOC-103',
      'title': 'Cardiology Prescription #RX-9920',
      'folder': 'Prescriptions',
      'type': 'PDF',
      'size': '450 KB',
      'date': 'Oct 12, 2024',
      'isFavorite': true,
      'sharedWith': 'None',
    },
  ];

  void _uploadDocument() {
    Get.snackbar(
      'Document Uploaded',
      'File saved to Vault under patient_documents/ encrypted storage.',
      backgroundColor: const Color(0xFF16833D),
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void _shareDocument(String docTitle) {
    Get.snackbar(
      'Shared Access Granted',
      'Secure access to "$docTitle" granted to attending doctor.',
      backgroundColor: const Color(0xFF16833D),
      colorText: Colors.white,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Medical Documents Vault'),
        backgroundColor: const Color(0xFF16833D),
        actions: [
          IconButton(icon: const Icon(Icons.upload_file), onPressed: _uploadDocument),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Storage Usage Banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF16833D).withOpacity(0.08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF16833D).withOpacity(0.2)),
            ),
            child: const Row(
              children: [
                Icon(Icons.cloud_done, color: Color(0xFF16833D), size: 32),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Secure Encrypted Vault', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                      SizedBox(height: 2),
                      Text('17.6 MB used of 5 GB free encrypted storage (patient_documents/)', style: TextStyle(color: Colors.black54, fontSize: 11)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Folders Carousel Header
          const Text('Document Folders', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),

          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _folders.length,
              itemBuilder: (context, index) {
                final folder = _folders[index];
                final color = folder['color'] as Color;

                return Container(
                  width: 140,
                  margin: const EdgeInsets.only(right: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: color.withOpacity(0.3)),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6, offset: const Offset(0, 3))],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(folder['icon'] as IconData, color: color, size: 24),
                      const SizedBox(height: 8),
                      Text(folder['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12), overflow: TextOverflow.ellipsis),
                      Text('${folder['count']} Files', style: TextStyle(color: Colors.grey.shade600, fontSize: 10)),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),

          // Recent Documents List
          const Text('Recent & Favorite Documents', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),

          ..._recentDocuments.map((doc) => _buildDocumentTile(doc)).toList(),
        ],
      ),
    );
  }

  Widget _buildDocumentTile(Map<String, dynamic> doc) {
    final isFav = doc['isFavorite'] as bool;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6, offset: const Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.picture_as_pdf, color: Color(0xFF16833D), size: 20),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(color: const Color(0xFF16833D).withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                    child: Text(doc['folder'] as String, style: const TextStyle(color: Color(0xFF16833D), fontWeight: FontWeight.bold, fontSize: 10)),
                  ),
                ],
              ),
              Icon(isFav ? Icons.star : Icons.star_border, color: isFav ? Colors.amber : Colors.grey, size: 20),
            ],
          ),
          const SizedBox(height: 8),
          Text(doc['title'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 2),
          Text('${doc['size']} • Uploaded ${doc['date']}', style: const TextStyle(color: Colors.grey, fontSize: 11)),
          const SizedBox(height: 4),
          Text('Shared Access: ${doc['sharedWith']}', style: TextStyle(color: Colors.grey.shade700, fontSize: 11, fontStyle: FontStyle.italic)),
          const SizedBox(height: 10),

          // Share Action Button
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(foregroundColor: const Color(0xFF16833D), side: const BorderSide(color: Color(0xFF16833D))),
            icon: const Icon(Icons.share, size: 16),
            label: const Text('Share Access with Doctor'),
            onPressed: () => _shareDocument(doc['title'] as String),
          ),
        ],
      ),
    );
  }
}
