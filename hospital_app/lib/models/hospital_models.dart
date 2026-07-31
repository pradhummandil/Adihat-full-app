import 'package:cloud_firestore/cloud_firestore.dart';

enum StaffRole { hospitalAdmin, receptionist, nurse, wardStaff, departmentHead }

class BedModel {
  final String bedId;
  final String bedNumber;
  final String wardName; // 'ICU', 'General Ward', 'Private Room', 'Deluxe', 'Emergency'
  final String status; // 'Available', 'Occupied', 'Cleaning', 'Reserved', 'Maintenance'
  final String? patientId;
  final String? patientName;

  const BedModel({
    required this.bedId,
    required this.bedNumber,
    required this.wardName,
    required this.status,
    this.patientId,
    this.patientName,
  });

  Map<String, dynamic> toMap() {
    return {
      'bedId': bedId,
      'bedNumber': bedNumber,
      'wardName': wardName,
      'status': status,
      'patientId': patientId,
      'patientName': patientName,
      'lastUpdated': FieldValue.serverTimestamp(),
    };
  }

  factory BedModel.fromMap(Map<String, dynamic> map, String id) {
    return BedModel(
      bedId: id,
      bedNumber: map['bedNumber'] ?? 'B-101',
      wardName: map['wardName'] ?? 'General Ward',
      status: map['status'] ?? 'Available',
      patientId: map['patientId'],
      patientName: map['patientName'],
    );
  }
}

class AdmissionModel {
  final String admissionId;
  final String patientId;
  final String patientName;
  final String admissionType; // 'OPD', 'IPD', 'Emergency'
  final String department;
  final String bedNumber;
  final String attendingDoctor;
  final String admissionDate;
  final String status; // 'Admitted', 'Discharged', 'Transferred'

  const AdmissionModel({
    required this.admissionId,
    required this.patientId,
    required this.patientName,
    required this.admissionType,
    required this.department,
    required this.bedNumber,
    required this.attendingDoctor,
    required this.admissionDate,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'admissionId': admissionId,
      'patientId': patientId,
      'patientName': patientName,
      'admissionType': admissionType,
      'department': department,
      'bedNumber': bedNumber,
      'attendingDoctor': attendingDoctor,
      'admissionDate': admissionDate,
      'status': status,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  factory AdmissionModel.fromMap(Map<String, dynamic> map, String id) {
    return AdmissionModel(
      admissionId: id,
      patientId: map['patientId'] ?? 'PADHE35100',
      patientName: map['patientName'] ?? 'Patient',
      admissionType: map['admissionType'] ?? 'IPD',
      department: map['department'] ?? 'Cardiology',
      bedNumber: map['bedNumber'] ?? 'ICU-04',
      attendingDoctor: map['attendingDoctor'] ?? 'Dr. John',
      admissionDate: map['admissionDate'] ?? 'Today',
      status: map['status'] ?? 'Admitted',
    );
  }
}

class SurgeryModel {
  final String surgeryId;
  final String otRoom;
  final String patientName;
  final String patientId;
  final String leadSurgeon;
  final String procedureName;
  final String scheduledTime;
  final String status; // 'Scheduled', 'In Progress', 'Completed'

  const SurgeryModel({
    required this.surgeryId,
    required this.otRoom,
    required this.patientName,
    required this.patientId,
    required this.leadSurgeon,
    required this.procedureName,
    required this.scheduledTime,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'surgeryId': surgeryId,
      'otRoom': otRoom,
      'patientName': patientName,
      'patientId': patientId,
      'leadSurgeon': leadSurgeon,
      'procedureName': procedureName,
      'scheduledTime': scheduledTime,
      'status': status,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  factory SurgeryModel.fromMap(Map<String, dynamic> map, String id) {
    return SurgeryModel(
      surgeryId: id,
      otRoom: map['otRoom'] ?? 'OT-1',
      patientName: map['patientName'] ?? 'Patient',
      patientId: map['patientId'] ?? 'PADHE35100',
      leadSurgeon: map['leadSurgeon'] ?? 'Dr. John',
      procedureName: map['procedureName'] ?? 'Coronary Angioplasty',
      scheduledTime: map['scheduledTime'] ?? '02:00 PM',
      status: map['status'] ?? 'Scheduled',
    );
  }
}
