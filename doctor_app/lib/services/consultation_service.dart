import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class PrescriptionItem {
  final String medicineName;
  final String dosage; // e.g. 500mg
  final bool morning;
  final bool afternoon;
  final bool evening;
  final bool night;
  final bool beforeMeal;
  final int durationDays;
  final String instructions;

  const PrescriptionItem({
    required this.medicineName,
    required this.dosage,
    this.morning = false,
    this.afternoon = false,
    this.evening = false,
    this.night = false,
    this.beforeMeal = false,
    required this.durationDays,
    required this.instructions,
  });

  Map<String, dynamic> toMap() {
    return {
      'medicineName': medicineName,
      'dosage': dosage,
      'timing': {
        'morning': morning,
        'afternoon': afternoon,
        'evening': evening,
        'night': night,
        'beforeMeal': beforeMeal,
      },
      'durationDays': durationDays,
      'instructions': instructions,
    };
  }
}

class ConsultationRecord {
  final String consultationId;
  final String patientId;
  final String doctorId;
  final String doctorName;
  final String chiefComplaint;
  final String observations;
  final String diagnosis;
  final Map<String, dynamic> vitals;
  final List<PrescriptionItem> prescriptions;
  final String followUpDate;
  final List<String> recommendedTests;
  final String doctorNotes;

  const ConsultationRecord({
    required this.consultationId,
    required this.patientId,
    required this.doctorId,
    required this.doctorName,
    required this.chiefComplaint,
    required this.observations,
    required this.diagnosis,
    required this.vitals,
    required this.prescriptions,
    required this.followUpDate,
    required this.recommendedTests,
    required this.doctorNotes,
  });

  Map<String, dynamic> toMap() {
    return {
      'consultationId': consultationId,
      'patientId': patientId,
      'doctorId': doctorId,
      'doctorName': doctorName,
      'chiefComplaint': chiefComplaint,
      'observations': observations,
      'diagnosis': diagnosis,
      'vitals': vitals,
      'prescriptions': prescriptions.map((p) => p.toMap()).toList(),
      'followUpDate': followUpDate,
      'recommendedTests': recommendedTests,
      'doctorNotes': doctorNotes,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }
}

class ConsultationService {
  /// Saves consultation record to Firestore `consultations` & `prescriptions`
  static Future<bool> saveConsultation(ConsultationRecord record) async {
    try {
      final firestore = FirebaseFirestore.instance;

      // 1. Save to `consultations` collection
      await firestore
          .collection('consultations')
          .doc(record.consultationId)
          .set(record.toMap());

      // 2. Save prescription record to `prescriptions` collection
      if (record.prescriptions.isNotEmpty) {
        await firestore
            .collection('prescriptions')
            .doc('RX-${record.consultationId}')
            .set({
          'prescriptionId': 'RX-${record.consultationId}',
          'consultationId': record.consultationId,
          'patientId': record.patientId,
          'doctorId': record.doctorId,
          'doctorName': record.doctorName,
          'medicines': record.prescriptions.map((p) => p.toMap()).toList(),
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      // 3. Save doctor notes to `doctor_notes` collection
      if (record.doctorNotes.isNotEmpty) {
        await firestore
            .collection('doctor_notes')
            .doc('NOTE-${record.consultationId}')
            .set({
          'noteId': 'NOTE-${record.consultationId}',
          'patientId': record.patientId,
          'doctorId': record.doctorId,
          'notes': record.doctorNotes,
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      debugPrint('Consultation ${record.consultationId} saved successfully.');
      return true;
    } catch (e) {
      debugPrint('Error saving consultation: $e');
      return false;
    }
  }
}
