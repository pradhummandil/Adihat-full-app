import 'package:flutter/material.dart';
import 'package:adihat_shared_package/shared_package.dart';

class DoctorRadiologyWorkspaceScreen extends StatefulWidget {
  final String studyInstanceUid;
  final String patientId;

  const DoctorRadiologyWorkspaceScreen({
    Key? key,
    this.studyInstanceUid = '1.2.840.113619.2.55.3.28311',
    this.patientId = 'PADHE35100',
  }) : super(key: key);

  @override
  State<DoctorRadiologyWorkspaceScreen> createState() => _DoctorRadiologyWorkspaceScreenState();
}

class _DoctorRadiologyWorkspaceScreenState extends State<DoctorRadiologyWorkspaceScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('PACS Radiology Workspace (${widget.patientId})'),
        backgroundColor: const Color(0xFF005AC4),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'DICOM Viewer'),
            Tab(text: 'Radiology Report'),
            Tab(text: 'AI Synthesis'),
            Tab(text: 'Previous Studies'),
            Tab(text: 'Study Comparison'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // 1. DICOM Viewer Workspace
          const DicomViewerWidget(
            imageUrls: [
              'https://storage.adihat.health/dicom/previews/ct_frame1.png',
              'https://storage.adihat.health/dicom/previews/ct_frame2.png',
              'https://storage.adihat.health/dicom/previews/ct_frame3.png',
            ],
            studyDescription: 'CT Thorax / Chest High Resolution',
          ),

          // 2. Radiology Report
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildReportSection('Accession & Study Metadata', 'Accession: ACC-9001 • Study UID: ${widget.studyInstanceUid} • Modality: CT'),
              _buildReportSection('Findings', 'Clear lung fields without focal consolidation. No pleural effusion or pneumothorax. Cardiomediastinal silhouette is within normal limits for age.'),
              _buildReportSection('Impression', 'Normal High Resolution CT Examination of Chest.'),
              _buildReportSection('Recommendations', 'Routine clinical follow-up as indicated.'),
              _buildReportSection('Reading Radiologist', 'Dr. Sarah Jenkins, MD (Signed via SHA-256 Digital Hash)'),
            ],
          ),

          // 3. AI Synthesis
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF005AC4).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFF005AC4).withOpacity(0.2)),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.auto_awesome, color: Color(0xFF005AC4)),
                        SizedBox(width: 8),
                        Text('Enterprise AI PACS Interpretation', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF005AC4))),
                      ],
                    ),
                    SizedBox(height: 8),
                    Text(
                      'AI radiologic evaluation indicates normal lung parenchyma without pulmonary nodules or vessel occlusion. Low acute risk score (0.08).',
                      style: TextStyle(fontSize: 12, color: Colors.black87),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // 4. Previous Studies
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildStudyTile('MRI Lumbar Spine', 'Aug 12, 2024', '1.2.840.113619.2.55.3.28312', 'MRI'),
              _buildStudyTile('Digital Chest X-Ray PA View', 'May 04, 2024', '1.2.840.113619.2.55.3.28313', 'X-Ray'),
              _buildStudyTile('Abdominal Ultrasound', 'Jan 15, 2024', '1.2.840.113619.2.55.3.28314', 'US'),
            ],
          ),

          // 5. Study Comparison
          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    Container(padding: const EdgeInsets.all(8), color: Colors.grey.shade900, child: const Text('Current CT Chest (Today)', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold))),
                    const Expanded(child: DicomViewerWidget(imageUrls: [], studyDescription: 'Current Study')),
                  ],
                ),
              ),
              Container(width: 2, color: const Color(0xFF005AC4)),
              Expanded(
                child: Column(
                  children: [
                    Container(padding: const EdgeInsets.all(8), color: Colors.grey.shade900, child: const Text('Prior X-Ray (May 04)', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold))),
                    const Expanded(child: DicomViewerWidget(imageUrls: [], studyDescription: 'Prior Study')),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReportSection(String title, String content) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF005AC4))),
          const SizedBox(height: 4),
          Text(content, style: const TextStyle(fontSize: 12, color: Colors.black87)),
        ],
      ),
    );
  }

  Widget _buildStudyTile(String title, String date, String uid, String modality) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              Text('UID: $uid • $date', style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(color: const Color(0xFF005AC4).withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
            child: Text(modality, style: const TextStyle(color: Color(0xFF005AC4), fontWeight: FontWeight.bold, fontSize: 10)),
          ),
        ],
      ),
    );
  }
}
