import 'package:flutter/material.dart';

class CompleteClinicalRecordScreen extends StatefulWidget {
  final String patientId;

  const CompleteClinicalRecordScreen({
    Key? key,
    this.patientId = 'PADHE35100',
  }) : super(key: key);

  @override
  State<CompleteClinicalRecordScreen> createState() => _CompleteClinicalRecordScreenState();
}

class _CompleteClinicalRecordScreenState extends State<CompleteClinicalRecordScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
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
        title: Text('Complete EHR Workspace (${widget.patientId})'),
        backgroundColor: const Color(0xFF005AC4),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'AI Summary & SOAP'),
            Tab(text: 'Medical History'),
            Tab(text: 'Problems & Allergies'),
            Tab(text: 'Lab Reports'),
            Tab(text: 'DICOM Imaging'),
            Tab(text: 'Medication History'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // 1. AI Summary & SOAP Notes
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildSectionHeader('AI Clinical Synthesis Summary', Icons.auto_awesome),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: const Color(0xFF005AC4).withOpacity(0.06), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFF005AC4).withOpacity(0.2))),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Patient: Prashant Pradhan (PADHE35100) • Blood Group: O+', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF005AC4))),
                    SizedBox(height: 6),
                    Text(
                      '30-year-old male with active Essential Hypertension (ICD-10 I10). Currently prescribed Amlodipine 5mg OD. Severe Penicillin allergy documented.',
                      style: TextStyle(fontSize: 12, color: Colors.black87),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _buildSectionHeader('Latest SOAP Clinical Note', Icons.description),
              _buildCardTile('Subjective', 'Patient reports mild morning headaches.', Icons.person),
              _buildCardTile('Objective', 'BP: 135/88 mmHg, HR: 72 bpm, SpO2: 98%.', Icons.monitor_heart),
              _buildCardTile('Assessment', 'Stage 1 Essential Hypertension (Controlled).', Icons.health_and_safety),
              _buildCardTile('Plan', 'Continue Amlodipine 5mg. Re-evaluate in 30 days.', Icons.playlist_add_check),
            ],
          ),

          // 2. Medical History
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildSectionHeader('Longitudinal Medical History', Icons.history),
              _buildCardTile('Essential Hypertension (ICD I10)', 'Diagnosed Oct 2023 • Active', Icons.medical_services, color: Colors.red),
              _buildCardTile('Acute Gastritis', 'Diagnosed Jan 2024 • Resolved', Icons.check_circle, color: Colors.green),
            ],
          ),

          // 3. Problems & Allergies
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildSectionHeader('Active Problem List', Icons.list_alt),
              _buildCardTile('Mild Essential Hypertension', 'Onset Oct 2023 • ICD-10 I10', Icons.report_problem, color: Colors.orange),
              const SizedBox(height: 16),
              _buildSectionHeader('Documented Drug Allergies', Icons.warning),
              _buildCardTile('Penicillin (Drug Category)', 'Severity: SEVERE • Reaction: Anaphylactic Rash', Icons.block, color: Colors.red),
            ],
          ),

          // 4. Lab Reports
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildSectionHeader('Diagnostic Lab Reports', Icons.science),
              _buildCardTile('HbA1c Glycated Hemoglobin', 'Result: 6.4% (Reference: 4.0 - 5.6%) • High', Icons.science, color: Colors.purple),
              _buildCardTile('Lipid Profile (LDL)', 'Result: 110 mg/dL • Desirable', Icons.opacity, color: Colors.blue),
            ],
          ),

          // 5. DICOM Imaging
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildSectionHeader('PACS DICOM Imaging Studies', Icons.camera_alt),
              _buildCardTile('CT Chest / Thorax', 'Study UID: 1.2.840.113619.2.55 • 240 Images', Icons.camera_alt, color: Colors.indigo),
              _buildCardTile('MRI Lumbar Spine', 'Study UID: 1.2.840.113619.2.55 • 180 Images', Icons.camera_alt, color: Colors.teal),
            ],
          ),

          // 6. Medication History
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildSectionHeader('Active & Past Prescription Regimens', Icons.medication),
              _buildCardTile('Amlodipine 5mg', 'Prescribed Once Daily • Active', Icons.medication, color: Colors.green),
              _buildCardTile('Lisinopril 10mg', 'Discontinued due to Dry Cough Side Effect', Icons.remove_circle, color: Colors.grey),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 4),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF005AC4), size: 20),
          const SizedBox(width: 8),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF005AC4))),
        ],
      ),
    );
  }

  Widget _buildCardTile(String title, String subtitle, IconData icon, {Color color = const Color(0xFF005AC4)}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6, offset: const Offset(0, 3))],
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 2),
                Text(subtitle, style: const TextStyle(color: Colors.black87, fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
