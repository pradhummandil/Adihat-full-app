class EcosystemOverviewModel {
  final int totalPatients;
  final int totalDoctors;
  final int totalHospitals;
  final int totalLabs;
  final int totalPharmacies;
  final int activeAmbulances;
  final int totalAppointments;
  final int totalEmergencies;
  final double totalRevenue;
  final int aiRequestsToday;

  const EcosystemOverviewModel({
    required this.totalPatients,
    required this.totalDoctors,
    required this.totalHospitals,
    required this.totalLabs,
    required this.totalPharmacies,
    required this.activeAmbulances,
    this.totalAppointments = 0,
    this.totalEmergencies = 0,
    this.totalRevenue = 0.0,
    this.aiRequestsToday = 0,
  });

  Map<String, dynamic> toJson() => {
        'totalPatients': totalPatients,
        'totalDoctors': totalDoctors,
        'totalHospitals': totalHospitals,
        'totalLabs': totalLabs,
        'totalPharmacies': totalPharmacies,
        'activeAmbulances': activeAmbulances,
        'totalAppointments': totalAppointments,
        'totalEmergencies': totalEmergencies,
        'totalRevenue': totalRevenue,
        'aiRequestsToday': aiRequestsToday,
      };
}

class AuditLogModel {
  final String logId;
  final String userId;
  final String role;
  final String action;
  final String module;
  final String details;
  final String timestamp;

  const AuditLogModel({
    required this.logId,
    required this.userId,
    required this.role,
    required this.action,
    required this.module,
    required this.details,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() => {
        'logId': logId,
        'userId': userId,
        'role': role,
        'action': action,
        'module': module,
        'details': details,
        'timestamp': timestamp,
      };

  factory AuditLogModel.fromMap(Map<String, dynamic> map, String id) {
    return AuditLogModel(
      logId: id,
      userId: map['userId'] ?? 'SYSTEM',
      role: map['role'] ?? 'Admin',
      action: map['action'] ?? 'LOG',
      module: map['module'] ?? 'System',
      details: map['details'] ?? 'Audit log entry',
      timestamp: map['timestamp'] ?? 'Just now',
    );
  }
}
