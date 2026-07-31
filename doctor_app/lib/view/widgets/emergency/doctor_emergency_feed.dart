import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class DoctorEmergencyFeed extends StatelessWidget {
  final String patientId;

  const DoctorEmergencyFeed({Key? key, required this.patientId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('emergency_requests')
          .where('patientId', isEqualTo: patientId)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xff005AC4)),
          );
        }

        final docs = snapshot.data?.docs ?? [];

        if (docs.isEmpty) {
          return const SizedBox.shrink();
        }

        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xffFFF0F0),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.red.shade400, width: 1.2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.warning_amber_rounded, color: Colors.red, size: 20),
                  const SizedBox(width: 6),
                  Text(
                    'Incoming Emergency Ambulance Stream',
                    style: TextStyle(
                      fontSize: width * 0.038,
                      fontWeight: FontWeight.bold,
                      color: Colors.red.shade900,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              ...docs.map((doc) {
                final req = doc.data() as Map<String, dynamic>;
                final severity = req['severityLevel'] ?? 'Critical';
                final eta = req['estimatedEta'] ?? '6 mins';

                return Text(
                  '• Ambulance ${req['assignedFleetId']} ($severity) — ETA: $eta',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.red.shade800,
                  ),
                );
              }).toList(),
            ],
          ),
        );
      },
    );
  }
}
