import 'package:flutter/foundation.dart';

class AppointmentQueueItem {
  final String id;
  final String patientId;
  final String patientName;
  final String timeSlot;
  final String queueType; // 'Emergency', 'Priority', 'Normal', 'Follow-up', 'Video'
  final String status; // 'Waiting', 'In Consultation', 'Completed', 'Cancelled'
  final int waitingMinutes;
  final String chiefComplaint;

  const AppointmentQueueItem({
    required this.id,
    required this.patientId,
    required this.patientName,
    required this.timeSlot,
    required this.queueType,
    required this.status,
    required this.waitingMinutes,
    required this.chiefComplaint,
  });
}

class DoctorDashboardService {
  /// Fetches live appointment queue filtered by queue type or doctor ID
  static Future<List<AppointmentQueueItem>> fetchLiveQueue() async {
    debugPrint('DoctorDashboardService fetching live queue...');
    return [
      const AppointmentQueueItem(
        id: 'APT-101',
        patientId: 'PADHE35100',
        patientName: 'Prashant Pradhan',
        timeSlot: '10:30 AM',
        queueType: 'Emergency',
        status: 'Waiting',
        waitingMinutes: 12,
        chiefComplaint: 'Acute Chest Tightness & High Blood Pressure',
      ),
      const AppointmentQueueItem(
        id: 'APT-102',
        patientId: 'PADH9823A',
        patientName: 'Ramesh Kumar',
        timeSlot: '11:00 AM',
        queueType: 'Priority',
        status: 'Waiting',
        waitingMinutes: 25,
        chiefComplaint: 'Severe Dizziness & Diabetes Follow-up',
      ),
      const AppointmentQueueItem(
        id: 'APT-103',
        patientId: 'PADH4412B',
        patientName: 'Sunita Sharma',
        timeSlot: '11:30 AM',
        queueType: 'Video',
        status: 'Waiting',
        waitingMinutes: 5,
        chiefComplaint: 'Online Prescription Renewal',
      ),
    ];
  }
}
