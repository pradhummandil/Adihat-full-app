import 'package:flutter/material.dart';
import '../../../utils/functions_uses.dart';

class ConnectedEcosystemWidget extends StatelessWidget {
  const ConnectedEcosystemWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.95;

    final List<Map<String, dynamic>> ecosystem = [
      {'name': 'Doctor', 'icon': Icons.medical_services_rounded, 'online': true},
      {'name': 'Hospital', 'icon': Icons.local_hospital_rounded, 'online': true},
      {'name': 'Pharmacy', 'icon': Icons.local_pharmacy_rounded, 'online': true},
      {'name': 'Laboratory', 'icon': Icons.science_rounded, 'online': true},
      {'name': 'Emergency', 'icon': Icons.warning_amber_rounded, 'online': true},
      {'name': 'AI Assist', 'icon': Icons.auto_awesome_rounded, 'online': true},
      {'name': 'Wearables', 'icon': Icons.watch_rounded, 'online': true},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: const BoxDecoration(
            border: Border(
              left: BorderSide(color: Color(0xFF16833D), width: 4),
            ),
          ),
          padding: const EdgeInsets.only(left: 8),
          child: Text(
            "Connected Healthcare Ecosystem",
            style: style_(
              fontSize: width * 0.048,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF005014),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: ecosystem.map((item) {
              return Container(
                margin: const EdgeInsets.only(right: 10),
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: const Color(0xFFC2E96A), width: 1.2),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF16833D).withOpacity(0.06),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Stack(
                      children: [
                        Icon(item['icon'] as IconData,
                            color: const Color(0xFF16833D), size: 20),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: Color(0xFF16833D),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['name'],
                          style: style_(
                            fontSize: width * 0.031,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF005014),
                          ),
                        ),
                        Text(
                          'Connected',
                          style: style_(
                            fontSize: width * 0.024,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF16833D),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
