import 'package:flutter/material.dart';
import '../../../utils/functions_uses.dart';

class HealthTrendPreview extends StatelessWidget {
  const HealthTrendPreview({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.95;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          decoration: const BoxDecoration(
            border: Border(
              left: BorderSide(color: Color(0xFF16833D), width: 4),
            ),
          ),
          padding: const EdgeInsets.only(left: 8),
          child: Text(
            "Weekly Health Trend Preview",
            style: style_(
              fontSize: width * 0.048,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF005014),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: const Color(0xFFC2E96A), width: 1.2),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF16833D).withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '7-Day Adherence & Pulse',
                    style: style_(
                      fontSize: width * 0.035,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF005014),
                    ),
                  ),
                  Row(
                    children: [
                      _buildLegendDot(const Color(0xFF16833D), 'Medicines'),
                      const SizedBox(width: 8),
                      _buildLegendDot(Colors.redAccent, 'Heart Rate'),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Mini CustomPainter Chart
              SizedBox(
                height: 100,
                width: double.infinity,
                child: CustomPaint(
                  painter: HealthTrendPainter(),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
                    .map((day) => Text(
                          day,
                          style: style_(
                            fontSize: width * 0.026,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey.shade600,
                          ),
                        ))
                    .toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLegendDot(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(fontSize: 10, color: Colors.grey.shade700),
        ),
      ],
    );
  }
}

class HealthTrendPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final width = size.width;
    final height = size.height;

    // Line 1: Medicine Adherence (Green)
    final greenPaint = Paint()
      ..color = const Color(0xFF16833D)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final greenPath = Path();
    final pointsGreen = [
      Offset(0, height * 0.4),
      Offset(width * 0.16, height * 0.2),
      Offset(width * 0.33, height * 0.3),
      Offset(width * 0.50, height * 0.15),
      Offset(width * 0.66, height * 0.25),
      Offset(width * 0.83, height * 0.1),
      Offset(width, height * 0.2),
    ];

    greenPath.moveTo(pointsGreen[0].dx, pointsGreen[0].dy);
    for (int i = 1; i < pointsGreen.length; i++) {
      greenPath.lineTo(pointsGreen[i].dx, pointsGreen[i].dy);
    }
    canvas.drawPath(greenPath, greenPaint);

    // Line 2: Heart Rate (Red Pulse)
    final redPaint = Paint()
      ..color = Colors.redAccent.shade200
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final redPath = Path();
    final pointsRed = [
      Offset(0, height * 0.7),
      Offset(width * 0.16, height * 0.6),
      Offset(width * 0.33, height * 0.75),
      Offset(width * 0.50, height * 0.55),
      Offset(width * 0.66, height * 0.65),
      Offset(width * 0.83, height * 0.5),
      Offset(width, height * 0.6),
    ];

    redPath.moveTo(pointsRed[0].dx, pointsRed[0].dy);
    for (int i = 1; i < pointsRed.length; i++) {
      redPath.lineTo(pointsRed[i].dx, pointsRed[i].dy);
    }
    canvas.drawPath(redPath, redPaint);

    // Draw dots at key data points
    final dotPaint = Paint()..color = const Color(0xFF005014);
    for (var p in pointsGreen) {
      canvas.drawCircle(p, 3.5, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
