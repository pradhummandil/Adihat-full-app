import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PatientMedicalImagingScreen extends StatefulWidget {
  const PatientMedicalImagingScreen({Key? key}) : super(key: key);

  @override
  State<PatientMedicalImagingScreen> createState() => _PatientMedicalImagingScreenState();
}

class _PatientMedicalImagingScreenState extends State<PatientMedicalImagingScreen> {
  final List<Map<String, dynamic>> _imagingStudies = [
    {
      'studyId': 'IMG-101',
      'modality': 'CT',
      'title': 'CT Thorax / Chest Scan',
      'bodyPart': 'Chest / Lungs',
      'date': 'Oct 24, 2024',
      'radiologist': 'Dr. Sarah Jenkins, MD',
      'impression': 'Clear lung fields without focal consolidation. No pleural effusion.',
      'aiExplanation': 'Your CT scan shows healthy lung tissue without any signs of infection, fluid, or blockage.',
      'color': Colors.blue,
    },
    {
      'studyId': 'IMG-102',
      'modality': 'MRI',
      'title': 'MRI Lumbar Spine',
      'bodyPart': 'Lower Back / Spine',
      'date': 'Aug 12, 2024',
      'radiologist': 'Dr. Robert Vance, MD',
      'impression': 'Mild L4-L5 disc protrusion without spinal cord compression.',
      'aiExplanation': 'There is a minor disc bulge in your lower back. No nerve compression or severe spinal issues found.',
      'color': Colors.purple,
    },
    {
      'studyId': 'IMG-103',
      'modality': 'X-Ray',
      'title': 'Digital Chest X-Ray PA View',
      'bodyPart': 'Chest / Ribs',
      'date': 'May 04, 2024',
      'radiologist': 'Dr. Sarah Jenkins, MD',
      'impression': 'Normal cardiomediastinal silhouette. Intact bony thorax.',
      'aiExplanation': 'Your chest X-ray shows normal heart size and intact ribs with clear airways.',
      'color': Colors.orange,
    },
    {
      'studyId': 'IMG-104',
      'modality': 'Ultrasound',
      'title': 'Abdominal Ultrasound',
      'bodyPart': 'Abdomen / Liver',
      'date': 'Jan 15, 2024',
      'radiologist': 'Dr. Michael Chang, MD',
      'impression': 'Normal liver echo texture. No gallstones or renal calculus.',
      'aiExplanation': 'Your abdominal scan shows healthy liver and kidney structures with no stones detected.',
      'color': Colors.teal,
    },
  ];

  void _downloadReport(String studyTitle) {
    Get.snackbar(
      'Report Downloaded',
      'PDF Radiology Report for $studyTitle saved to Downloads.',
      backgroundColor: const Color(0xFF16833D),
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Medical Imaging Center'),
        backgroundColor: const Color(0xFF16833D),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header Summary Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF16833D).withOpacity(0.08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF16833D).withOpacity(0.2)),
            ),
            child: const Row(
              children: [
                Icon(Icons.camera_alt, color: Color(0xFF16833D), size: 32),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('PACS Radiology Imaging Record', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                      SizedBox(height: 2),
                      Text('Instant access to X-Ray, CT, MRI & Ultrasound reports', style: TextStyle(color: Colors.black54, fontSize: 11)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          const Text('Imaging Studies Timeline', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),

          ..._imagingStudies.map((study) => _buildStudyCard(study)).toList(),
        ],
      ),
    );
  }

  Widget _buildStudyCard(Map<String, dynamic> study) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: (study['color'] as Color).withOpacity(0.25)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: (study['color'] as Color).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  study['modality'] as String,
                  style: TextStyle(color: study['color'] as Color, fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
              Text(study['date'] as String, style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
            ],
          ),
          const SizedBox(height: 10),
          Text(study['title'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 4),
          Text('Radiologist: ${study['radiologist']}', style: TextStyle(color: Colors.grey.shade700, fontSize: 11)),
          const SizedBox(height: 12),

          // AI Explanation Card
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF16833D).withOpacity(0.06),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF16833D).withOpacity(0.15)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.auto_awesome, color: Color(0xFF16833D), size: 14),
                    SizedBox(width: 6),
                    Text('Plain Language AI Explanation:', style: TextStyle(color: Color(0xFF16833D), fontWeight: FontWeight.bold, fontSize: 11)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(study['aiExplanation'] as String, style: const TextStyle(fontSize: 12, color: Colors.black87)),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Download Report Action Button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF16833D),
                side: const BorderSide(color: Color(0xFF16833D)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              icon: const Icon(Icons.download, size: 16),
              label: const Text('Download Radiology PDF Report'),
              onPressed: () => _downloadReport(study['title'] as String),
            ),
          ),
        ],
      ),
    );
  }
}
