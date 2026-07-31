import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/functions_uses.dart';
import '../../../viewmodels/data_controller.dart';

class PatientPrescriptionCenter extends StatelessWidget {
  final String patientId;

  const PatientPrescriptionCenter({
    Key? key,
    required this.patientId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.95;
    final Datacontroller data = Get.find<Datacontroller>();

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('prescriptions')
          .where('patientId', isEqualTo: patientId)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF16833D)),
          );
        }

        final docs = snapshot.data?.docs ?? [];

        if (docs.isEmpty) {
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFC2E96A)),
            ),
            child: Text(
              'No new digital prescriptions from your doctor.',
              style: style_(fontSize: 13, color: Colors.grey.shade700),
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Doctor Digital Prescriptions',
              style: style_(
                fontSize: width * 0.042,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF005014),
              ),
            ),
            const SizedBox(height: 10),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: docs.length,
              separatorBuilder: (ctx, i) => const SizedBox(height: 10),
              itemBuilder: (ctx, i) {
                final rxData = docs[i].data() as Map<String, dynamic>;
                final doctorName = rxData['doctorName'] ?? 'Dr. John';
                final medicines = List.from(rxData['medicines'] ?? []);

                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8FAE7),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: const Color(0xFF16833D), width: 1.2),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF16833D).withOpacity(0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Prescribed by $doctorName',
                            style: style_(
                              fontSize: width * 0.038,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF005014),
                            ),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF16833D),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                            ),
                            onPressed: () {
                              data.addActivity(
                                  'Prescription synced to tracker 💊',
                                  'medicine',
                                  Icons.medication_rounded,
                                  const Color(0xFF16833D));
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                      'Prescription synced to Medicine Tracker! 💊'),
                                  backgroundColor: Color(0xFF16833D),
                                ),
                              );
                            },
                            child: Text(
                              'Sync to Tracker',
                              style: style_(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ...medicines.map((m) {
                        final name = m['medicineName'] ?? 'Medicine';
                        final dosage = m['dosage'] ?? '500mg';
                        final inst = m['instructions'] ?? 'Take after meal';
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Text(
                            '• $name — $dosage ($inst)',
                            style: style_(
                              fontSize: width * 0.03,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF005014),
                            ),
                          ),
                        );
                      }).toList(),
                    ],
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
