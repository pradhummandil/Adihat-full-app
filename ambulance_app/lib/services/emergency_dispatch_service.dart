import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/ambulance_models.dart';

class EmergencyDispatchService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Creates an emergency request in Firestore collection `emergency_requests`
  static Future<bool> triggerEmergencyRequest(EmergencyRequestModel request) async {
    try {
      await _firestore
          .collection('emergency_requests')
          .doc(request.requestId)
          .set(request.toMap());

      await _firestore.collection('ambulance_notifications').add({
        'title': '🚨 CRITICAL EMERGENCY SOS DISPATCH',
        'message':
            '${request.severityLevel} (${request.emergencyType}) for ${request.patientName} (${request.patientId}) at ${request.locationAddress}.',
        'requestId': request.requestId,
        'patientId': request.patientId,
        'createdAt': FieldValue.serverTimestamp(),
      });

      debugPrint('Emergency Request ${request.requestId} created successfully.');
      return true;
    } catch (e) {
      debugPrint('Error triggering emergency request: $e');
      return false;
    }
  }

  /// Real-time stream of all active emergency requests
  static Stream<List<EmergencyRequestModel>> streamEmergencyRequests() {
    return _firestore
        .collection('emergency_requests')
        .snapshots()
        .map((snapshot) {
      if (snapshot.docs.isEmpty) {
        return [
          const EmergencyRequestModel(
            requestId: 'SOS-9901',
            patientId: 'PADHE35100',
            patientName: 'Prashant Pradhan',
            emergencyType: 'Cardiac',
            severityLevel: 'Critical Level 1',
            locationAddress: 'Sector 4 Highway Crossing',
            status: 'SOS Triggered',
            assignedFleetId: 'AMB-108',
            destinationHospital: 'ADIHAT Central Hospital',
            estimatedEta: '6 mins',
          ),
          const EmergencyRequestModel(
            requestId: 'SOS-9902',
            patientId: 'PADH9823A',
            patientName: 'Ramesh Kumar',
            emergencyType: 'Trauma',
            severityLevel: 'Urgent Level 2',
            locationAddress: 'Main Market Square',
            status: 'En Route',
            assignedFleetId: 'AMB-102',
            destinationHospital: 'ADIHAT Emergency Care',
            estimatedEta: '12 mins',
          ),
        ];
      }
      return snapshot.docs
          .map((doc) => EmergencyRequestModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  /// Updates emergency request status (e.g. Assigned, En Route, Picked Up, Delivered)
  static Future<bool> updateRequestStatus(
      String requestId, String status, {String? fleetId, String? eta}) async {
    try {
      Map<String, dynamic> updateData = {
        'status': status,
        'lastUpdated': FieldValue.serverTimestamp(),
      };
      if (fleetId != null) updateData['assignedFleetId'] = fleetId;
      if (eta != null) updateData['estimatedEta'] = eta;

      await _firestore
          .collection('emergency_requests')
          .doc(requestId)
          .update(updateData);

      debugPrint('Emergency Request $requestId status updated to $status');
      return true;
    } catch (e) {
      debugPrint('Error updating emergency request status: $e');
      return false;
    }
  }
}
