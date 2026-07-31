import 'package:flutter/material.dart';

class WearableDashboardCard extends StatelessWidget {
  final VoidCallback? onConnectDevice;

  const WearableDashboardCard({Key? key, this.onConnectDevice}) : super(key: key);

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
        border: Border.all(color: const Color(0xFF16833D).withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.watch, color: Color(0xFF16833D)),
                  SizedBox(width: 8),
                  Text('Wearable Health Vitals', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF16833D).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.circle, color: Color(0xFF16833D), size: 8),
                    SizedBox(width: 4),
                    Text('Synced', style: TextStyle(color: Color(0xFF16833D), fontSize: 11, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Vitals Grid
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildVitalItem(Icons.directions_walk, '7,420', 'Steps', Colors.orange),
              _buildVitalItem(Icons.favorite, '72 bpm', 'Heart Rate', Colors.red),
              _buildVitalItem(Icons.bedtime, '7.5 hrs', 'Sleep', Colors.purple),
              _buildVitalItem(Icons.local_fire_department, '480 kcal', 'Calories', Colors.deepOrange),
              _buildVitalItem(Icons.water_drop, '98%', 'SpO2', Colors.blue),
            ],
          ),
          const SizedBox(height: 16),

          // Connect Device Button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF16833D),
                side: const BorderSide(color: Color(0xFF16833D)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              icon: const Icon(Icons.bluetooth_searching, size: 18),
              label: const Text('Connect Wearable Device'),
              onPressed: onConnectDevice ?? () {},
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVitalItem(IconData icon, String value, String label, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10)),
      ],
    );
  }
}
