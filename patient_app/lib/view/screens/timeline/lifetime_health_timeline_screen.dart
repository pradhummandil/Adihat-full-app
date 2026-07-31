import 'package:flutter/material.dart';

class LifetimeHealthTimelineScreen extends StatefulWidget {
  const LifetimeHealthTimelineScreen({Key? key}) : super(key: key);

  @override
  State<LifetimeHealthTimelineScreen> createState() => _LifetimeHealthTimelineScreenState();
}

class _LifetimeHealthTimelineScreenState extends State<LifetimeHealthTimelineScreen> {
  final List<Map<String, dynamic>> _timelineEvents = [
    {
      'category': 'Telemedicine',
      'title': 'Video Consultation with Dr. John Doe',
      'subtitle': 'Cardiology Follow-up • Duration 12:45',
      'date': 'Today 10:30 AM',
      'icon': Icons.video_call,
      'color': const Color(0xFF16833D),
    },
    {
      'category': 'Bluetooth Devices',
      'title': 'Omron BP Monitor Reading',
      'subtitle': 'BP: 122/81 mmHg • Pulse 74 bpm',
      'date': 'Today 09:15 AM',
      'icon': Icons.bluetooth_connected,
      'color': Colors.blue,
    },
    {
      'category': 'Wearable Data',
      'title': 'Apple Watch Daily Health Vitals',
      'subtitle': '7,420 steps • 7.5 hrs sleep • 98% SpO2',
      'date': 'Yesterday',
      'icon': Icons.watch,
      'color': Colors.orange,
    },
    {
      'category': 'Lab Reports',
      'title': 'Diagnostic Blood Test (HbA1c)',
      'subtitle': 'Result: 6.4% • Critical Flag (Borderline)',
      'date': '3 days ago',
      'icon': Icons.science,
      'color': Colors.purple,
    },
    {
      'category': 'Medicines',
      'title': 'Prescription Refilled: Amlodipine 5mg',
      'subtitle': '30 Days Supply • Refilled at ADIHAT Pharmacy',
      'date': '5 days ago',
      'icon': Icons.medication,
      'color': Colors.teal,
    },
    {
      'category': 'Vaccinations',
      'title': 'COVID-19 mRNA Booster Dose',
      'subtitle': 'Administered at City General Hospital',
      'date': '2 weeks ago',
      'icon': Icons.vaccines,
      'color': Colors.green,
    },
    {
      'category': 'Imaging',
      'title': 'Chest CT Scan (PACS Study)',
      'subtitle': 'Study UID: 1.2.840.113619.2.55 • Normal',
      'date': '1 month ago',
      'icon': Icons.camera_alt,
      'color': Colors.indigo,
    },
    {
      'category': 'Hospital Admissions',
      'title': 'Inpatient Admission Discharge',
      'subtitle': 'Ward B-104 • Treated for Acute Gastritis',
      'date': '3 months ago',
      'icon': Icons.local_hospital,
      'color': Colors.deepOrange,
    },
    {
      'category': 'Emergency',
      'title': 'SOS Emergency Ambulance Request',
      'subtitle': 'Dispatched Unit AMB-04 • Resolved',
      'date': '6 months ago',
      'icon': Icons.warning,
      'color': Colors.red,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lifetime Health Timeline'),
        backgroundColor: const Color(0xFF16833D),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _timelineEvents.length,
        itemBuilder: (context, index) {
          final event = _timelineEvents[index];
          final isLast = index == _timelineEvents.length - 1;

          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Timeline Connector Axis
                Column(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: (event['color'] as Color).withOpacity(0.15),
                      child: Icon(event['icon'] as IconData, color: event['color'] as Color, size: 18),
                    ),
                    if (!isLast)
                      Expanded(
                        child: Container(
                          width: 2,
                          color: const Color(0xFF16833D).withOpacity(0.2),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 14),

                // Event Card Content
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: (event['color'] as Color).withOpacity(0.25)),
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
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(color: (event['color'] as Color).withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                              child: Text(event['category'] as String, style: TextStyle(color: event['color'] as Color, fontSize: 10, fontWeight: FontWeight.bold)),
                            ),
                            Text(event['date'] as String, style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(event['title'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        const SizedBox(height: 4),
                        Text(event['subtitle'] as String, style: const TextStyle(color: Colors.black87, fontSize: 12)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
