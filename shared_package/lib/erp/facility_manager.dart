import 'package:flutter/foundation.dart';

class RoomLocation {
  final String roomId;
  final String roomNumber; // R-101, ICU-04, OT-02
  final String floorName; // 1st Floor, 2nd Floor, B1
  final String buildingName; // Main Block, Super Specialty Wing
  final String roomType; // General Ward, Deluxe, ICU, Operating Theater
  final String housekeepingStatus; // CLEAN, DIRTY, SANITIZING, OCCUPIED

  RoomLocation({
    required this.roomId,
    required this.roomNumber,
    required this.floorName,
    required this.buildingName,
    required this.roomType,
    required this.housekeepingStatus,
  });

  Map<String, dynamic> toJson() => {
        'roomId': roomId,
        'roomNumber': roomNumber,
        'floorName': floorName,
        'buildingName': buildingName,
        'roomType': roomType,
        'housekeepingStatus': housekeepingStatus,
      };
}

class FacilityMaintenanceTicket {
  final String ticketId;
  final String location;
  final String issueDescription; // HVAC cooling failure, Plumbing leak, Electrical socket
  final String priority; // LOW, MEDIUM, HIGH, EMERGENCY
  final String status; // OPEN, IN_PROGRESS, RESOLVED
  final DateTime createdAt;

  FacilityMaintenanceTicket({
    required this.ticketId,
    required this.location,
    required this.issueDescription,
    required this.priority,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'ticketId': ticketId,
        'location': location,
        'issueDescription': issueDescription,
        'priority': priority,
        'status': status,
        'createdAt': createdAt.toIso8601String(),
      };
}

class FacilityVisitorPass {
  final String passId;
  final String visitorName;
  final String patientId; // PADHxxxxxx
  final String roomNumber;
  final DateTime validFrom;
  final DateTime validUntil;

  FacilityVisitorPass({
    required this.passId,
    required this.visitorName,
    required this.patientId,
    required this.roomNumber,
    required this.validFrom,
    required this.validUntil,
  });

  Map<String, dynamic> toJson() => {
        'passId': passId,
        'visitorName': visitorName,
        'patientId': patientId,
        'roomNumber': roomNumber,
        'validFrom': validFrom.toIso8601String(),
        'validUntil': validUntil.toIso8601String(),
      };
}

class FacilityManager {
  static Future<FacilityMaintenanceTicket> logMaintenanceTicket({
    required String location,
    required String issue,
    required String priority,
  }) async {
    final ticketId = 'TCK-${DateTime.now().millisecondsSinceEpoch}';
    final ticket = FacilityMaintenanceTicket(
      ticketId: ticketId,
      location: location,
      issueDescription: issue,
      priority: priority,
      status: 'OPEN',
      createdAt: DateTime.now(),
    );

    debugPrint('FacilityManager: Logged Maintenance Ticket $ticketId for $location ($priority)');
    return ticket;
  }

  static Future<FacilityVisitorPass> generateVisitorPass({
    required String visitorName,
    required String patientId,
    required String roomNumber,
  }) async {
    final passId = 'VASS-${DateTime.now().millisecondsSinceEpoch}';
    final pass = FacilityVisitorPass(
      passId: passId,
      visitorName: visitorName,
      patientId: patientId,
      roomNumber: roomNumber,
      validFrom: DateTime.now(),
      validUntil: DateTime.now().add(const Duration(hours: 4)),
    );

    debugPrint('FacilityManager: Issued 4-hour Visitor Pass $passId for $visitorName to Room $roomNumber');
    return pass;
  }

  static Future<bool> logSecurityIncident(String location, String description) async {
    debugPrint('FacilityManager: 🚨 Security Incident Logged at $location: $description');
    return true;
  }
}
