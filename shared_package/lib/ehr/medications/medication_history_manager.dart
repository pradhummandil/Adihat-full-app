import 'package:flutter/foundation.dart';

class TrackedMedicationItem {
  final String medicineId;
  final String medicineName;
  final String dosage;
  final String frequency;
  final String status; // active, previous, discontinued
  final String? discontinuationReason;
  final DateTime prescribedDate;

  TrackedMedicationItem({
    required this.medicineId,
    required this.medicineName,
    required this.dosage,
    required this.frequency,
    required this.status,
    this.discontinuationReason,
    required this.prescribedDate,
  });

  Map<String, dynamic> toJson() => {
        'medicineId': medicineId,
        'medicineName': medicineName,
        'dosage': dosage,
        'frequency': frequency,
        'status': status,
        'discontinuationReason': discontinuationReason,
        'prescribedDate': prescribedDate.toIso8601String(),
      };
}

class DrugInteractionWarning {
  final String drugA;
  final String drugB;
  final String severity; // mild, moderate, severe
  final String description;

  DrugInteractionWarning({
    required this.drugA,
    required this.drugB,
    required this.severity,
    required this.description,
  });
}

class MedicationHistoryManager {
  static Future<Map<String, dynamic>> getPatientMedicationHistory(String patientId) async {
    debugPrint('MedicationHistoryManager: Reusing prescriptions/ collection for $patientId');

    final activeMedicines = [
      TrackedMedicationItem(medicineId: 'MED-01', medicineName: 'Amlodipine', dosage: '5mg', frequency: 'Once Daily', status: 'active', prescribedDate: DateTime.now()),
      TrackedMedicationItem(medicineId: 'MED-02', medicineName: 'Metformin', dosage: '500mg', frequency: 'Twice Daily', status: 'active', prescribedDate: DateTime.now()),
    ];

    final discontinuedMedicines = [
      TrackedMedicationItem(medicineId: 'MED-03', medicineName: 'Lisinopril', dosage: '10mg', frequency: 'Once Daily', status: 'discontinued', discontinuationReason: 'Dry Cough Side Effect', prescribedDate: DateTime.now().subtract(const Duration(days: 90))),
    ];

    final interactions = [
      DrugInteractionWarning(drugA: 'Amlodipine', drugB: 'Simvastatin', severity: 'moderate', description: 'Increased risk of myopathy when taken together above 20mg.'),
    ];

    return {
      'patientId': patientId,
      'adherencePercentage': 92.5,
      'currentMedicines': activeMedicines.map((m) => m.toJson()).toList(),
      'discontinuedMedicines': discontinuedMedicines.map((m) => m.toJson()).toList(),
      'drugInteractions': interactions.map((i) => {'drugA': i.drugA, 'drugB': i.drugB, 'severity': i.severity, 'description': i.description}).toList(),
      'refillHistory': [
        {'refillId': 'RF-101', 'medicineName': 'Amlodipine 5mg', 'refillDate': DateTime.now().subtract(const Duration(days: 15)).toIso8601String(), 'status': 'completed'},
      ],
      'doctorModificationsLog': [
        {'modificationId': 'MOD-01', 'doctorId': 'DOC-101', 'details': 'Discontinued Lisinopril 10mg due to cough. Switched to Amlodipine 5mg.', 'timestamp': DateTime.now().toIso8601String()},
      ],
    };
  }
}
