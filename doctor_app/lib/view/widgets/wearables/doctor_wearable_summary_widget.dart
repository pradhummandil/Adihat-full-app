import 'package:flutter/material.dart';

class DoctorWearableSummaryWidget extends StatelessWidget {
  const DoctorWearableSummaryWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: const Color(0xFF005AC4).withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.monitor_heart, color: Color(0xFF005AC4)),
                  SizedBox(width: 8),
                  Text('Patient Wearable Vitals Summary', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.warning_amber_rounded, color: Colors.red, size: 14),
                    SizedBox(width: 4),
                    Text('1 Abnormal Flag', style: TextStyle(color: Colors.red, fontSize: 11, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Doctor Vitals Grid
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildDoctorVital('HR (Resting)', '108 bpm', 'Elevated', Colors.red),
              _buildDoctorVital('SpO2', '98%', 'Normal', Colors.blue),
              _buildDoctorVital('Sleep', '7.2 hrs', 'Optimal', Colors.purple),
              _buildDoctorVital('Steps', '6,840', 'Active', Colors.orange),
            ],
          ),
          const SizedBox(height: 16),

          // Clinical Summary Banner
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF005AC4).withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF005AC4).withOpacity(0.15)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('AI Clinical Vitals Interpretation:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFF005AC4))),
                SizedBox(height: 4),
                Text(
                  'Resting Heart Rate spiked to 108 bpm during evening hours. Blood oxygen levels remain stable at 98%. Recommend monitoring BP trend.',
                  style: TextStyle(fontSize: 12, color: Colors.black87),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDoctorVital(String title, String value, String status, Color color) {
    return Column(
      children: [
        Text(title, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        const SizedBox(height: 2),
        Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: color)),
        const SizedBox(height: 2),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(8)),
          child: Text(status, style: TextStyle(fontSize: 9, color: color, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }
}
