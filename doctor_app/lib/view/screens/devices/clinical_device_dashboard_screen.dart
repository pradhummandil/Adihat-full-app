import 'package:flutter/material.dart';

class ClinicalDeviceDashboardScreen extends StatelessWidget {
  final String patientId;

  const ClinicalDeviceDashboardScreen({
    Key? key,
    this.patientId = 'PADHE35100',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Clinical Device Vitals ($patientId)'),
        backgroundColor: const Color(0xFF005AC4),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Alert Header
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.08),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.red.withOpacity(0.3)),
            ),
            child: const Row(
              children: [
                Icon(Icons.warning_amber_rounded, color: Colors.red, size: 24),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Attention: 2 Abnormal Vitals Detected', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 13)),
                      Text('Resting Heart Rate and FEV1/FVC ratio require clinical review.', style: TextStyle(color: Colors.black87, fontSize: 11)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          const Text('Bluetooth Medical Hardware Vitals', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),

          // Vitals Grid Cards
          Row(
            children: [
              Expanded(child: _buildVitalCard('Blood Pressure', '135/88 mmHg', 'Stage 1 HTN', Icons.favorite, Colors.red, isAbnormal: true)),
              const SizedBox(width: 12),
              Expanded(child: _buildVitalCard('Blood Glucose', '104 mg/dL', 'Fasting Normal', Icons.opacity, Colors.purple)),
            ],
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(child: _buildVitalCard('Blood Oxygen', '98% SpO2', 'Optimal', Icons.water_drop, Colors.blue)),
              const SizedBox(width: 12),
              Expanded(child: _buildVitalCard('Body Temp', '37.1 °C', 'Afebrile', Icons.thermostat, Colors.orange)),
            ],
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(child: _buildVitalCard('Weight / BMI', '72.5 kg (23.5)', 'Normal BMI', Icons.monitor_weight, Colors.green)),
              const SizedBox(width: 12),
              Expanded(child: _buildVitalCard('Spirometry FEV1', '2.1 L (68%)', 'Obstructive', Icons.air, Colors.deepOrange, isAbnormal: true)),
            ],
          ),
          const SizedBox(height: 18),

          const Text('12-Lead ECG Waveform Summary', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 10),

          // ECG Summary Container
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF005AC4).withOpacity(0.06),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFF005AC4).withOpacity(0.2)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Rhythm: Normal Sinus Rhythm', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF005AC4))),
                    Text('HR: 72 bpm', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF005AC4))),
                  ],
                ),
                SizedBox(height: 6),
                Text('QRS Duration: 88ms • QT/QTc: 390/412ms • PR Interval: 154ms', style: TextStyle(fontSize: 11, color: Colors.black87)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVitalCard(String title, String value, String status, IconData icon, Color color, {bool isAbnormal = false}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isAbnormal ? color.withOpacity(0.06) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isAbnormal ? color : Colors.grey.shade300, width: isAbnormal ? 1.5 : 1),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6, offset: const Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 6),
              Expanded(child: Text(title, style: const TextStyle(fontSize: 11, color: Colors.grey), overflow: TextOverflow.ellipsis)),
            ],
          ),
          const SizedBox(height: 6),
          Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: isAbnormal ? color : Colors.black87)),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
            child: Text(status, style: TextStyle(fontSize: 9, color: color, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
