import 'package:flutter/material.dart';

class PatientTimelineWidget extends StatelessWidget {
  const PatientTimelineWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    final events = [
      {
        'title': 'Consultation & Prescription Issued',
        'subtitle': 'Dr. John • Primary Hypertension Checkup',
        'time': 'Today, 10:45 AM',
        'type': 'visit',
        'color': const Color(0xff005AC4),
      },
      {
        'title': 'Vitals Recorded',
        'subtitle': 'BP 120/80 mmHg • Pulse 72 BPM • BMI 23.4',
        'time': 'Today, 10:30 AM',
        'type': 'vitals',
        'color': Colors.green.shade700,
      },
      {
        'title': 'Lab Report Uploaded',
        'subtitle': 'Lipid Profile & HbA1c Results • Normal',
        'time': 'Yesterday',
        'type': 'report',
        'color': Colors.purple.shade700,
      },
      {
        'title': 'AI Clinical Summary Generated',
        'subtitle': 'Overall health stable, adherence high at 92%.',
        'time': '3 Days Ago',
        'type': 'ai',
        'color': Colors.teal.shade700,
      },
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xffA1D8FF), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Patient Medical History Timeline',
            style: TextStyle(
              fontSize: width * 0.04,
              fontWeight: FontWeight.bold,
              color: const Color(0xff005AC4),
            ),
          ),
          const SizedBox(height: 12),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: events.length,
            separatorBuilder: (ctx, i) => const SizedBox(height: 12),
            itemBuilder: (ctx, i) {
              final ev = events[i];
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: (ev['color'] as Color).withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.history,
                      color: ev['color'] as Color,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              ev['title'].toString(),
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Color(0xff005AC4),
                              ),
                            ),
                            Text(
                              ev['time'].toString(),
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          ev['subtitle'].toString(),
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
