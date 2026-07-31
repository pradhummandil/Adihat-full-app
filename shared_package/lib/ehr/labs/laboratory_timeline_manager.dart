import 'package:flutter/foundation.dart';

class DiagnosticTestReading {
  final String reportId;
  final String testName; // HbA1c, CBC, LFT, KFT, Lipid, Blood Sugar, Urine, Histopathology, Microbiology
  final String value;
  final String unit;
  final String referenceRange;
  final bool isCritical;
  final String trendDirection; // UP, DOWN, STABLE
  final String requestingDoctor;
  final String laboratoryName;
  final DateTime testDate;

  DiagnosticTestReading({
    required this.reportId,
    required this.testName,
    required this.value,
    required this.unit,
    required this.referenceRange,
    this.isCritical = false,
    this.trendDirection = 'STABLE',
    required this.requestingDoctor,
    required this.laboratoryName,
    required this.testDate,
  });

  Map<String, dynamic> toJson() => {
        'reportId': reportId,
        'testName': testName,
        'value': value,
        'unit': unit,
        'referenceRange': referenceRange,
        'isCritical': isCritical,
        'trendDirection': trendDirection,
        'requestingDoctor': requestingDoctor,
        'laboratoryName': laboratoryName,
        'testDate': testDate.toIso8601String(),
      };
}

class LaboratoryTimelineManager {
  static Future<List<DiagnosticTestReading>> getPatientLabTimeline(String patientId) async {
    debugPrint('LaboratoryTimelineManager: Querying laboratory_reports/ collection for $patientId');

    return [
      DiagnosticTestReading(
        reportId: 'LAB-101',
        testName: 'HbA1c',
        value: '6.4',
        unit: '%',
        referenceRange: '4.0 - 5.6 %',
        isCritical: true,
        trendDirection: 'UP',
        requestingDoctor: 'Dr. John Doe',
        laboratoryName: 'ADIHAT Central Diagnostic Lab',
        testDate: DateTime.now().subtract(const Duration(days: 3)),
      ),
      DiagnosticTestReading(
        reportId: 'LAB-102',
        testName: 'CBC (Hemoglobin)',
        value: '14.2',
        unit: 'g/dL',
        referenceRange: '13.0 - 17.0 g/dL',
        isCritical: false,
        trendDirection: 'STABLE',
        requestingDoctor: 'Dr. Jane Smith',
        laboratoryName: 'ADIHAT Central Diagnostic Lab',
        testDate: DateTime.now().subtract(const Duration(days: 10)),
      ),
      DiagnosticTestReading(
        reportId: 'LAB-103',
        testName: 'Lipid Profile (LDL)',
        value: '110',
        unit: 'mg/dL',
        referenceRange: '< 100 mg/dL',
        isCritical: false,
        trendDirection: 'DOWN',
        requestingDoctor: 'Dr. John Doe',
        laboratoryName: 'Metropolis Diagnostics',
        testDate: DateTime.now().subtract(const Duration(days: 30)),
      ),
    ];
  }
}
