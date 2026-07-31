import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../../../utils/functions_uses.dart';

class PatientLabCenter extends StatelessWidget {
  final String patientId;

  const PatientLabCenter({Key? key, required this.patientId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.95;

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('laboratory_reports')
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
              'No diagnostic lab reports available.',
              style: style_(fontSize: 13, color: Colors.grey.shade700),
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Diagnostic Lab Reports & AI Interpretations',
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
                final report = docs[i].data() as Map<String, dynamic>;
                final dept = report['department'] ?? 'General Lab';
                final isCritical = report['hasCriticalValues'] ?? false;
                final aiSummary = report['aiSummary'] ?? 'Normal parameters.';

                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isCritical ? const Color(0xffFFF0F0) : Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: isCritical
                          ? Colors.red.shade400
                          : const Color(0xFF16833D),
                      width: 1.2,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '$dept Report',
                            style: style_(
                              fontSize: width * 0.038,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF005014),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: isCritical
                                  ? Colors.red.shade700
                                  : const Color(0xFF16833D),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              isCritical ? 'Critical Flag' : 'Validated ✓',
                              style: style_(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'AI Explanation: $aiSummary',
                        style: style_(
                          fontSize: width * 0.03,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade800,
                        ),
                      ),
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
