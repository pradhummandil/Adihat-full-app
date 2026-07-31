import 'package:flutter/foundation.dart';
import '../ai/ai_engine.dart';

class DailyLifestyleRecord {
  final String recordId;
  final String patientId; // PADHxxxxxx
  final double caloriesConsumed; // Food intake (kcal)
  final double waterLiters; // Hydration
  final int exerciseMinutes; // Workout duration
  final int yogaMinutes;
  final int meditationMinutes;
  final int cigarettesPerDay;
  final int alcoholUnitsPerWeek;
  final String mood; // HAPPY, CALM, STRESSED, ANXIOUS
  final int stressScore; // 1 - 10
  final double weightKg;
  final double bmi;
  final DateTime date;

  DailyLifestyleRecord({
    required this.recordId,
    required this.patientId,
    required this.caloriesConsumed,
    required this.waterLiters,
    required this.exerciseMinutes,
    required this.yogaMinutes,
    required this.meditationMinutes,
    required this.cigarettesPerDay,
    required this.alcoholUnitsPerWeek,
    required this.mood,
    required this.stressScore,
    required this.weightKg,
    required this.bmi,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
        'recordId': recordId,
        'patientId': patientId,
        'caloriesConsumed': caloriesConsumed,
        'waterLiters': waterLiters,
        'exerciseMinutes': exerciseMinutes,
        'yogaMinutes': yogaMinutes,
        'meditationMinutes': meditationMinutes,
        'cigarettesPerDay': cigarettesPerDay,
        'alcoholUnitsPerWeek': alcoholUnitsPerWeek,
        'mood': mood,
        'stressScore': stressScore,
        'weightKg': weightKg,
        'bmi': bmi,
        'date': date.toIso8601String(),
      };
}

class LifestyleTrackingManager {
  static Future<Map<String, dynamic>> logDailyLifestyle(DailyLifestyleRecord record) async {
    debugPrint('LifestyleTrackingManager: Logged lifestyle telemetry for ${record.patientId}');

    final aiInsight = await EnterpriseAiEngine.queryAi(
      prompt: 'Synthesize lifestyle log. Food: ${record.caloriesConsumed} kcal, Water: ${record.waterLiters}L, Exercise: ${record.exerciseMinutes}m, Stress: ${record.stressScore}/10',
      contextModule: 'Patient',
      patientId: record.patientId,
    );

    return {
      'record': record.toJson(),
      'aiWellnessInsight': aiInsight,
      'wellnessScore': record.stressScore < 4 ? 92 : 74,
      'recommendations': [
        if (record.waterLiters < 2.0) 'Hydration Warning: Increase daily water intake to 2.5L.',
        if (record.meditationMinutes < 10) 'Mindfulness Tip: 10 minutes of daily breathing exercises reduces cortisol.',
      ],
    };
  }
}
