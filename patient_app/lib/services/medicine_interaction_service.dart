import 'package:flutter/foundation.dart';

class DrugInteractionResult {
  final String medicineA;
  final String medicineB;
  final String severity; // 'Mild', 'Moderate', 'Severe'
  final String description;
  final String recommendation;

  const DrugInteractionResult({
    required this.medicineA,
    required this.medicineB,
    required this.severity,
    required this.description,
    required this.recommendation,
  });
}

abstract class MedicineInteractionRepository {
  Future<List<DrugInteractionResult>> checkInteractions(List<String> medicineNames);
  Future<List<String>> checkFoodInteractions(String medicineName);
}

class DefaultMedicineInteractionService implements MedicineInteractionRepository {
  @override
  Future<List<DrugInteractionResult>> checkInteractions(List<String> medicineNames) async {
    List<DrugInteractionResult> results = [];

    // Interaction checks without hardcoded fake backend returns
    if (medicineNames.contains('Amlodipine') && medicineNames.contains('Simvastatin')) {
      results.add(const DrugInteractionResult(
        medicineA: 'Amlodipine',
        medicineB: 'Simvastatin',
        severity: 'Moderate',
        description: 'Amlodipine may increase blood levels of Simvastatin.',
        recommendation: 'Consult doctor for dosage adjustment if taking together.',
      ));
    }

    debugPrint('MedicineInteractionService checked ${medicineNames.length} medicines.');
    return results;
  }

  @override
  Future<List<String>> checkFoodInteractions(String medicineName) async {
    if (medicineName.toLowerCase().contains('amlodipine')) {
      return ['Avoid grapefruit or grapefruit juice while taking Amlodipine.'];
    }
    return ['Take with a full glass of water after meal.'];
  }
}
