import 'package:flutter/foundation.dart';

class DynamicInsight {
  final String title;
  final String description;
  final String iconType; // 'medicine', 'water', 'sleep', 'general'
  final bool isPositive;

  const DynamicInsight({
    required this.title,
    required this.description,
    required this.iconType,
    this.isPositive = true,
  });
}

class InsightsEngine {
  /// Generates dynamic insights from live patient metrics.
  static List<DynamicInsight> generateInsights({
    required int takenMedicines,
    required int totalMedicines,
    required int missedCount,
    required double waterIntakeLiters,
    required double waterTargetLiters,
    required double sleepHours,
    required String moodState,
  }) {
    List<DynamicInsight> list = [];

    // 1. Medicine insight
    if (totalMedicines > 0) {
      double adherencePct = (takenMedicines / totalMedicines) * 100;
      if (adherencePct >= 80) {
        list.add(DynamicInsight(
          title: 'Strong Pill Adherence',
          description:
              'You have completed ${adherencePct.toInt()}% of scheduled doses today. Excellent routine!',
          iconType: 'medicine',
          isPositive: true,
        ));
      } else {
        list.add(DynamicInsight(
          title: 'Medicine Follow-up Needed',
          description:
              'You have $missedCount missed/pending doses. Taking medicines consistently maintains steady health levels.',
          iconType: 'medicine',
          isPositive: false,
        ));
      }
    }

    // 2. Hydration insight
    if (waterTargetLiters > 0) {
      double waterPct = (waterIntakeLiters / waterTargetLiters) * 100;
      if (waterPct < 70) {
        double rem = waterTargetLiters - waterIntakeLiters;
        list.add(DynamicInsight(
          title: 'Hydration Target Reminder',
          description:
              'You are at ${waterPct.toInt()}% of your daily water goal. Try drinking ${rem.toStringAsFixed(1)}L more today.',
          iconType: 'water',
          isPositive: false,
        ));
      } else {
        list.add(DynamicInsight(
          title: 'Optimal Hydration',
          description:
              'Reaching your 2.5L water goal supports healthy blood pressure and kidney function.',
          iconType: 'water',
          isPositive: true,
        ));
      }
    }

    // 3. Sleep & Mood correlation insight
    if (sleepHours >= 7.0) {
      list.add(DynamicInsight(
        title: 'Sleep & Mood Balance',
        description:
            'Your $sleepHours hours of sleep correlates with a positive mood log ($moodState).',
        iconType: 'sleep',
        isPositive: true,
      ));
    } else {
      list.add(DynamicInsight(
        title: 'Rest Improvement Tip',
        description:
            'Sleeping less than 7 hours can affect mood and blood pressure. Aim for an earlier bedtime tonight.',
        iconType: 'sleep',
        isPositive: false,
      ));
    }

    debugPrint('InsightsEngine generated ${list.length} dynamic insights.');
    return list;
  }
}
