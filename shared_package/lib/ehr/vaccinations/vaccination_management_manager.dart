import 'package:flutter/foundation.dart';

enum VaccineCategory { childhood, adult, travel, booster }

class DetailedVaccineRecord {
  final String vaccineId;
  final String patientId; // PADHxxxxxx
  final String vaccineName; // COVID-19 mRNA, Influenza, Hepatitis B, Yellow Fever, MMR
  final VaccineCategory category;
  final String doseNumber; // Dose 1, Dose 2, Booster 1
  final DateTime administeredDate;
  final DateTime? nextBoosterDueDate;
  final String administeringFacility;
  final String batchLotNumber;
  final String certificatePdfUrl;
  final bool isCompleted;

  DetailedVaccineRecord({
    required this.vaccineId,
    required this.patientId,
    required this.vaccineName,
    required this.category,
    required this.doseNumber,
    required this.administeredDate,
    this.nextBoosterDueDate,
    required this.administeringFacility,
    required this.batchLotNumber,
    required this.certificatePdfUrl,
    required this.isCompleted,
  });

  Map<String, dynamic> toJson() => {
        'vaccineId': vaccineId,
        'patientId': patientId,
        'vaccineName': vaccineName,
        'category': category.name,
        'doseNumber': doseNumber,
        'administeredDate': administeredDate.toIso8601String(),
        'nextBoosterDueDate': nextBoosterDueDate?.toIso8601String(),
        'administeringFacility': administeringFacility,
        'batchLotNumber': batchLotNumber,
        'certificatePdfUrl': certificatePdfUrl,
        'isCompleted': isCompleted,
      };
}

class VaccinationManagementManager {
  static Future<List<DetailedVaccineRecord>> getPatientVaccineHistory(String patientId) async {
    debugPrint('VaccinationManagementManager: Fetching vaccination history & certificates for $patientId');

    return [
      DetailedVaccineRecord(
        vaccineId: 'VAC-101',
        patientId: patientId,
        vaccineName: 'COVID-19 mRNA Booster',
        category: VaccineCategory.booster,
        doseNumber: 'Booster 1',
        administeredDate: DateTime.now().subtract(const Duration(days: 120)),
        nextBoosterDueDate: DateTime.now().add(const Duration(days: 245)),
        administeringFacility: 'ADIHAT Central Super Specialty Hospital',
        batchLotNumber: 'LOT-99824',
        certificatePdfUrl: 'https://storage.adihat.health/vaccines/certificates/VAC-101.pdf',
        isCompleted: true,
      ),
      DetailedVaccineRecord(
        vaccineId: 'VAC-102',
        patientId: patientId,
        vaccineName: 'Influenza Annual Quadrivalent',
        category: VaccineCategory.adult,
        doseNumber: 'Annual 2026',
        administeredDate: DateTime.now().subtract(const Duration(days: 360)),
        nextBoosterDueDate: DateTime.now().subtract(const Duration(days: 5)),
        administeringFacility: 'ADIHAT City Metro Hospital',
        batchLotNumber: 'LOT-77102',
        certificatePdfUrl: 'https://storage.adihat.health/vaccines/certificates/VAC-102.pdf',
        isCompleted: true,
      ),
      DetailedVaccineRecord(
        vaccineId: 'VAC-103',
        patientId: patientId,
        vaccineName: 'Yellow Fever International Travel Vaccine',
        category: VaccineCategory.travel,
        doseNumber: 'Single Dose',
        administeredDate: DateTime.now().add(const Duration(days: 14)),
        nextBoosterDueDate: null,
        administeringFacility: 'ADIHAT International Travel Clinic',
        batchLotNumber: 'PENDING_ADMINISTRATION',
        certificatePdfUrl: '',
        isCompleted: false,
      ),
    ];
  }
}
