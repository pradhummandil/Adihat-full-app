import 'package:flutter/material.dart';
import '../../../utils/functions_uses.dart';

class DailyMotivationWidget extends StatelessWidget {
  const DailyMotivationWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.95;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(width * 0.045),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF005014),
            Color(0xFF16833D),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF005014).withOpacity(0.25),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFC2E96A).withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.format_quote_rounded,
                color: Color(0xFFC2E96A), size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Daily Wellness Thought',
                  style: style_(
                    fontSize: width * 0.032,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFFC2E96A),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '"Healing is a matter of time, but it is sometimes also a matter of opportunity and daily care." — Hippocrates',
                  style: style_(
                    fontSize: width * 0.033,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
