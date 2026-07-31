import 'package:flutter/material.dart';

enum CardImportance { critical, normal, secondary, collapsed }

class AdaptiveCardWrapper extends StatelessWidget {
  final Widget child;
  final CardImportance importance;
  final EdgeInsetsGeometry? margin;

  const AdaptiveCardWrapper({
    Key? key,
    required this.child,
    this.importance = CardImportance.normal,
    this.margin,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (importance == CardImportance.collapsed) {
      return const SizedBox.shrink();
    }

    double scale = 1.0;
    double opacity = 1.0;

    if (importance == CardImportance.critical) {
      scale = 1.02;
    } else if (importance == CardImportance.secondary) {
      scale = 0.98;
      opacity = 0.9;
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
      margin: margin ?? const EdgeInsets.only(bottom: 16),
      transform: Matrix4.identity()..scale(scale),
      transformAlignment: Alignment.center,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 350),
        opacity: opacity,
        child: AnimatedSize(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOut,
          child: RepaintBoundary(
            child: child,
          ),
        ),
      ),
    );
  }
}
