import 'package:cloud_firestore/cloud_firestore.dart';

class AmbulanceFleetModel {
  final String fleetId;
  final String vehicleNumber;
  final String vehicleType; // 'ALS', 'BLS', 'Cardiac', 'Trauma', 'ICU'
  final String status; // 'Available', 'Assigned', 'En Route', 'Maintenance'
  final String driverName;
  final String paramedicName;
  final bool oxygenReady;
  final bool defibrillatorReady;

  const AmbulanceFleetModel({
    required this.fleetId,
    required this.vehicleNumber,
    required this.vehicleType,
    required this.status,
    required this.driverName,
    required this.paramedicName,
    required this.oxygenReady,
    required this.defibrillatorReady,
  });

  Map<String, dynamic> toMap() {
    return {
      'fleetId': fleetId,
      'vehicleNumber': vehicleNumber,
      'vehicleType': vehicleType,
      'status': status,
      'driverName': driverName,
      'paramedicName': paramedicName,
      'oxygenReady': oxygenReady,
      'defibrillatorReady': defibrillatorReady,
      'lastUpdated': FieldValue.serverTimestamp(),
    };
  }

  factory AmbulanceFleetModel.fromMap(Map<String, dynamic> map, String id) {
    return AmbulanceFleetModel(
      fleetId: id,
      vehicleNumber: map['vehicleNumber'] ?? 'AMB-108',
      vehicleType: map['vehicleType'] ?? 'Cardiac',
      status: map['status'] ?? 'Available',
      driverName: map['driverName'] ?? 'Rajesh Singh',
      paramedicName: map['paramedicName'] ?? 'Vikram Verma',
      oxygenReady: map['oxygenReady'] ?? true,
      defibrillatorReady: map['defibrillatorReady'] ?? true,
    );
  }
}

class EmergencyRequestModel {
  final String requestId;
  final String patientId;
  final String patientName;
  final String emergencyType; // 'Cardiac', 'Trauma', 'Stroke', 'General'
  final String severityLevel; // 'Critical Level 1', 'Urgent Level 2', 'Level 3'
  final String locationAddress;
  final String status; // 'SOS Triggered', 'Ambulance Assigned', 'En Route', 'Picked Up', 'Delivered'
  final String assignedFleetId;
  final String destinationHospital;
  final String estimatedEta;

  const EmergencyRequestModel({
    required this.requestId,
    required this.patientId,
    required this.patientName,
    required this.emergencyType,
    required this.severityLevel,
    required this.locationAddress,
    required this.status,
    required this.assignedFleetId,
    required this.destinationHospital,
    required this.estimatedEta,
  });

  Map<String, dynamic> toMap() {
    return {
      'requestId': requestId,
      'patientId': patientId,
      'patientName': patientName,
      'emergencyType': emergencyType,
      'severityLevel': severityLevel,
      'locationAddress': locationAddress,
      'status': status,
      'assignedFleetId': assignedFleetId,
      'destinationHospital': destinationHospital,
      'estimatedEta': estimatedEta,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  factory EmergencyRequestModel.fromMap(Map<String, dynamic> map, String id) {
    return EmergencyRequestModel(
      requestId: id,
      patientId: map['patientId'] ?? 'PADHE35100',
      patientName: map['patientName'] ?? 'Prashant Pradhan',
      emergencyType: map['emergencyType'] ?? 'Cardiac',
      severityLevel: map['severityLevel'] ?? 'Critical Level 1',
      locationAddress: map['locationAddress'] ?? 'Sector 4 Highway Crossing',
      status: map['status'] ?? 'SOS Triggered',
      assignedFleetId: map['assignedFleetId'] ?? 'AMB-108',
      destinationHospital: map['destinationHospital'] ?? 'ADIHAT Central Hospital',
      estimatedEta: map['estimatedEta'] ?? '6 mins',
    );
  }
}
