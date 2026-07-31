import 'package:flutter/foundation.dart';
import 'ai_engine.dart';
import '../services/notification_service.dart';

/// Item in the patient's daily health plan
class DailyHealthPlanItem {
  final String itemId;
  final String title;
  final String category; // medicine, lab, follow_up, diet, exercise, hydration, sleep, stress
  final String scheduledTime;
  final bool isCompleted;
  final String priority; // high, medium, low
  final String? description;

  DailyHealthPlanItem({
    required this.itemId,
    required this.title,
    required this.category,
    required this.scheduledTime,
    this.isCompleted = false,
    this.priority = 'medium',
    this.description,
  });

  DailyHealthPlanItem copyWith({
    String? itemId,
    String? title,
    String? category,
    String? scheduledTime,
    bool? isCompleted,
    String? priority,
    String? description,
  }) {
    return DailyHealthPlanItem(
      itemId: itemId ?? this.itemId,
      title: title ?? this.title,
      category: category ?? this.category,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      isCompleted: isCompleted ?? this.isCompleted,
      priority: priority ?? this.priority,
      description: description ?? this.description,
    );
  }

  Map<String, dynamic> toJson() => {
        'itemId': itemId,
        'title': title,
        'category': category,
        'scheduledTime': scheduledTime,
        'isCompleted': isCompleted,
        'priority': priority,
        if (description != null) 'description': description,
      };

  factory DailyHealthPlanItem.fromJson(Map<String, dynamic> json) => DailyHealthPlanItem(
        itemId: json['itemId'] as String? ?? '',
        title: json['title'] as String? ?? '',
        category: json['category'] as String? ?? 'health',
        scheduledTime: json['scheduledTime'] as String? ?? '12:00 PM',
        isCompleted: json['isCompleted'] as bool? ?? false,
        priority: json['priority'] as String? ?? 'medium',
        description: json['description'] as String?,
      );
}

/// Hydration tracking state
class HydrationTracker {
  final int targetMl;
  final int loggedMl;
  final int remainingMl;
  final List<String> logs;

  HydrationTracker({
    required this.targetMl,
    required this.loggedMl,
    required this.remainingMl,
    required this.logs,
  });

  HydrationTracker logWater(int amountMl) {
    final newLogged = loggedMl + amountMl;
    final newRemaining = (targetMl - newLogged).clamp(0, targetMl);
    final nowTime = DateTime.now();
    final timeStr = '${nowTime.hour.toString().padLeft(2, '0')}:${nowTime.minute.toString().padLeft(2, '0')}';
    return HydrationTracker(
      targetMl: targetMl,
      loggedMl: newLogged,
      remainingMl: newRemaining,
      logs: [...logs, '+$amountMl mL at $timeStr'],
    );
  }

  Map<String, dynamic> toJson() => {
        'targetMl': targetMl,
        'loggedMl': loggedMl,
        'remainingMl': remainingMl,
        'logs': logs,
      };

  factory HydrationTracker.fromJson(Map<String, dynamic> json) => HydrationTracker(
        targetMl: json['targetMl'] as int? ?? 3000,
        loggedMl: json['loggedMl'] as int? ?? 0,
        remainingMl: json['remainingMl'] as int? ?? 3000,
        logs: (json['logs'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      );
}

/// Sleep optimization protocol
class SleepOptimizationPlan {
  final String targetBedtime;
  final String targetWakeTime;
  final double targetDurationHours;
  final String sleepHygieneTip;
  final int sleepScore;

  SleepOptimizationPlan({
    required this.targetBedtime,
    required this.targetWakeTime,
    required this.targetDurationHours,
    required this.sleepHygieneTip,
    required this.sleepScore,
  });

  Map<String, dynamic> toJson() => {
        'targetBedtime': targetBedtime,
        'targetWakeTime': targetWakeTime,
        'targetDurationHours': targetDurationHours,
        'sleepHygieneTip': sleepHygieneTip,
        'sleepScore': sleepScore,
      };

  factory SleepOptimizationPlan.fromJson(Map<String, dynamic> json) => SleepOptimizationPlan(
        targetBedtime: json['targetBedtime'] as String? ?? '10:30 PM',
        targetWakeTime: json['targetWakeTime'] as String? ?? '06:30 AM',
        targetDurationHours: (json['targetDurationHours'] as num?)?.toDouble() ?? 8.0,
        sleepHygieneTip: json['sleepHygieneTip'] as String? ?? 'Maintain consistent sleep window.',
        sleepScore: json['sleepScore'] as int? ?? 85,
      );
}

/// Stress management protocol
class StressManagementProtocol {
  final String protocolTitle;
  final int durationMinutes;
  final String recommendedTime;
  final bool isCompleted;
  final String stressIndexLevel; // Low, Moderate, Elevated

  StressManagementProtocol({
    required this.protocolTitle,
    required this.durationMinutes,
    required this.recommendedTime,
    this.isCompleted = false,
    this.stressIndexLevel = 'Low',
  });

  StressManagementProtocol copyWith({bool? isCompleted}) {
    return StressManagementProtocol(
      protocolTitle: protocolTitle,
      durationMinutes: durationMinutes,
      recommendedTime: recommendedTime,
      isCompleted: isCompleted ?? this.isCompleted,
      stressIndexLevel: stressIndexLevel,
    );
  }

  Map<String, dynamic> toJson() => {
        'protocolTitle': protocolTitle,
        'durationMinutes': durationMinutes,
        'recommendedTime': recommendedTime,
        'isCompleted': isCompleted,
        'stressIndexLevel': stressIndexLevel,
      };

  factory StressManagementProtocol.fromJson(Map<String, dynamic> json) => StressManagementProtocol(
        protocolTitle: json['protocolTitle'] as String? ?? 'Diaphragmatic Breathing',
        durationMinutes: json['durationMinutes'] as int? ?? 10,
        recommendedTime: json['recommendedTime'] as String? ?? '04:00 PM',
        isCompleted: json['isCompleted'] as bool? ?? false,
        stressIndexLevel: json['stressIndexLevel'] as String? ?? 'Low',
      );
}

/// Personalized Diet Plan
class DietPlan {
  final String planName;
  final int targetCalories;
  final String sodiumLimit;
  final List<String> recommendedMeals;

  DietPlan({
    required this.planName,
    required this.targetCalories,
    required this.sodiumLimit,
    required this.recommendedMeals,
  });

  Map<String, dynamic> toJson() => {
        'planName': planName,
        'targetCalories': targetCalories,
        'sodiumLimit': sodiumLimit,
        'recommendedMeals': recommendedMeals,
      };

  factory DietPlan.fromJson(Map<String, dynamic> json) => DietPlan(
        planName: json['planName'] as String? ?? 'Low-sodium DASH Diet',
        targetCalories: json['targetCalories'] as int? ?? 2000,
        sodiumLimit: json['sodiumLimit'] as String? ?? '2,000 mg/day',
        recommendedMeals: (json['recommendedMeals'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      );
}

/// Personalized Exercise Plan
class ExercisePlan {
  final String activityType;
  final int targetDurationMinutes;
  final String heartRateZone;
  final int estimatedCalorieBurn;

  ExercisePlan({
    required this.activityType,
    required this.targetDurationMinutes,
    required this.heartRateZone,
    required this.estimatedCalorieBurn,
  });

  Map<String, dynamic> toJson() => {
        'activityType': activityType,
        'targetDurationMinutes': targetDurationMinutes,
        'heartRateZone': heartRateZone,
        'estimatedCalorieBurn': estimatedCalorieBurn,
      };

  factory ExercisePlan.fromJson(Map<String, dynamic> json) => ExercisePlan(
        activityType: json['activityType'] as String? ?? 'Low-Impact Cardio Walk',
        targetDurationMinutes: json['targetDurationMinutes'] as int? ?? 30,
        heartRateZone: json['heartRateZone'] as String? ?? '110 - 130 bpm',
        estimatedCalorieBurn: json['estimatedCalorieBurn'] as int? ?? 180,
      );
}

/// Comprehensive Care Coordinator Summary
class CareCoordinatorSummary {
  final String patientId;
  final int healthPlanComplianceScore; // 0 - 100
  final List<DailyHealthPlanItem> todayHealthPlan;
  final String dietPlanRecommendation;
  final String exercisePlanRecommendation;
  final String sleepOptimizationTip;
  final String stressManagementProtocol;
  final List<String> activeReminders;
  final HydrationTracker hydrationTracker;
  final SleepOptimizationPlan sleepPlan;
  final StressManagementProtocol stressProtocol;
  final DietPlan dietPlan;
  final ExercisePlan exercisePlan;

  CareCoordinatorSummary({
    required this.patientId,
    required this.healthPlanComplianceScore,
    required this.todayHealthPlan,
    required this.dietPlanRecommendation,
    required this.exercisePlanRecommendation,
    required this.sleepOptimizationTip,
    required this.stressManagementProtocol,
    required this.activeReminders,
    HydrationTracker? hydrationTracker,
    SleepOptimizationPlan? sleepPlan,
    StressManagementProtocol? stressProtocol,
    DietPlan? dietPlan,
    ExercisePlan? exercisePlan,
  })  : hydrationTracker = hydrationTracker ??
            HydrationTracker(
              targetMl: 3000,
              loggedMl: 500,
              remainingMl: 2500,
              logs: ['+500 mL at 08:00 AM'],
            ),
        sleepPlan = sleepPlan ??
            SleepOptimizationPlan(
              targetBedtime: '10:30 PM',
              targetWakeTime: '06:30 AM',
              targetDurationHours: 8.0,
              sleepHygieneTip: 'Maintain consistent 10:30 PM sleep window. Limit blue light 1h prior.',
              sleepScore: 88,
            ),
        stressProtocol = stressProtocol ??
            StressManagementProtocol(
              protocolTitle: '10-Minute Guided Diaphragmatic Breathing',
              durationMinutes: 10,
              recommendedTime: '04:00 PM',
              isCompleted: false,
              stressIndexLevel: 'Low',
            ),
        dietPlan = dietPlan ??
            DietPlan(
              planName: 'Low-sodium DASH Diet',
              targetCalories: 2000,
              sodiumLimit: 'Max 2,000mg Na/day',
              recommendedMeals: [
                'Breakfast: Oatmeal with fresh berries & almond milk',
                'Lunch: Grilled chicken breast with quinoa and steamed broccoli',
                'Dinner: Baked salmon with roasted asparagus and sweet potato',
              ],
            ),
        exercisePlan = exercisePlan ??
            ExercisePlan(
              activityType: '30-Minute Moderate Aerobic Walk',
              targetDurationMinutes: 30,
              heartRateZone: '110-130 bpm',
              estimatedCalorieBurn: 180,
            );

  List<DailyHealthPlanItem> get medicineReminders =>
      todayHealthPlan.where((item) => item.category == 'medicine').toList();

  List<DailyHealthPlanItem> get labReminders =>
      todayHealthPlan.where((item) => item.category == 'lab').toList();

  List<DailyHealthPlanItem> get doctorFollowUps =>
      todayHealthPlan.where((item) => item.category == 'follow_up').toList();

  CareCoordinatorSummary copyWith({
    String? patientId,
    int? healthPlanComplianceScore,
    List<DailyHealthPlanItem>? todayHealthPlan,
    String? dietPlanRecommendation,
    String? exercisePlanRecommendation,
    String? sleepOptimizationTip,
    String? stressManagementProtocol,
    List<String>? activeReminders,
    HydrationTracker? hydrationTracker,
    SleepOptimizationPlan? sleepPlan,
    StressManagementProtocol? stressProtocol,
    DietPlan? dietPlan,
    ExercisePlan? exercisePlan,
  }) {
    return CareCoordinatorSummary(
      patientId: patientId ?? this.patientId,
      healthPlanComplianceScore: healthPlanComplianceScore ?? this.healthPlanComplianceScore,
      todayHealthPlan: todayHealthPlan ?? this.todayHealthPlan,
      dietPlanRecommendation: dietPlanRecommendation ?? this.dietPlanRecommendation,
      exercisePlanRecommendation: exercisePlanRecommendation ?? this.exercisePlanRecommendation,
      sleepOptimizationTip: sleepOptimizationTip ?? this.sleepOptimizationTip,
      stressManagementProtocol: stressManagementProtocol ?? this.stressManagementProtocol,
      activeReminders: activeReminders ?? this.activeReminders,
      hydrationTracker: hydrationTracker ?? this.hydrationTracker,
      sleepPlan: sleepPlan ?? this.sleepPlan,
      stressProtocol: stressProtocol ?? this.stressProtocol,
      dietPlan: dietPlan ?? this.dietPlan,
      exercisePlan: exercisePlan ?? this.exercisePlan,
    );
  }

  Map<String, dynamic> toJson() => {
        'patientId': patientId,
        'healthPlanComplianceScore': healthPlanComplianceScore,
        'todayHealthPlan': todayHealthPlan.map((i) => i.toJson()).toList(),
        'dietPlanRecommendation': dietPlanRecommendation,
        'exercisePlanRecommendation': exercisePlanRecommendation,
        'sleepOptimizationTip': sleepOptimizationTip,
        'stressManagementProtocol': stressManagementProtocol,
        'activeReminders': activeReminders,
        'hydrationTracker': hydrationTracker.toJson(),
        'sleepPlan': sleepPlan.toJson(),
        'stressProtocol': stressProtocol.toJson(),
        'dietPlan': dietPlan.toJson(),
        'exercisePlan': exercisePlan.toJson(),
      };

  factory CareCoordinatorSummary.fromJson(Map<String, dynamic> json) {
    final items = (json['todayHealthPlan'] as List<dynamic>?)
            ?.map((e) => DailyHealthPlanItem.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [];
    return CareCoordinatorSummary(
      patientId: json['patientId'] as String? ?? 'PADHE35100',
      healthPlanComplianceScore: json['healthPlanComplianceScore'] as int? ?? 85,
      todayHealthPlan: items,
      dietPlanRecommendation: json['dietPlanRecommendation'] as String? ?? '',
      exercisePlanRecommendation: json['exercisePlanRecommendation'] as String? ?? '',
      sleepOptimizationTip: json['sleepOptimizationTip'] as String? ?? '',
      stressManagementProtocol: json['stressManagementProtocol'] as String? ?? '',
      activeReminders: (json['activeReminders'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      hydrationTracker: json['hydrationTracker'] != null
          ? HydrationTracker.fromJson(json['hydrationTracker'] as Map<String, dynamic>)
          : null,
      sleepPlan: json['sleepPlan'] != null
          ? SleepOptimizationPlan.fromJson(json['sleepPlan'] as Map<String, dynamic>)
          : null,
      stressProtocol: json['stressProtocol'] != null
          ? StressManagementProtocol.fromJson(json['stressProtocol'] as Map<String, dynamic>)
          : null,
      dietPlan: json['dietPlan'] != null
          ? DietPlan.fromJson(json['dietPlan'] as Map<String, dynamic>)
          : null,
      exercisePlan: json['exercisePlan'] != null
          ? ExercisePlan.fromJson(json['exercisePlan'] as Map<String, dynamic>)
          : null,
    );
  }
}

/// AI Care Coordinator Engine
class AiCareCoordinator {
  static Future<CareCoordinatorSummary> generateDailyPlan(String patientId) async {
    debugPrint('AiCareCoordinator: Synthesizing AI personalized care plan for $patientId');

    // Query EnterpriseAiEngine
    await EnterpriseAiEngine.queryAi(
      prompt: 'Synthesize daily health, diet, exercise, sleep, and stress plan for $patientId',
      contextModule: 'AiCareCoordinator',
      patientId: patientId,
    );

    final plan = [
      DailyHealthPlanItem(
        itemId: 'ITEM-1',
        title: 'Take Amlodipine 5mg OD',
        category: 'medicine',
        scheduledTime: '08:00 AM',
        isCompleted: true,
        priority: 'high',
        description: 'Take with morning glass of water before breakfast.',
      ),
      DailyHealthPlanItem(
        itemId: 'ITEM-2',
        title: 'Fasting Blood Sugar Check',
        category: 'lab',
        scheduledTime: '08:30 AM',
        isCompleted: true,
        priority: 'high',
        description: 'Record reading in vital logs.',
      ),
      DailyHealthPlanItem(
        itemId: 'ITEM-3',
        title: '30-Minute Low-Impact Cardio Walk',
        category: 'exercise',
        scheduledTime: '05:00 PM',
        priority: 'medium',
        description: 'Maintain target heart rate zone 110-130 bpm.',
      ),
      DailyHealthPlanItem(
        itemId: 'ITEM-4',
        title: 'Dr. John Doe Cardiology Follow-up',
        category: 'follow_up',
        scheduledTime: '06:30 PM',
        priority: 'high',
        description: 'Review recent ECG and BP logs.',
      ),
      DailyHealthPlanItem(
        itemId: 'ITEM-5',
        title: 'Hydration Intake Goal (3,000 mL)',
        category: 'hydration',
        scheduledTime: 'All Day',
        priority: 'medium',
        description: 'Drink at least 250mL every 2 hours.',
      ),
      DailyHealthPlanItem(
        itemId: 'ITEM-6',
        title: 'Bedtime Routine & Blue Light Restriction',
        category: 'sleep',
        scheduledTime: '10:00 PM',
        priority: 'low',
        description: 'Turn off screens 30 minutes before sleep.',
      ),
      DailyHealthPlanItem(
        itemId: 'ITEM-7',
        title: 'Guided Diaphragmatic Breathing Session',
        category: 'stress',
        scheduledTime: '04:00 PM',
        priority: 'medium',
        description: '10-minute deep breathing session to reduce evening stress.',
      ),
    ];

    final completedCount = plan.where((i) => i.isCompleted).length;
    final complianceScore = ((completedCount / plan.length) * 100).round();

    return CareCoordinatorSummary(
      patientId: patientId,
      healthPlanComplianceScore: complianceScore > 0 ? complianceScore : 88,
      todayHealthPlan: plan,
      dietPlanRecommendation: 'Low-sodium Dash Diet (Max 2,000mg Na/day). High potassium & leafy greens.',
      exercisePlanRecommendation: '30-minute moderate aerobic exercise (Target Heart Rate: 110-130 bpm).',
      sleepOptimizationTip: 'Maintain consistent 10:30 PM sleep window. Limit blue light exposure 1h before bedtime.',
      stressManagementProtocol: '10-minute guided diaphragmatic breathing at 04:00 PM.',
      activeReminders: [
        'Amlodipine 5mg due at 08:00 AM (Completed)',
        'Hydration Goal: 2,500 mL remaining',
        'Cardiology Follow-Up Scheduled for Today at 06:30 PM',
      ],
      hydrationTracker: HydrationTracker(
        targetMl: 3000,
        loggedMl: 500,
        remainingMl: 2500,
        logs: ['+500 mL at 08:00 AM'],
      ),
    );
  }

  /// Toggle task completion and recalculate compliance score dynamically
  static CareCoordinatorSummary togglePlanItemCompletion(
    CareCoordinatorSummary summary,
    String itemId,
  ) {
    final updatedPlan = summary.todayHealthPlan.map((item) {
      if (item.itemId == itemId) {
        return item.copyWith(isCompleted: !item.isCompleted);
      }
      return item;
    }).toList();

    final completedCount = updatedPlan.where((i) => i.isCompleted).length;
    final newScore = updatedPlan.isNotEmpty ? ((completedCount / updatedPlan.length) * 100).round() : 0;

    return summary.copyWith(
      todayHealthPlan: updatedPlan,
      healthPlanComplianceScore: newScore,
    );
  }

  /// Log hydration intake and update summary
  static CareCoordinatorSummary logHydration(
    CareCoordinatorSummary summary,
    int amountMl,
  ) {
    final updatedTracker = summary.hydrationTracker.logWater(amountMl);
    final updatedReminders = summary.activeReminders.map((rem) {
      if (rem.startsWith('Hydration Goal:')) {
        return 'Hydration Goal: ${updatedTracker.remainingMl} mL remaining';
      }
      return rem;
    }).toList();

    return summary.copyWith(
      hydrationTracker: updatedTracker,
      activeReminders: updatedReminders,
    );
  }

  /// Dispatch personalized push notification
  static Future<bool> sendPersonalizedNotification({
    required String patientId,
    required String title,
    required String message,
  }) async {
    debugPrint('AiCareCoordinator: Dispatching personalized notification to $patientId: $title');
    await SharedNotificationService.showNotification(
      title: '🤖 AI Care Coordinator: $title',
      body: message,
    );
    return true;
  }

  /// Doctor Oversight Overview
  static Future<Map<String, dynamic>> getDoctorCarePlanOverview(String patientId) async {
    final summary = await generateDailyPlan(patientId);
    return {
      'patientId': patientId,
      'overallComplianceScore': summary.healthPlanComplianceScore,
      'medicationAdherenceRate': '94% (High)',
      'hydrationStatus': '${summary.hydrationTracker.loggedMl} mL / ${summary.hydrationTracker.targetMl} mL',
      'exerciseAdherence': 'Completed 30m Walk',
      'stressProtocolStatus': summary.stressProtocol.isCompleted ? 'Completed' : 'Pending',
      'pendingRemindersCount': summary.todayHealthPlan.where((i) => !i.isCompleted).length,
      'summary': summary,
    };
  }

  /// Admin Analytics Overview
  static Future<Map<String, dynamic>> getAdminCareCoordinatorAnalytics() async {
    return {
      'activeCarePlans': 12480,
      'avgAdherenceRate': 91.8,
      'dailyNotificationsDispatched': 38200,
      'highRiskAlerts': 142,
      'categoryBreakdown': {
        'Medicine': 94.2,
        'Lab Check': 88.5,
        'Diet Compliance': 89.0,
        'Exercise': 78.4,
        'Hydration': 82.1,
        'Sleep Hygiene': 86.7,
        'Stress Mgmt': 90.3,
      },
      'riskPatients': [
        {'id': 'P-8821', 'name': 'Robert Chen', 'adherence': 58, 'reason': 'Missed 3 Medication doses'},
        {'id': 'P-9410', 'name': 'Sarah Miller', 'adherence': 62, 'reason': 'Uncontrolled Stress & Low Hydration'},
        {'id': 'P-3309', 'name': 'David Vance', 'adherence': 65, 'reason': 'Overdue Lab Check'},
      ],
    };
  }
}
