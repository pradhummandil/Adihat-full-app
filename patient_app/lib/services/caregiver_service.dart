import 'package:flutter/foundation.dart';

class CaregiverInfo {
  final String caregiverId;
  final String name;
  final String relation;
  final String phone;
  final bool canViewAdherence;
  final bool receiveAlerts;

  const CaregiverInfo({
    required this.caregiverId,
    required this.name,
    required this.relation,
    required this.phone,
    this.canViewAdherence = true,
    this.receiveAlerts = true,
  });
}

abstract class CaregiverRepository {
  Future<List<CaregiverInfo>> getAssignedCaregivers(String patientId);
  Future<bool> sendMissedDoseAlert(String caregiverId, String medicineName);
  Future<bool> requestCaregiverApproval(String refillId);
}

class CaregiverService implements CaregiverRepository {
  @override
  Future<List<CaregiverInfo>> getAssignedCaregivers(String patientId) async {
    debugPrint('CaregiverService fetching caregivers for $patientId');
    return [
      const CaregiverInfo(
        caregiverId: 'cg_01',
        name: 'Primary Family Caregiver',
        relation: 'Son',
        phone: '+91 9876543210',
      ),
    ];
  }

  @override
  Future<bool> sendMissedDoseAlert(String caregiverId, String medicineName) async {
    debugPrint('CaregiverAlert sent to $caregiverId for missed $medicineName');
    return true;
  }

  @override
  Future<bool> requestCaregiverApproval(String refillId) async {
    debugPrint('Caregiver refill approval requested for $refillId');
    return true;
  }
}
