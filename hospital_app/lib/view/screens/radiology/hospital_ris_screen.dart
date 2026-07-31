import 'package:flutter/material.dart';

class HospitalRisScreen extends StatefulWidget {
  const HospitalRisScreen({Key? key}) : super(key: key);

  @override
  State<HospitalRisScreen> createState() => _HospitalRisScreenState();
}

class _HospitalRisScreenState extends State<HospitalRisScreen> {
  final List<Map<String, dynamic>> _imagingOrders = [
    {
      'orderId': 'ORD-901',
      'patientName': 'Prashant Pradhan',
      'patientId': 'PADHE35100',
      'modality': 'CT',
      'procedure': 'CT Thorax / Chest HRCT',
      'priority': 'STAT Urgent',
      'assignedRadiologist': 'Dr. Sarah Jenkins',
      'status': 'Completed',
      'tatMinutes': 42,
      'isCritical': false,
    },
    {
      'orderId': 'ORD-902',
      'patientName': 'Aarav Sharma',
      'patientId': 'PADH78102',
      'modality': 'MRI',
      'procedure': 'MRI Brain + Contrast',
      'priority': 'Routine',
      'assignedRadiologist': 'Dr. Michael Chang',
      'status': 'In Progress',
      'tatMinutes': 18,
      'isCritical': false,
    },
    {
      'orderId': 'ORD-903',
      'patientName': 'Priya Patel',
      'patientId': 'PADH99214',
      'modality': 'X-Ray',
      'procedure': 'Chest X-Ray PA View',
      'priority': 'EMERGENCY',
      'assignedRadiologist': 'Dr. Sarah Jenkins',
      'status': 'Report Pending Approval',
      'tatMinutes': 12,
      'isCritical': true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Radiology Information System (RIS)'),
        backgroundColor: const Color(0xFF0A2540),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // RIS Metrics Bar
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF0A2540).withOpacity(0.08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF0A2540).withOpacity(0.2)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildMetricItem('Active Orders', '18', Icons.assignment),
                _buildMetricItem('Avg TAT', '28 mins', Icons.timer),
                _buildMetricItem('Critical Alerts', '1', Icons.warning, color: Colors.red),
                _buildMetricItem('Pending Approval', '4', Icons.rule, color: Colors.orange),
              ],
            ),
          ),
          const SizedBox(height: 20),

          const Text('Imaging Worklist & Scheduling Queue', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),

          ..._imagingOrders.map((order) => _buildOrderCard(order)).toList(),
        ],
      ),
    );
  }

  Widget _buildMetricItem(String label, String value, IconData icon, {Color color = const Color(0xFF0A2540)}) {
    return Column(
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: color)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10)),
      ],
    );
  }

  Widget _buildOrderCard(Map<String, dynamic> order) {
    final isEmergency = order['priority'] == 'EMERGENCY' || order['isCritical'] == true;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isEmergency ? Colors.red.withOpacity(0.04) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isEmergency ? Colors.red : Colors.grey.shade300, width: isEmergency ? 1.5 : 1),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6, offset: const Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(color: const Color(0xFF0A2540).withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                    child: Text(order['modality'] as String, style: const TextStyle(color: Color(0xFF0A2540), fontWeight: FontWeight.bold, fontSize: 11)),
                  ),
                  const SizedBox(width: 8),
                  Text('Order #${order['orderId']}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: isEmergency ? Colors.red.withOpacity(0.12) : Colors.grey.shade200, borderRadius: BorderRadius.circular(6)),
                child: Text(
                  order['priority'] as String,
                  style: TextStyle(color: isEmergency ? Colors.red : Colors.grey.shade800, fontWeight: FontWeight.bold, fontSize: 10),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text('${order['patientName']} (${order['patientId']})', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 2),
          Text('Procedure: ${order['procedure']}', style: TextStyle(color: Colors.grey.shade700, fontSize: 12)),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Assigned: ${order['assignedRadiologist']}', style: const TextStyle(fontSize: 11, color: Colors.black87)),
              Text('TAT: ${order['tatMinutes']} mins', style: const TextStyle(fontSize: 11, color: Color(0xFF0A2540), fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 10),

          // Actions Row
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF0A2540),
                    side: const BorderSide(color: Color(0xFF0A2540)),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                  ),
                  onPressed: () {},
                  child: const Text('Reassign Radiologist', style: TextStyle(fontSize: 11)),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0A2540),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                  ),
                  onPressed: () {},
                  child: const Text('Approve Report', style: TextStyle(fontSize: 11)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
