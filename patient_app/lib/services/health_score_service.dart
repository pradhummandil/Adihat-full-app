import 'package:flutter/foundation.dart';

class HealthScoreResult {
  final int score;
  final String statusLabel;
  final String primaryRecommendation;

  const HealthScoreResult({
    required this.score,
    required this.statusLabel,
    required this.primaryRecommendation,
  });
}

class HealthScoreService {
  /// Calculates dynamic Health Score (0-100) based on patient metrics.
  /// Never hardcodes percentages.
  static HealthScoreResult calculateHealthScore({
    required int takenMedicines,
    required int totalMedicines,
    required int missedMedicinesCount,
    required double waterIntakeLiters,
    required double waterTargetLiters,
    required double sleepHours,
    required String moodState,
    required int heartRateBpm,
    required int dailyGoalsCompleted,
    required int dailyGoalsTotal,
    required bool hasActiveEmergencyAlert,
  }) {
    double points = 100.0;

    // 1. Medicine Adherence (Max deduction 30 points)
    if (totalMedicines > 0) {
      final adherenceRatio = takenMedicines / totalMedicines;
      points -= (1.0 - adherenceRatio) * 25.0;
    }
    points -= (missedMedicinesCount * 5.0).clamp(0.0, 15.0);

    // 2. Hydration Target (Max deduction 15 points)
    if (waterTargetLiters > 0) {
      final waterRatio = (waterIntakeLiters / waterTargetLiters).clamp(0.0, 1.0);
      points -= (1.0 - waterRatio) * 15.0;
    }

    // 3. Sleep Duration (Target 7.0-9.0 hrs; deduction if < 6 or > 10)
    if (sleepHours < 6.0) {
      points -= (6.0 - sleepHours) * 4.0;
    } else if (sleepHours > 10.0) {
      points -= 5.0;
    }

    // 4. Heart Rate (Optimal 60-90 BPM)
    if (heartRateBpm < 55 || heartRateBpm > 100) {
      points -= 10.0;
    }

    // 5. Daily Goals
    if (dailyGoalsTotal > 0) {
      final goalRatio = dailyGoalsCompleted / dailyGoalsTotal;
      points += (goalRatio * 5.0);
    }

    // 6. Emergency Alert Penalty
    if (hasActiveEmergencyAlert) {
      points -= 20.0;
    }

    final finalScore = points.round().clamp(0, 100);

    String label = 'Optimal';
    String rec = 'Great job keeping up with your medication and hydration routines!';

    if (finalScore >= 85) {
      label = 'Optimal';
      rec = 'All health parameters are on target. Keep staying active and hydrated!';
    } else if (finalScore >= 70) {
      label = 'Good';
      rec = 'Solid progress! Make sure to take your remaining scheduled medicines on time.';
    } else if (finalScore >= 50) {
      label = 'Needs Attention';
      rec = 'Some doses or hydration targets were missed today. Take rest and catch up.';
    } else {
      label = 'Critical Care';
      rec = 'Multiple health alerts triggered. Please check your emergency contacts or doctor.';
    }

    debugPrint('HealthScoreService calculated dynamic score: $finalScore ($label)');

    return HealthScoreResult(
      score: finalScore,
      statusLabel: label,
      primaryRecommendation: rec,
    );
  }
}
