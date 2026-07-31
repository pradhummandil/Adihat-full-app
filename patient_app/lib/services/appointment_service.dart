import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class AppointmentRecord {
  final String appointmentId;
  final String patientId;
  final String patientName;
  final String doctorId;
  final String doctorName;
  final String specialty;
  final String hospitalName;
  final String date;
  final String timeSlot;
  final String consultationType; // 'Video', 'Physical', 'Emergency'
  final String symptoms;
  final String status; // 'Pending', 'Accepted', 'Rejected', 'Cancelled', 'Completed', 'In Progress'
  final String? estimatedWaitTime;
  final String? doctorNote;

  const AppointmentRecord({
    required this.appointmentId,
    required this.patientId,
    required this.patientName,
    required this.doctorId,
    required this.doctorName,
    required this.specialty,
    required this.hospitalName,
    required this.date,
    required this.timeSlot,
    required this.consultationType,
    required this.symptoms,
    required this.status,
    this.estimatedWaitTime,
    this.doctorNote,
  });

  Map<String, dynamic> toMap() {
    return {
      'appointmentId': appointmentId,
      'patientId': patientId,
      'patientName': patientName,
      'doctorId': doctorId,
      'doctorName': doctorName,
      'specialty': specialty,
      'hospitalName': hospitalName,
      'date': date,
      'timeSlot': timeSlot,
      'consultationType': consultationType,
      'symptoms': symptoms,
      'status': status,
      'estimatedWaitTime': estimatedWaitTime,
      'doctorNote': doctorNote,
      'createdAt': FieldValue.serverTimestamp(),
      'lastUpdated': FieldValue.serverTimestamp(),
    };
  }

  factory AppointmentRecord.fromMap(Map<String, dynamic> map, String id) {
    return AppointmentRecord(
      appointmentId: id,
      patientId: map['patientId'] ?? '',
      patientName: map['patientName'] ?? 'Patient',
      doctorId: map['doctorId'] ?? 'DOC-101',
      doctorName: map['doctorName'] ?? 'Dr. John',
      specialty: map['specialty'] ?? 'Cardiologist',
      hospitalName: map['hospitalName'] ?? 'ADIHAT Central Hospital',
      date: map['date'] ?? 'Today',
      timeSlot: map['timeSlot'] ?? '10:30 AM',
      consultationType: map['consultationType'] ?? 'Physical',
      symptoms: map['symptoms'] ?? 'General Checkup',
      status: map['status'] ?? 'Pending',
      estimatedWaitTime: map['estimatedWaitTime'],
      doctorNote: map['doctorNote'],
    );
  }
}

class AppointmentService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Books a new appointment in Firestore `appointments` collection
  static Future<bool> bookAppointment(AppointmentRecord record) async {
    try {
      await _firestore
          .collection('appointments')
          .doc(record.appointmentId)
          .set(record.toMap());

      // Save notification log to `appointment_notifications`
      await _firestore.collection('appointment_notifications').add({
        'appointmentId': record.appointmentId,
        'patientId': record.patientId,
        'doctorId': record.doctorId,
        'title': 'New Appointment Request',
        'message':
            'Appointment booked with ${record.doctorName} for ${record.timeSlot}.',
        'status': 'unread',
        'createdAt': FieldValue.serverTimestamp(),
      });

      debugPrint('Appointment ${record.appointmentId} booked successfully.');
      return true;
    } catch (e) {
      debugPrint('Error booking appointment: $e');
      return false;
    }
  }

  /// Real-time stream of patient appointments
  static Stream<List<AppointmentRecord>> streamPatientAppointments(
      String patientId) {
    return _firestore
        .collection('appointments')
        .where('patientId', isEqualTo: patientId)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => AppointmentRecord.fromMap(doc.data(), doc.id))
            .toList());
  }

  /// Real-time stream of doctor appointments queue
  static Stream<List<AppointmentRecord>> streamDoctorAppointments(
      String doctorId) {
    return _firestore
        .collection('appointments')
        .where('doctorId', isEqualTo: doctorId)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => AppointmentRecord.fromMap(doc.data(), doc.id))
            .toList());
  }

  /// Updates appointment status (Accepted, Rejected, Completed, Cancelled)
  static Future<bool> updateAppointmentStatus(
    String appointmentId,
    String status, {
    String? waitTime,
    String? doctorNote,
  }) async {
    try {
      Map<String, dynamic> updateData = {
        'status': status,
        'lastUpdated': FieldValue.serverTimestamp(),
      };
      if (waitTime != null) updateData['estimatedWaitTime'] = waitTime;
      if (doctorNote != null) updateData['doctorNote'] = doctorNote;

      await _firestore
          .collection('appointments')
          .doc(appointmentId)
          .update(updateData);

      debugPrint('Appointment $appointmentId status updated to $status');
      return true;
    } catch (e) {
      debugPrint('Error updating appointment status: $e');
      return false;
    }
  }
}
