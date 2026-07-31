import 'package:flutter/material.dart';

class AdminPopulationSimulationScreen extends StatelessWidget {
  const AdminPopulationSimulationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111827),
      appBar: AppBar(
        title: const Text('Digital Twin Population Simulation Engine'),
        backgroundColor: const Color(0xFF1F2937),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(child: _buildSimKpi('Simulated Cohort', '48,500', 'Digital Twins', Icons.groups, Colors.blue)),
              const SizedBox(width: 12),
              Expanded(child: _buildSimKpi('Readmission Impact', '-34.0%', 'Reduction Projected', Icons.trending_down, Colors.green)),
              const SizedBox(width: 12),
              Expanded(child: _buildSimKpi('Complication Delay', '+4.8 Yrs', 'Delay in Onset', Icons.access_time, Colors.teal)),
              const SizedBox(width: 12),
              Expanded(child: _buildSimKpi('Annual Cost Savings', '₹1.42 Cr', 'System-Wide', Icons.savings, Colors.orange)),
            ],
          ),
          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFF1F2937), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white10)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('AI Simulation Scenario: Multi-Cohort Digital Twin Intervention', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 12),
                const Text('Simulating proactive lifestyle & wearable monitoring intervention across 48,500 enrolled population twins.', style: TextStyle(color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                  child: const Text('Executive Finding: Proactive digital twin alerts project a 34% drop in emergency 30-day readmissions and ₹1.42 Crore annual operational healthcare cost savings.', style: TextStyle(color: Colors.greenAccent, fontSize: 11)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSimKpi(String title, String value, String sub, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: const Color(0xFF1F2937), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Icon(icon, color: color, size: 20), Text(sub, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold))]),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
          Text(title, style: const TextStyle(color: Colors.white54, fontSize: 11)),
        ],
      ),
    );
  }
}
