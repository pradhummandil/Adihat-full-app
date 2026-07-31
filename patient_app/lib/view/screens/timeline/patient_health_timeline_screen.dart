import 'package:flutter/material.dart';
import 'package:adihat_shared_package/shared_package.dart';

class PatientHealthTimelineScreen extends StatefulWidget {
  final String patientId;

  const PatientHealthTimelineScreen({
    Key? key,
    this.patientId = 'PADHE35100',
  }) : super(key: key);

  @override
  State<PatientHealthTimelineScreen> createState() => _PatientHealthTimelineScreenState();
}

class _PatientHealthTimelineScreenState extends State<PatientHealthTimelineScreen> {
  final Map<String, List<Map<String, dynamic>>> _groupedTimeline = {
    'Today': [
      {
        'category': 'Doctor Visits',
        'title': 'Consultation with Dr. John Doe (Cardiology)',
        'subtitle': 'Follow-up consultation • Prescription issued',
        'time': '10:30 AM',
        'icon': Icons.medical_services,
        'color': const Color(0xFF16833D),
      },
      {
        'category': 'AI Summaries',
        'title': 'AI Health Synthesis Update',
        'subtitle': 'BP parameters stable. Low adherence risk score.',
        'time': '09:15 AM',
        'icon': Icons.auto_awesome,
        'color': Colors.purple,
      },
    ],
    'Yesterday': [
      {
        'category': 'Lab Reports',
        'title': 'Diagnostic Blood Test (HbA1c & Lipid Profile)',
        'subtitle': 'Result: 6.4% HbA1c • Verified by Pathologist',
        'time': '04:20 PM',
        'icon': Icons.science,
        'color': Colors.blue,
      },
      {
        'category': 'Medicines',
        'title': 'Prescription Refill at ADIHAT Pharmacy',
        'subtitle': 'Amlodipine 5mg (30 Days Supply)',
        'time': '11:00 AM',
        'icon': Icons.medication,
        'color': Colors.teal,
      },
    ],
    'Last Week': [
      {
        'category': 'Vaccinations',
        'title': 'COVID-19 mRNA Booster Dose',
        'subtitle': 'Administered at City Super Specialty Hospital',
        'time': '3 days ago',
        'icon': Icons.vaccines,
        'color': Colors.green,
      },
      {
        'category': 'Prescriptions',
        'title': 'Prescription #RX-9821 Issued',
        'subtitle': 'Dr. Sarah Jenkins • Cardiology Ward',
        'time': '5 days ago',
        'icon': Icons.description,
        'color': Colors.indigo,
      },
    ],
    'Last Month': [
      {
        'category': 'Surgeries',
        'title': 'Laparoscopic Appendectomy Surgery',
        'subtitle': 'Surgical Team: Dr. Robert Vance • Successful',
        'time': '2 weeks ago',
        'icon': Icons.healing,
        'color': Colors.orange,
      },
      {
        'category': 'Hospital Admissions',
        'title': 'Inpatient Ward Admission Discharge',
        'subtitle': 'Room B-104 • Admitted 3 Days',
        'time': '3 weeks ago',
        'icon': Icons.local_hospital,
        'color': Colors.deepOrange,
      },
    ],
    'Older': [
      {
        'category': 'Ambulance History',
        'title': 'SOS Emergency Ambulance Dispatch',
        'subtitle': 'Unit AMB-04 • Dispatched to Residence',
        'time': '2 months ago',
        'icon': Icons.airport_shuttle,
        'color': Colors.red,
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Health Timeline (${widget.patientId})'),
        backgroundColor: const Color(0xFF16833D),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: _groupedTimeline.entries.map((group) {
          final groupTitle = group.key;
          final events = group.value;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Group Header Badge (Today, Yesterday, Last Week, etc.)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF16833D).withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    groupTitle,
                    style: const TextStyle(
                      color: Color(0xFF16833D),
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),

              // Event Cards inside this Time Group
              ...events.map((event) => _buildTimelineItem(event)).toList(),
              const SizedBox(height: 12),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTimelineItem(Map<String, dynamic> event) {
    final color = event['color'] as Color;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.25)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6, offset: const Offset(0, 3)),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: color.withOpacity(0.12),
            child: Icon(event['icon'] as IconData, color: color, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                      child: Text(event['category'] as String, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 10)),
                    ),
                    Text(event['time'] as String, style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
                  ],
                ),
                const SizedBox(height: 6),
                Text(event['title'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 2),
                Text(event['subtitle'] as String, style: const TextStyle(color: Colors.black87, fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
