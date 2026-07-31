import 'package:flutter/material.dart';

class DoctorProjectedHealthGraphScreen extends StatelessWidget {
  final String patientId;

  const DoctorProjectedHealthGraphScreen({
    Key? key,
    this.patientId = 'PADHE35100',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Clinical Digital Twin Graph ($patientId)'),
        backgroundColor: const Color(0xFF005AC4),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF005AC4).withOpacity(0.08),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFF005AC4).withOpacity(0.2)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('AI Digital Twin Health Simulation Graph', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF005AC4))),
                SizedBox(height: 4),
                Text('Simulates clinical trajectory assuming current Amlodipine 5mg regimen and 94% medication adherence.', style: TextStyle(fontSize: 12, color: Colors.black87)),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Graph Visualization Representation
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade300)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('6-Month Projected Blood Sugar (mg/dL)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                const SizedBox(height: 12),
                _buildGraphBar('Month 1', 98.0, Colors.blue),
                _buildGraphBar('Month 2', 96.5, Colors.blue),
                _buildGraphBar('Month 3', 95.0, Colors.teal),
                _buildGraphBar('Month 4', 94.2, Colors.teal),
                _buildGraphBar('Month 5', 93.8, Colors.green),
                _buildGraphBar('Month 6', 92.5, Colors.green),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGraphBar(String month, double val, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(width: 60, child: Text(month, style: const TextStyle(fontSize: 11, color: Colors.grey))),
          Expanded(
            child: LinearProgressIndicator(
              value: val / 120,
              backgroundColor: Colors.grey.shade200,
              color: color,
              minHeight: 8,
            ),
          ),
          const SizedBox(width: 10),
          Text('${val.toStringAsFixed(1)} mg/dL', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: color)),
        ],
      ),
    );
  }
}
