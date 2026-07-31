import 'package:flutter/material.dart';

class FloatingOrbWidget extends StatefulWidget {
  final double size;
  final Color primaryColor;
  final Color secondaryColor;

  const FloatingOrbWidget({
    Key? key,
    this.size = 60,
    required this.primaryColor,
    required this.secondaryColor,
  }) : super(key: key);

  @override
  State<FloatingOrbWidget> createState() => _FloatingOrbWidgetState();
}

class _FloatingOrbWidgetState extends State<FloatingOrbWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _scaleAnim = Tween<double>(begin: 0.9, end: 1.15).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnim,
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              widget.secondaryColor.withOpacity(0.9),
              widget.primaryColor.withOpacity(0.8),
              widget.primaryColor.withOpacity(0.0),
            ],
            stops: const [0.2, 0.7, 1.0],
          ),
          boxShadow: [
            BoxShadow(
              color: widget.primaryColor.withOpacity(0.4),
              blurRadius: 20,
              spreadRadius: 4,
            ),
          ],
        ),
      ),
    );
  }
}
