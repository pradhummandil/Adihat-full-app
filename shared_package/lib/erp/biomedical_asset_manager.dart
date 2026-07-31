import 'package:flutter/foundation.dart';

enum BiomedicalEquipmentType {
  mri,
  ct,
  xray,
  ventilator,
  ecg,
  defibrillator,
  ultrasound,
  infusionPump,
  patientMonitor,
}

class ServiceHistoryLog {
  final String logId;
  final String assetId;
  final String serviceType; // Preventive Maintenance, Calibration, Breakdown Repair
  final String technicianName;
  final String notes;
  final DateTime serviceDate;

  ServiceHistoryLog({
    required this.logId,
    required this.assetId,
    required this.serviceType,
    required this.technicianName,
    required this.notes,
    required this.serviceDate,
  });

  Map<String, dynamic> toJson() => {
        'logId': logId,
        'assetId': assetId,
        'serviceType': serviceType,
        'technicianName': technicianName,
        'notes': notes,
        'serviceDate': serviceDate.toIso8601String(),
      };
}

class BiomedicalAsset {
  final String assetId;
  final String equipmentName;
  final BiomedicalEquipmentType equipmentType;
  final String departmentId;
  final String serialNumber;
  final String equipmentStatus; // operational, under_maintenance, calibration_due, decommissioned
  final DateTime nextMaintenanceDueDate;
  final DateTime warrantyExpiryDate;
  final DateTime lastCalibrationDate;
  final String calibrationStatus; // PASS, FAIL, DUE
  final String amcVendor;
  final String amcContractNumber;
  final DateTime amcExpiryDate;

  BiomedicalAsset({
    required this.assetId,
    required this.equipmentName,
    required this.equipmentType,
    required this.departmentId,
    required this.serialNumber,
    required this.equipmentStatus,
    required this.nextMaintenanceDueDate,
    required this.warrantyExpiryDate,
    required this.lastCalibrationDate,
    required this.calibrationStatus,
    required this.amcVendor,
    required this.amcContractNumber,
    required this.amcExpiryDate,
  });

  Map<String, dynamic> toJson() => {
        'assetId': assetId,
        'equipmentName': equipmentName,
        'equipmentType': equipmentType.name,
        'departmentId': departmentId,
        'serialNumber': serialNumber,
        'equipmentStatus': equipmentStatus,
        'nextMaintenanceDueDate': nextMaintenanceDueDate.toIso8601String(),
        'warrantyExpiryDate': warrantyExpiryDate.toIso8601String(),
        'lastCalibrationDate': lastCalibrationDate.toIso8601String(),
        'calibrationStatus': calibrationStatus,
        'amcVendor': amcVendor,
        'amcContractNumber': amcContractNumber,
        'amcExpiryDate': amcExpiryDate.toIso8601String(),
      };
}

class BiomedicalAssetManager {
  static final List<ServiceHistoryLog> _serviceLogs = [];

  static Future<ServiceHistoryLog> logBiomedicalService({
    required String assetId,
    required String serviceType,
    required String technicianName,
    required String notes,
  }) async {
    final logId = 'SVC-${DateTime.now().millisecondsSinceEpoch}';
    final log = ServiceHistoryLog(
      logId: logId,
      assetId: assetId,
      serviceType: serviceType,
      technicianName: technicianName,
      notes: notes,
      serviceDate: DateTime.now(),
    );

    _serviceLogs.add(log);
    debugPrint('BiomedicalAssetManager: Logged $serviceType for Asset $assetId by $technicianName');
    return log;
  }

  static List<ServiceHistoryLog> getAssetServiceHistory(String assetId) {
    return _serviceLogs.where((l) => l.assetId == assetId).toList();
  }
}
