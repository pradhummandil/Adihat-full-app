import 'dart:math';
import 'package:flutter/material.dart';

class HealthScoreRingPainter extends CustomPainter {
  final double scoreProgress; // 0.0 to 1.0
  final Color primaryColor;

  HealthScoreRingPainter({
    required this.scoreProgress,
    this.primaryColor = const Color(0xFF16833D),
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width / 2, size.height / 2) - 10;

    // Track Paint
    final trackPaint = Paint()
      ..color = primaryColor.withOpacity(0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;

    // Arc Progress Paint
    final progressPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    final sweepAngle = 2 * pi * scoreProgress;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant HealthScoreRingPainter oldDelegate) =>
      oldDelegate.scoreProgress != scoreProgress;
}

class PatientPersonalHealthDashboardScreen extends StatefulWidget {
  const PatientPersonalHealthDashboardScreen({Key? key}) : super(key: key);

  @override
  State<PatientPersonalHealthDashboardScreen> createState() => _PatientPersonalHealthDashboardScreenState();
}

class _PatientPersonalHealthDashboardScreenState extends State<PatientPersonalHealthDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Health Executive Dashboard'),
        backgroundColor: const Color(0xFF16833D),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Central Health Score CustomPainter Ring Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFF16833D).withOpacity(0.2)),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4)),
              ],
            ),
            child: Row(
              children: [
                // CustomPainter Radial Ring
                SizedBox(
                  width: 100,
                  height: 100,
                  child: CustomPaint(
                    painter: HealthScoreRingPainter(scoreProgress: 0.88),
                    child: const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('88', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: Color(0xFF16833D))),
                          Text('SCORE', style: TextStyle(fontSize: 9, color: Colors.grey, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 20),

                // Health Summary Attributes
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Optimal Health Status', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF16833D))),
                      SizedBox(height: 4),
                      Text('AI Composite Score evaluated from vitals, Bluetooth hardware & wearable data streams.', style: TextStyle(fontSize: 11, color: Colors.black87)),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.shield_outlined, color: Colors.green, size: 14),
                          SizedBox(width: 4),
                          Text('AI Cardiovascular Risk: 0.08 (LOW)', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.green)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Vitals Grid (BMI, BP, Sugar, Heart Rate, Steps, Sleep, Calories, Water, Medicine Adherence)
          const Text('Realtime Vitals & Biometric Telemetry', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(child: _buildMetricTile('BMI', '23.6', 'Normal Range', Icons.monitor_weight, const Color(0xFF16833D))),
              const SizedBox(width: 12),
              Expanded(child: _buildMetricTile('Blood Pressure', '122/81', 'mmHg (Systolic)', Icons.favorite, Colors.red)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _buildMetricTile('Blood Sugar', '98 mg/dL', 'Fasting Normal', Icons.water_drop, Colors.orange)),
              const SizedBox(width: 12),
              Expanded(child: _buildMetricTile('Heart Rate', '74 bpm', 'Resting Pulse', Icons.monitor_heart, Colors.purple)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _buildMetricTile('Daily Steps', '7,420', '74% Daily Goal', Icons.directions_walk, Colors.blue)),
              const SizedBox(width: 12),
              Expanded(child: _buildMetricTile('Sleep', '7.5 hrs', 'Restful REM', Icons.bedtime, Colors.indigo)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _buildMetricTile('Active Calories', '2,140 kcal', 'Burned Today', Icons.local_fire_department, Colors.deepOrange)),
              const SizedBox(width: 12),
              Expanded(child: _buildMetricTile('Water Intake', '2.5 L', '80% Hydration', Icons.local_drink, Colors.teal)),
            ],
          ),
          const SizedBox(height: 16),

          // Medicine Adherence & Appointments Row
          _buildSummaryCard('Medicine Adherence Rate', '95% Prescription Compliance', '30 Days Supply Active • 0 Missed Doses', Icons.medication, Colors.green),
          const SizedBox(height: 12),
          _buildSummaryCard('Upcoming Appointment', 'Dr. John Doe (Cardiology)', 'Today at 10:30 AM • Video Consultation', Icons.calendar_month, const Color(0xFF16833D)),
        ],
      ),
    );
  }

  Widget _buildMetricTile(String title, String value, String sub, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.25)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6, offset: const Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Icon(icon, color: color, size: 20), Text(sub, style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.bold))]),
          const SizedBox(height: 6),
          Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: color)),
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(String title, String subtitle, String detail, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.25)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6, offset: const Offset(0, 3))],
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                Text(subtitle, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
                Text(detail, style: const TextStyle(color: Colors.grey, fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
