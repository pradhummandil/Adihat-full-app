import 'package:flutter/foundation.dart';

class DashboardPriorityEngine {
  /// Evaluates patient state dynamically and returns prioritized card keys.
  static List<String> calculatePriorityOrder({
    required bool hasEmergencyAlert,
    required bool hasMissedMedicines,
    required double waterRatio,
    required bool isAppointmentToday,
    required String moodState,
    required List<String> currentOrder,
  }) {
    List<String> priorityList = List.from(currentOrder);

    // Default base order if empty
    if (priorityList.isEmpty) {
      priorityList = [
        'greeting',
        'alerts',
        'overview',
        'summary',
        'ring',
        'trend',
        'timeline',
        'ecosystem',
        'services',
        'appointment',
        'medicine',
        'profile_snapshot',
        'activity',
        'insights',
        'motivation',
        'quick_access'
      ];
    }

    // 1. Emergency Alert -> Move to Top
    if (hasEmergencyAlert) {
      priorityList.remove('alerts');
      priorityList.insert(1, 'alerts'); // Right after greeting
    }

    // 2. Missed Medicines -> Move Medicine Cards to top
    if (hasMissedMedicines) {
      priorityList.remove('medicine');
      int targetIndex = priorityList.indexOf('alerts');
      if (targetIndex == -1) targetIndex = 0;
      priorityList.insert(targetIndex + 1, 'medicine');
    }

    // 3. Appointment Today -> Move Appointment Card up
    if (isAppointmentToday) {
      priorityList.remove('appointment');
      int targetIndex = priorityList.indexOf('medicine');
      if (targetIndex == -1) targetIndex = priorityList.indexOf('overview');
      if (targetIndex == -1) targetIndex = 1;
      priorityList.insert(targetIndex + 1, 'appointment');
    }

    // 4. Stressed / Anxious Mood -> Move AI Summary / Chat up
    if (moodState.toLowerCase().contains('stress') ||
        moodState.toLowerCase().contains('anx')) {
      priorityList.remove('summary');
      priorityList.insert(1, 'summary');
    }

    debugPrint('DashboardPriorityEngine updated layout priority order.');
    return priorityList;
  }
}
