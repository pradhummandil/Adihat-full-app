import 'package:flutter/foundation.dart';

enum DiseaseRegistryCategory {
  diabetes,
  hypertension,
  cancer,
  tuberculosis,
  copd,
  asthma,
  ckd,
  cardiovascular,
  mentalHealth,
  rareDiseases,
}

class PatientDiseaseRegistryEntry {
  final String entryId;
  final String patientId; // PADHxxxxxx
  final DiseaseRegistryCategory category;
  final String icd10Code;
  final DateTime onsetDate;
  final String severity; // MILD, MODERATE, SEVERE, CRITICAL
  final String currentManagementPlan;
  final DateTime lastReviewedDate;

  PatientDiseaseRegistryEntry({
    required this.entryId,
    required this.patientId,
    required this.category,
    required this.icd10Code,
    required this.onsetDate,
    required this.severity,
    required this.currentManagementPlan,
    required this.lastReviewedDate,
  });

  Map<String, dynamic> toJson() => {
        'entryId': entryId,
        'patientId': patientId,
        'category': category.name,
        'icd10Code': icd10Code,
        'onsetDate': onsetDate.toIso8601String(),
        'severity': severity,
        'currentManagementPlan': currentManagementPlan,
        'lastReviewedDate': lastReviewedDate.toIso8601String(),
      };
}

class DiseaseRegistryManager {
  static final List<PatientDiseaseRegistryEntry> _longitudinalRegistries = [];

  static Future<PatientDiseaseRegistryEntry> registerPatientDisease({
    required String patientId,
    required DiseaseRegistryCategory category,
    required String icd10Code,
    required String severity,
    required String managementPlan,
  }) async {
    final entryId = 'REG-ENTRY-${DateTime.now().millisecondsSinceEpoch}';
    final entry = PatientDiseaseRegistryEntry(
      entryId: entryId,
      patientId: patientId,
      category: category,
      icd10Code: icd10Code,
      onsetDate: DateTime.now().subtract(const Duration(days: 90)),
      severity: severity,
      currentManagementPlan: managementPlan,
      lastReviewedDate: DateTime.now(),
    );

    _longitudinalRegistries.add(entry);
    debugPrint('DiseaseRegistryManager: Registered ${category.name.toUpperCase()} ($icd10Code) for patient $patientId');
    return entry;
  }

  static List<PatientDiseaseRegistryEntry> getPatientDiseaseRegistries(String patientId) {
    return _longitudinalRegistries.where((r) => r.patientId == patientId).toList();
  }
}
