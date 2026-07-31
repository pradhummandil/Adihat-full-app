import 'package:cloud_firestore/cloud_firestore.dart';

class TestResultItem {
  final String testParameter; // e.g. HbA1c, Hemoglobin
  final String observedValue; // e.g. 7.2
  final String unit; // e.g. %
  final String referenceRange; // e.g. 4.0 - 5.6
  final bool isAbnormal;
  final bool isCritical;

  const TestResultItem({
    required this.testParameter,
    required this.observedValue,
    required this.unit,
    required this.referenceRange,
    required this.isAbnormal,
    required this.isCritical,
  });

  Map<String, dynamic> toMap() {
    return {
      'testParameter': testParameter,
      'observedValue': observedValue,
      'unit': unit,
      'referenceRange': referenceRange,
      'isAbnormal': isAbnormal,
      'isCritical': isCritical,
    };
  }

  factory TestResultItem.fromMap(Map<String, dynamic> map) {
    return TestResultItem(
      testParameter: map['testParameter'] ?? 'Parameter',
      observedValue: map['observedValue'] ?? '0.0',
      unit: map['unit'] ?? '',
      referenceRange: map['referenceRange'] ?? '',
      isAbnormal: map['isAbnormal'] ?? false,
      isCritical: map['isCritical'] ?? false,
    );
  }
}

class LabOrderModel {
  final String orderId;
  final String patientId;
  final String patientName;
  final String requestingDoctor;
  final String department; // Hematology, Biochemistry, etc.
  final String priority; // Normal, Priority, Emergency
  final List<String> requestedTests;
  final String status; // 'Requested', 'Sample Collected', 'Processing', 'Report Ready'

  const LabOrderModel({
    required this.orderId,
    required this.patientId,
    required this.patientName,
    required this.requestingDoctor,
    required this.department,
    required this.priority,
    required this.requestedTests,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'orderId': orderId,
      'patientId': patientId,
      'patientName': patientName,
      'requestingDoctor': requestingDoctor,
      'department': department,
      'priority': priority,
      'requestedTests': requestedTests,
      'status': status,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  factory LabOrderModel.fromMap(Map<String, dynamic> map, String id) {
    return LabOrderModel(
      orderId: id,
      patientId: map['patientId'] ?? 'PADHE35100',
      patientName: map['patientName'] ?? 'Patient',
      requestingDoctor: map['requestingDoctor'] ?? 'Dr. John',
      department: map['department'] ?? 'Biochemistry',
      priority: map['priority'] ?? 'Normal',
      requestedTests: List<String>.from(map['requestedTests'] ?? ['HbA1c']),
      status: map['status'] ?? 'Requested',
    );
  }
}

class LabReportModel {
  final String reportId;
  final String orderId;
  final String patientId;
  final String patientName;
  final String doctorName;
  final String department;
  final List<TestResultItem> results;
  final String pathologistSignature;
  final bool hasCriticalValues;
  final String aiSummary;

  const LabReportModel({
    required this.reportId,
    required this.orderId,
    required this.patientId,
    required this.patientName,
    required this.doctorName,
    required this.department,
    required this.results,
    required this.pathologistSignature,
    required this.hasCriticalValues,
    required this.aiSummary,
  });

  Map<String, dynamic> toMap() {
    return {
      'reportId': reportId,
      'orderId': orderId,
      'patientId': patientId,
      'patientName': patientName,
      'doctorName': doctorName,
      'department': department,
      'results': results.map((r) => r.toMap()).toList(),
      'pathologistSignature': pathologistSignature,
      'hasCriticalValues': hasCriticalValues,
      'aiSummary': aiSummary,
      'validatedAt': FieldValue.serverTimestamp(),
    };
  }

  factory LabReportModel.fromMap(Map<String, dynamic> map, String id) {
    return LabReportModel(
      reportId: id,
      orderId: map['orderId'] ?? '',
      patientId: map['patientId'] ?? 'PADHE35100',
      patientName: map['patientName'] ?? 'Patient',
      doctorName: map['doctorName'] ?? 'Dr. John',
      department: map['department'] ?? 'Biochemistry',
      results: (map['results'] as List? ?? [])
          .map((r) => TestResultItem.fromMap(r))
          .toList(),
      pathologistSignature: map['pathologistSignature'] ?? 'Dr. S. K. Roy (MD Path)',
      hasCriticalValues: map['hasCriticalValues'] ?? false,
      aiSummary: map['aiSummary'] ?? 'Report results within parameters.',
    );
  }
}
