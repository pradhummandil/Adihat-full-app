import 'package:cloud_firestore/cloud_firestore.dart';

class PatientModel {
  final String patientId; // PADHxxxxxx
  final String name;
  final String email;
  final String phone;
  final String bloodGroup;
  final int age;
  final String gender;
  final List<String> chronicConditions;
  final List<String> allergies;
  final int healthScore;

  const PatientModel({
    required this.patientId,
    required this.name,
    required this.email,
    required this.phone,
    required this.bloodGroup,
    required this.age,
    required this.gender,
    required this.chronicConditions,
    required this.allergies,
    required this.healthScore,
  });

  Map<String, dynamic> toMap() {
    return {
      'patientId': patientId,
      'name': name,
      'email': email,
      'phone': phone,
      'bloodGroup': bloodGroup,
      'age': age,
      'gender': gender,
      'chronicConditions': chronicConditions,
      'allergies': allergies,
      'healthScore': healthScore,
      'lastUpdated': FieldValue.serverTimestamp(),
    };
  }

  factory PatientModel.fromMap(Map<String, dynamic> map, String id) {
    return PatientModel(
      patientId: id,
      name: map['name'] ?? 'Patient',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      bloodGroup: map['bloodGroup'] ?? 'O+',
      age: map['age'] ?? 30,
      gender: map['gender'] ?? 'Male',
      chronicConditions: List<String>.from(map['chronicConditions'] ?? []),
      allergies: List<String>.from(map['allergies'] ?? []),
      healthScore: map['healthScore'] ?? 85,
    );
  }
}

class DoctorModel {
  final String doctorId;
  final String name;
  final String specialty;
  final String hospitalName;
  final String rating;
  final bool isAvailable;

  const DoctorModel({
    required this.doctorId,
    required this.name,
    required this.specialty,
    required this.hospitalName,
    required this.rating,
    required this.isAvailable,
  });

  Map<String, dynamic> toMap() {
    return {
      'doctorId': doctorId,
      'name': name,
      'specialty': specialty,
      'hospitalName': hospitalName,
      'rating': rating,
      'isAvailable': isAvailable,
    };
  }

  factory DoctorModel.fromMap(Map<String, dynamic> map, String id) {
    return DoctorModel(
      doctorId: id,
      name: map['name'] ?? 'Doctor',
      specialty: map['specialty'] ?? 'General Physician',
      hospitalName: map['hospitalName'] ?? 'ADIHAT Hospital',
      rating: map['rating'] ?? '4.9',
      isAvailable: map['isAvailable'] ?? true,
    );
  }
}

class UnifiedAppointmentModel {
  final String appointmentId;
  final String patientId;
  final String patientName;
  final String doctorId;
  final String doctorName;
  final String date;
  final String timeSlot;
  final String consultationType;
  final String status;

  const UnifiedAppointmentModel({
    required this.appointmentId,
    required this.patientId,
    required this.patientName,
    required this.doctorId,
    required this.doctorName,
    required this.date,
    required this.timeSlot,
    required this.consultationType,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'appointmentId': appointmentId,
      'patientId': patientId,
      'patientName': patientName,
      'doctorId': doctorId,
      'doctorName': doctorName,
      'date': date,
      'timeSlot': timeSlot,
      'consultationType': consultationType,
      'status': status,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  factory UnifiedAppointmentModel.fromMap(Map<String, dynamic> map, String id) {
    return UnifiedAppointmentModel(
      appointmentId: id,
      patientId: map['patientId'] ?? 'PADHE35100',
      patientName: map['patientName'] ?? 'Patient',
      doctorId: map['doctorId'] ?? 'DOC-101',
      doctorName: map['doctorName'] ?? 'Dr. John',
      date: map['date'] ?? 'Today',
      timeSlot: map['timeSlot'] ?? '10:30 AM',
      consultationType: map['consultationType'] ?? 'Physical',
      status: map['status'] ?? 'Pending',
    );
  }
}
