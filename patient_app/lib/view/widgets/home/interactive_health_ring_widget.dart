import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../utils/functions_uses.dart';

class InteractiveHealthRingWidget extends StatefulWidget {
  const InteractiveHealthRingWidget({Key? key}) : super(key: key);

  @override
  State<InteractiveHealthRingWidget> createState() =>
      _InteractiveHealthRingWidgetState();
}

class _InteractiveHealthRingWidgetState
    extends State<InteractiveHealthRingWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _progressAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
    _progressAnim = Tween<double>(begin: 0.0, end: 0.85).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutBack),
    );
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _showHealthDetails(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.95;
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      backgroundColor: const Color(0xFFF7FFEE),
      builder: (ctx) => Padding(
        padding: EdgeInsets.all(width * 0.06),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Daily Goal Completion — 85%',
              style: style_(
                fontSize: width * 0.05,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF005014),
              ),
            ),
            const SizedBox(height: 12),
            _buildGoalItem('Medicines Taken', '3 of 4 doses completed', true),
            _buildGoalItem('Hydration Goal', '1.8L of 2.5L reached', true),
            _buildGoalItem('Daily Physical Activity', '2,400 steps taken', true),
            _buildGoalItem('Evening Mindful Break', 'Scheduled for 7:30 PM', false),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildGoalItem(String title, String status, bool isDone) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(
            isDone ? Icons.check_circle_rounded : Icons.radio_button_unchecked,
            color: isDone ? const Color(0xFF16833D) : Colors.grey,
            size: 20,
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: style_(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF005014),
                ),
              ),
              Text(
                status,
                style: style_(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.95;

    return GestureDetector(
      onTap: () => _showHealthDetails(context),
      child: Container(
        padding: EdgeInsets.all(width * 0.04),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: const LinearGradient(
            colors: [Color(0xFFDEF1D8), Color(0xFFF7FFEE)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          border: Border.all(color: const Color(0xFF97FF8D), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF16833D).withOpacity(0.08),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            // Custom Animated Painter Ring
            SizedBox(
              width: width * 0.28,
              height: width * 0.28,
              child: AnimatedBuilder(
                animation: _progressAnim,
                builder: (context, child) {
                  return CustomPaint(
                    painter: RingPainter(progress: _progressAnim.value),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${(_progressAnim.value * 100).toInt()}%',
                            style: style_(
                              fontSize: width * 0.055,
                              fontWeight: FontWeight.w900,
                              color: const Color(0xFF005014),
                            ),
                          ),
                          Text(
                            'Done',
                            style: style_(
                              fontSize: width * 0.026,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF16833D),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Interactive Health Ring',
                    style: style_(
                      fontSize: width * 0.042,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF005014),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Your overall daily wellness score is on track. Tap to view detailed goal breakdown.',
                    style: style_(
                      fontSize: width * 0.031,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        'Tap for Details',
                        style: style_(
                          fontSize: width * 0.03,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF16833D),
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(Icons.arrow_forward_ios_rounded,
                          color: Color(0xFF16833D), size: 12),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RingPainter extends CustomPainter {
  final double progress;

  RingPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final strokeWidth = size.width * 0.12;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Background track ring
    final bgPaint = Paint()
      ..color = const Color(0xFF16833D).withOpacity(0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius, bgPaint);

    // Gradient sweep progress ring
    final rect = Rect.fromCircle(center: center, radius: radius);
    const gradient = SweepGradient(
      startAngle: -math.pi / 2,
      endAngle: 3 * math.pi / 2,
      colors: [
        Color(0xFFC2E96A),
        Color(0xFF16833D),
        Color(0xFF005014),
      ],
    );

    final progressPaint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final sweepAngle = 2 * math.pi * progress;
    canvas.drawArc(rect, -math.pi / 2, sweepAngle, false, progressPaint);
  }

  @override
  bool shouldRepaint(covariant RingPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
