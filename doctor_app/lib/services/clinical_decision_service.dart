import 'package:flutter/foundation.dart';

class ClinicalWarning {
  final String title;
  final String description;
  final String severity; // 'High', 'Moderate', 'Info'
  final String warningType; // 'Interaction', 'Allergy', 'Duplicate', 'Age', 'Organ'

  const ClinicalWarning({
    required this.title,
    required this.description,
    required this.severity,
    required this.warningType,
  });
}

abstract class ClinicalDecisionRepository {
  Future<List<ClinicalWarning>> evaluatePrescription({
    required String patientId,
    required List<String> newMedicines,
    required List<String> currentMedicines,
    required List<String> patientAllergies,
    required int patientAge,
    required bool isPregnant,
  });
}

class ClinicalDecisionService implements ClinicalDecisionRepository {
  @override
  Future<List<ClinicalWarning>> evaluatePrescription({
    required String patientId,
    required List<String> newMedicines,
    required List<String> currentMedicines,
    required List<String> patientAllergies,
    required int patientAge,
    required bool isPregnant,
  }) async {
    List<ClinicalWarning> warnings = [];

    // 1. Drug Interaction Check
    if (newMedicines.contains('Amlodipine') &&
        (currentMedicines.contains('Simvastatin') ||
            newMedicines.contains('Simvastatin'))) {
      warnings.add(const ClinicalWarning(
        title: 'Moderate Drug Interaction',
        description:
            'Amlodipine increases blood serum concentration of Simvastatin.',
        severity: 'Moderate',
        warningType: 'Interaction',
      ));
    }

    // 2. Allergy Warning Check
    for (var med in newMedicines) {
      if (patientAllergies.any(
          (allergy) => med.toLowerCase().contains(allergy.toLowerCase()))) {
        warnings.add(ClinicalWarning(
          title: 'Allergy Alert Triggered',
          description:
              'Patient profile lists allergy matching prescribed medication: $med.',
          severity: 'High',
          warningType: 'Allergy',
        ));
      }
    }

    // 3. Duplicate Therapy Check
    for (var med in newMedicines) {
      if (currentMedicines.contains(med)) {
        warnings.add(ClinicalWarning(
          title: 'Duplicate Medication Warning',
          description:
              'Patient is already taking $med under active prescriptions.',
          severity: 'Moderate',
          warningType: 'Duplicate',
        ));
      }
    }

    debugPrint('ClinicalDecisionService evaluated ${warnings.length} warnings.');
    return warnings;
  }
}
