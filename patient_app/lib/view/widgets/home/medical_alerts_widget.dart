import 'package:flutter/material.dart';
import '../../../utils/functions_uses.dart';

class MedicalAlertsWidget extends StatelessWidget {
  const MedicalAlertsWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.95;

    final List<Map<String, dynamic>> alerts = [
      {
        'title': 'Low Pill Stock Warning',
        'desc': 'Metformin 500mg has only 3 days of supply remaining.',
        'level': 'Warning',
        'color': Colors.orange.shade800,
        'bgColor': const Color(0xFFFFF3E0),
        'icon': Icons.inventory_2_rounded,
      },
      {
        'title': 'Refill Due Soon',
        'desc': 'Cardiology prescription refill is scheduled for tomorrow.',
        'level': 'Refill',
        'color': const Color(0xFF16833D),
        'bgColor': const Color(0xFFE8FAE7),
        'icon': Icons.local_pharmacy_rounded,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: alerts.map((alert) {
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: alert['bgColor'] as Color,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: (alert['color'] as Color).withOpacity(0.4),
              width: 1.2,
            ),
          ),
          child: Row(
            children: [
              Icon(alert['icon'] as IconData,
                  color: alert['color'] as Color, size: 22),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      alert['title'],
                      style: style_(
                        fontSize: width * 0.035,
                        fontWeight: FontWeight.bold,
                        color: alert['color'] as Color,
                      ),
                    ),
                    Text(
                      alert['desc'],
                      style: style_(
                        fontSize: width * 0.029,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade800,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
