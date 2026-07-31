import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../utils/functions_uses.dart';

class CompletionCelebrationWidget extends StatefulWidget {
  const CompletionCelebrationWidget({Key? key}) : super(key: key);

  static void show(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => const Dialog(
        backgroundColor: Colors.transparent,
        child: CompletionCelebrationWidget(),
      ),
    );
  }

  @override
  State<CompletionCelebrationWidget> createState() =>
      _CompletionCelebrationWidgetState();
}

class _CompletionCelebrationWidgetState
    extends State<CompletionCelebrationWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.9;

    return Container(
      width: width,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF7FFEE),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: const Color(0xFF16833D), width: 2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF16833D).withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 100,
            width: double.infinity,
            child: AnimatedBuilder(
              animation: _animController,
              builder: (context, child) {
                return CustomPaint(
                  painter: CelebrationParticlePainter(
                      progress: _animController.value),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Daily Medicines Completed! 🎉',
            textAlign: TextAlign.center,
            style: style_(
              fontSize: width * 0.052,
              fontWeight: FontWeight.w900,
              color: const Color(0xFF005014),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Congratulations! You took all your scheduled doses on time today. Your health score increased to 95/100 and your active streak is now 15 days! 🔥',
            textAlign: TextAlign.center,
            style: style_(
              fontSize: width * 0.033,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade800,
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF16833D),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Keep It Up!',
              style: style_(
                fontSize: width * 0.036,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CelebrationParticlePainter extends CustomPainter {
  final double progress;

  CelebrationParticlePainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final random = math.Random(42);

    final colors = [
      const Color(0xFF16833D),
      const Color(0xFFC2E96A),
      Colors.orange,
      Colors.teal,
      const Color(0xFF005014),
    ];

    for (int i = 0; i < 30; i++) {
      final angle = (i * 12.0) * (math.pi / 180.0);
      final speed = 30 + (i % 5) * 10;
      final dist = (progress * speed) % 50;

      final dx = center.dx + math.cos(angle) * dist;
      final dy = center.dy + math.sin(angle) * dist - (progress * 15);

      final paint = Paint()
        ..color = colors[i % colors.length].withOpacity((1.0 - progress).clamp(0.2, 1.0))
        ..style = PaintingStyle.fill;

      canvas.drawCircle(Offset(dx, dy), 4.0 + (i % 3), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CelebrationParticlePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
