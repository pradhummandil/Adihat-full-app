import 'package:flutter/material.dart';

class DashboardAnalyticsWidget extends StatelessWidget {
  const DashboardAnalyticsWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xffA1D8FF), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff005AC4).withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Doctor's Daily Performance & Analytics",
            style: TextStyle(
              fontSize: width * 0.04,
              fontWeight: FontWeight.bold,
              color: const Color(0xff005AC4),
            ),
          ),
          const SizedBox(height: 12),
          // CustomPainter Line Chart
          SizedBox(
            height: 90,
            width: double.infinity,
            child: CustomPaint(
              painter: DoctorAnalyticsPainter(),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStat('Today Patients', '18', const Color(0xff005AC4)),
              _buildStat('Avg Time', '8.5 min', Colors.green.shade700),
              _buildStat('Emergency', '2 Cases', Colors.red.shade700),
              _buildStat('Follow-ups', '6 Patients', Colors.orange.shade800),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String label, String val, Color color) {
    return Column(
      children: [
        Text(val,
            style: TextStyle(
                fontSize: 13, fontWeight: FontWeight.bold, color: color)),
        Text(label,
            style: TextStyle(fontSize: 10, color: Colors.grey.shade600)),
      ],
    );
  }
}

class DoctorAnalyticsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final width = size.width;
    final height = size.height;

    final linePaint = Paint()
      ..color = const Color(0xff005AC4)
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    final points = [
      Offset(0, height * 0.7),
      Offset(width * 0.25, height * 0.4),
      Offset(width * 0.5, height * 0.2),
      Offset(width * 0.75, height * 0.5),
      Offset(width, height * 0.15),
    ];

    path.moveTo(points[0].dx, points[0].dy);
    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }
    canvas.drawPath(path, linePaint);

    final dotPaint = Paint()..color = const Color(0xff005AC4);
    for (var p in points) {
      canvas.drawCircle(p, 3.5, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
