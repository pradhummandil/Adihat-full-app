import 'package:flutter/foundation.dart';
import '../../ai/ai_engine.dart';

class VaccineRecord {
  final String vaccineId;
  final String vaccineName; // COVID-19, Influenza, Hepatitis B, HPV, Childhood Polio
  final DateTime administeredDate;
  final DateTime? nextBoosterDueDate;
  final bool isBoosterOverdue;

  VaccineRecord({
    required this.vaccineId,
    required this.vaccineName,
    required this.administeredDate,
    this.nextBoosterDueDate,
    this.isBoosterOverdue = false,
  });

  Map<String, dynamic> toJson() => {
        'vaccineId': vaccineId,
        'vaccineName': vaccineName,
        'administeredDate': administeredDate.toIso8601String(),
        'nextBoosterDueDate': nextBoosterDueDate?.toIso8601String(),
        'isBoosterOverdue': isBoosterOverdue,
      };
}

class HealthScreeningRecord {
  final String screeningId;
  final String screeningType; // Cancer Screening, Heart Screening, Diabetes Screening
  final DateTime lastCompletedDate;
  final DateTime nextRecommendedDate;
  final String status; // Up-to-date, Due Soon, Overdue

  HealthScreeningRecord({
    required this.screeningId,
    required this.screeningType,
    required this.lastCompletedDate,
    required this.nextRecommendedDate,
    required this.status,
  });

  Map<String, dynamic> toJson() => {
        'screeningId': screeningId,
        'screeningType': screeningType,
        'lastCompletedDate': lastCompletedDate.toIso8601String(),
        'nextRecommendedDate': nextRecommendedDate.toIso8601String(),
        'status': status,
      };
}

class PreventiveHealthManager {
  static Future<Map<String, dynamic>> getPatientPreventiveSummary(String patientId) async {
    debugPrint('PreventiveHealthManager: Fetching immunizations and screening schedules for $patientId');

    final vaccines = [
      VaccineRecord(vaccineId: 'VAC-01', vaccineName: 'COVID-19 mRNA Booster', administeredDate: DateTime.now().subtract(const Duration(days: 300)), nextBoosterDueDate: DateTime.now().add(const Duration(days: 65))),
      VaccineRecord(vaccineId: 'VAC-02', vaccineName: 'Influenza Annual Quadrivalent', administeredDate: DateTime.now().subtract(const Duration(days: 400)), nextBoosterDueDate: DateTime.now().subtract(const Duration(days: 35)), isBoosterOverdue: true),
      VaccineRecord(vaccineId: 'VAC-03', vaccineName: 'Hepatitis B 3-Dose Series', administeredDate: DateTime.now().subtract(const Duration(days: 1000))),
      VaccineRecord(vaccineId: 'VAC-04', vaccineName: 'HPV 9-Valent', administeredDate: DateTime.now().subtract(const Duration(days: 800))),
    ];

    final screenings = [
      HealthScreeningRecord(screeningId: 'SCR-01', screeningType: 'Annual Cardiovascular Risk Screening', lastCompletedDate: DateTime.now().subtract(const Duration(days: 180)), nextRecommendedDate: DateTime.now().add(const Duration(days: 185)), status: 'Up-to-date'),
      HealthScreeningRecord(screeningId: 'SCR-02', screeningType: 'Type 2 Diabetes Screening (HbA1c)', lastCompletedDate: DateTime.now().subtract(const Duration(days: 90)), nextRecommendedDate: DateTime.now().add(const Duration(days: 90)), status: 'Up-to-date'),
      HealthScreeningRecord(screeningId: 'SCR-03', screeningType: 'Colorectal / Cervical Cancer Screening', lastCompletedDate: DateTime.now().subtract(const Duration(days: 700)), nextRecommendedDate: DateTime.now().subtract(const Duration(days: 30)), status: 'Overdue'),
    ];

    final aiReminderPrompt = await EnterpriseAiEngine.queryAi(
      prompt: 'Generate preventive health screening & booster vaccination reminders.',
      contextModule: 'Patient',
      patientId: patientId,
    );

    return {
      'patientId': patientId,
      'vaccinations': vaccines.map((v) => v.toJson()).toList(),
      'screenings': screenings.map((s) => s.toJson()).toList(),
      'aiReminderHook': aiReminderPrompt,
    };
  }
}
