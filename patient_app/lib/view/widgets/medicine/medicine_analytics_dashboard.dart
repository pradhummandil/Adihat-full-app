import 'package:flutter/material.dart';
import '../../../utils/functions_uses.dart';

class MedicineAnalyticsDashboard extends StatefulWidget {
  const MedicineAnalyticsDashboard({Key? key}) : super(key: key);

  @override
  State<MedicineAnalyticsDashboard> createState() =>
      _MedicineAnalyticsDashboardState();
}

class _MedicineAnalyticsDashboardState
    extends State<MedicineAnalyticsDashboard> {
  int _selectedTimeframe = 1; // 0: Today, 1: 7 Days, 2: 30 Days, 3: 90 Days
  final List<String> _timeframes = ['Today', '7 Days', '30 Days', '90 Days'];

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.95;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(width * 0.045),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFC2E96A), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF16833D).withOpacity(0.08),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Adherence Analytics Engine',
                style: style_(
                  fontSize: width * 0.042,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF005014),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFF16833D).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '🔥 14-Day Streak',
                  style: style_(
                    fontSize: width * 0.027,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF16833D),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Timeframe selector
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(_timeframes.length, (index) {
              final isSel = _selectedTimeframe == index;
              return GestureDetector(
                onTap: () => setState(() => _selectedTimeframe = index),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: isSel
                        ? const Color(0xFF005014)
                        : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    _timeframes[index],
                    style: style_(
                      fontSize: width * 0.028,
                      fontWeight: isSel ? FontWeight.bold : FontWeight.w500,
                      color: isSel ? Colors.white : Colors.grey.shade700,
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 16),
          // CustomPainter Chart
          SizedBox(
            height: 110,
            width: double.infinity,
            child: CustomPaint(
              painter: AdherenceChartPainter(),
            ),
          ),
          const SizedBox(height: 12),
          // Key metrics row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildAnalyticsMetric('Adherence', '92.5%', const Color(0xFF16833D), width),
              _buildAnalyticsMetric('Taken', '26 Doses', const Color(0xFF005014), width),
              _buildAnalyticsMetric('Missed', '2 Doses', Colors.red.shade700, width),
              _buildAnalyticsMetric('Late', '1 Dose', Colors.orange.shade800, width),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAnalyticsMetric(
      String label, String value, Color color, double width) {
    return Column(
      children: [
        Text(
          value,
          style: style_(
            fontSize: width * 0.035,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: style_(
            fontSize: width * 0.026,
            fontWeight: FontWeight.w500,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}

class AdherenceChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final width = size.width;
    final height = size.height;

    // Draw background grid lines
    final gridPaint = Paint()
      ..color = Colors.grey.shade200
      ..strokeWidth = 1;

    for (double y = 0; y <= height; y += height / 3) {
      canvas.drawLine(Offset(0, y), Offset(width, y), gridPaint);
    }

    // Adherence Trend Line
    final linePaint = Paint()
      ..color = const Color(0xFF16833D)
      ..strokeWidth = 3.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    final points = [
      Offset(0, height * 0.6),
      Offset(width * 0.2, height * 0.4),
      Offset(width * 0.4, height * 0.2),
      Offset(width * 0.6, height * 0.35),
      Offset(width * 0.8, height * 0.15),
      Offset(width, height * 0.2),
    ];

    path.moveTo(points[0].dx, points[0].dy);
    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }
    canvas.drawPath(path, linePaint);

    // Draw dots at data points
    final dotPaint = Paint()..color = const Color(0xFF005014);
    for (var p in points) {
      canvas.drawCircle(p, 4.0, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
