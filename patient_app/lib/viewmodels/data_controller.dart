import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/health_score_service.dart';
import '../services/dashboard_priority_engine.dart';
import '../services/insights_engine.dart';

class Datacontroller extends GetxController {
  // Existing properties

  double size = 0;

  var patient_name = ''.obs;
  var patient_dob = ''.obs;
  var patient_age = ''.obs;
  var patient_phonenumber = ''.obs;
  var patient_email = ''.obs;
  var patient_blood_group = ''.obs;
  var patient_ID = ''.obs;
  var getstartedclicked = true.obs;

  // Extended Dashboard Foundation State
  var healthScore = 92.obs;
  var waterIntakeLiters = 1.8.obs;
  var waterTargetLiters = 2.5.obs;
  var sleepHours = 7.5.obs;
  var moodState = 'Calm & Happy'.obs;
  var heartRateBpm = 72.obs;
  var dailyGoalsCompleted = 4.obs;
  var dailyGoalsTotal = 6.obs;
  var aiMotivationQuote =
      'Take a gentle 15-minute walk today and remember to stay hydrated! 💚'.obs;

  // Phase 5.1B Extended Dashboard State
  var lastSyncedTime = 'Just now'.obs;
  var isOffline = false.obs;
  var isSyncing = false.obs;
  var unreadNotificationsCount = 3.obs;
  var healthSummaryText =
      'Your medicines are being taken regularly. Blood pressure trend is stable and sleep quality improved!'.obs;
  var patientHeight = '172 cm'.obs;
  var patientWeight = '68 kg'.obs;
  var patientBmi = '23.0 (Normal)'.obs;
  var patientMedicalConditions = 'Hypertension, Type 2 Diabetes'.obs;
  var patientInsurance = 'Star Health #SH-882910'.obs;
  var cardOrder = <String>[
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
  ].obs;

  var notificationsList = <Map<String, dynamic>>[
    {
      'id': '1',
      'title': 'Morning Medicine Due',
      'body': 'Time to take Amlodipine 5mg (Before Meal).',
      'category': 'Medicine',
      'timeLabel': 'Today 08:00 AM',
      'isRead': false,
      'timeCategory': 'Today',
    },
    {
      'id': '2',
      'title': 'Doctor Consultation Today',
      'body': 'Upcoming appointment with Dr. Anshika Gupta at 02:30 PM.',
      'category': 'Appointment',
      'timeLabel': 'Today 11:30 AM',
      'isRead': false,
      'timeCategory': 'Today',
    },
    {
      'id': '3',
      'title': 'Lab Report Uploaded',
      'body': 'Blood Glucose Test report is ready to review.',
      'category': 'Lab Report',
      'timeLabel': 'Yesterday 04:15 PM',
      'isRead': false,
      'timeCategory': 'Yesterday',
    },
    {
      'id': '4',
      'title': 'AI Assistant Tip',
      'body': 'Drink 500ml more water to reach your daily hydration goal.',
      'category': 'AI Suggestion',
      'timeLabel': '3 days ago',
      'isRead': true,
      'timeCategory': 'Older',
    },
  ].obs;

  var activityFeed = <Map<String, dynamic>>[
    {
      'title': 'Amlodipine 5mg Taken',
      'type': 'Medicine Taken',
      'time': 'Today 07:35 AM',
      'icon': Icons.check_circle_rounded,
      'color': Color(0xFF16833D),
    },
    {
      'title': 'Voice Mood Analysis Completed',
      'type': 'Voice Mood Detection',
      'time': 'Today 08:10 AM',
      'icon': Icons.mic_rounded,
      'color': Colors.purple,
    },
    {
      'title': 'Appointment Confirmed',
      'type': 'Doctor Appointment',
      'time': 'Yesterday 06:00 PM',
      'icon': Icons.event_available_rounded,
      'color': Color(0xFF005014),
    },
    {
      'title': 'Profile Details Updated',
      'type': 'Profile Updated',
      'time': '2 days ago',
      'icon': Icons.person_rounded,
      'color': Colors.teal,
    },
  ].obs;

  void markNotificationAsRead(String id) {
    for (var n in notificationsList) {
      if (n['id'] == id && n['isRead'] == false) {
        n['isRead'] = true;
        if (unreadNotificationsCount.value > 0) {
          unreadNotificationsCount.value--;
        }
      }
    }
    notificationsList.refresh();
  }

  void markAllNotificationsAsRead() {
    for (var n in notificationsList) {
      n['isRead'] = true;
    }
    unreadNotificationsCount.value = 0;
    notificationsList.refresh();
  }

  void addActivity(String title, String type, IconData icon, Color color) {
    activityFeed.insert(0, {
      'title': title,
      'type': type,
      'time': 'Just now',
      'icon': icon,
      'color': color,
    });
    activityFeed.refresh();
  }

  void updateSyncStatus(bool syncing, {bool offline = false}) {
    isSyncing.value = syncing;
    isOffline.value = offline;
    if (!syncing) {
      final now = DateTime.now();
      lastSyncedTime.value =
          '${now.hour}:${now.minute.toString().padLeft(2, '0')} ${now.hour >= 12 ? 'PM' : 'AM'}';
    }
  }


  void saveCardOrder(List<String> newOrder) async {
    cardOrder.value = List.from(newOrder);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList('dashboard_card_order', newOrder);
      debugPrint('Dashboard card order saved to SharedPreferences: $newOrder');
    } catch (e) {
      debugPrint('Error saving card order: $e');
    }
  }

  Future<void> loadCardOrder() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getStringList('dashboard_card_order');
      if (saved != null && saved.isNotEmpty) {
        cardOrder.value = saved;
        debugPrint('Restored card order from SharedPreferences: $saved');
      }
    } catch (e) {
      debugPrint('Error loading card order: $e');
    }
  }

  void recalculateDynamicState({
    required int takenMedicines,
    required int totalMedicines,
    required int missedCount,
    required bool isAppointmentToday,
  }) {
    // 1. Calculate dynamic health score
    final scoreResult = HealthScoreService.calculateHealthScore(
      takenMedicines: takenMedicines,
      totalMedicines: totalMedicines,
      missedMedicinesCount: missedCount,
      waterIntakeLiters: waterIntakeLiters.value,
      waterTargetLiters: waterTargetLiters.value,
      sleepHours: sleepHours.value,
      moodState: moodState.value,
      heartRateBpm: heartRateBpm.value,
      dailyGoalsCompleted: dailyGoalsCompleted.value,
      dailyGoalsTotal: dailyGoalsTotal.value,
      hasActiveEmergencyAlert: false,
    );

    healthScore.value = scoreResult.score;

    // 2. Evaluate layout priority
    final prioritized = DashboardPriorityEngine.calculatePriorityOrder(
      hasEmergencyAlert: false,
      hasMissedMedicines: missedCount > 0,
      waterRatio: waterIntakeLiters.value / waterTargetLiters.value,
      isAppointmentToday: isAppointmentToday,
      moodState: moodState.value,
      currentOrder: cardOrder,
    );

    cardOrder.value = prioritized;
    cardOrder.refresh();
  }


  void addWaterIntake(double amountLiters) {
    waterIntakeLiters.value =
        (waterIntakeLiters.value + amountLiters).clamp(0.0, 5.0);
    addActivity('Added 250ml Water', 'Hydration', Icons.water_drop_rounded, Colors.teal);
    update();
  }

  void updateMood(String newMood) {
    moodState.value = newMood;
    addActivity('Mood Logged: $newMood', 'Mood Tracker', Icons.emoji_emotions_rounded, Colors.amber.shade800);
    update();
  }


  void set_patient_name(String name) {
    patient_name.value = name;
  }

  void set_patient_email(String name) {
    patient_email.value = name;
  }

  void gegstartedclickstatechange() {
    getstartedclicked.value = true;
  }

  void sidebarclicked() {
    getstartedclicked.value = false;
  }

  void set_patient_ID(String name) {
    patient_ID.value = name;
  }

  void set_patient_dob(String dob) {
    patient_dob.value = dob;
  }

  void set_patient_age(String age) {
    patient_age.value = age;
  }

  void set_patient_phonenumber(String phonenumber) {
    patient_phonenumber.value = phonenumber;
  }

  void set_patient_blood_group(String blood_group) {
    patient_blood_group.value = blood_group;
  }

  void Setsize(double size) {
    this.size = size;
    update();
  }
}

