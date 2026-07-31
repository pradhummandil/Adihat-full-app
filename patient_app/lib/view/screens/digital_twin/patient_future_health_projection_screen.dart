import 'package:flutter/material.dart';

class PatientFutureHealthProjectionScreen extends StatelessWidget {
  final String patientId;

  const PatientFutureHealthProjectionScreen({
    Key? key,
    this.patientId = 'PADHE35100',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Digital Twin 6-Month Projection ($patientId)'),
        backgroundColor: const Color(0xFF16833D),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Twin Avatar Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF16833D), Color(0xFF0F5A29)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: const Color(0xFF16833D).withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))],
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('DIGITAL TWIN SIMULATOR', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                    Icon(Icons.smart_toy, color: Colors.white),
                  ],
                ),
                SizedBox(height: 16),
                Text('Current Composite Health Score: 88 / 100', style: TextStyle(color: Colors.white, fontSize: 14)),
                SizedBox(height: 4),
                Text('Simulated 180-Day Health Score: 93.2 / 100 (+5.2 Improvement)', style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 15)),
              ],
            ),
          ),
          const SizedBox(height: 20),

          const Text('Predicted 6-Month Biometric Trajectories', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),

          _buildTrendCard('Disease Progression Trajectory', 'STABLE_REVERSAL', 'Type 2 Diabetes & BP parameters improving over 180 days.', Colors.green),
          _buildTrendCard('Predicted Medication Adherence', '94% Compliance', 'High adherence projected with automated refill reminders.', const Color(0xFF16833D)),
          _buildTrendCard('Blood Sugar Trajectory', '98 mg/dL ➔ 92.5 mg/dL', 'Fasting glucose stabilizing in normal range.', Colors.teal),
          _buildTrendCard('Blood Pressure Trajectory', '122/81 ➔ 118/78 mmHg', 'Systolic pressure decreasing to optimal baseline.', Colors.blue),
          _buildTrendCard('Mental Wellness Score', '82 / 100 ➔ 90 / 100', 'Stress index decreasing with mindfulness sessions.', Colors.purple),
        ],
      ),
    );
  }

  Widget _buildTrendCard(String title, String status, String description, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.3)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6, offset: const Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              Text(status, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 4),
          Text(description, style: const TextStyle(color: Colors.black87, fontSize: 11)),
        ],
      ),
    );
  }
}
