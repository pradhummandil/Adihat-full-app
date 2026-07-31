import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/ambulance_models.dart';

class FleetManagementService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Real-time stream of all ambulance fleet units
  static Stream<List<AmbulanceFleetModel>> streamFleet() {
    return _firestore
        .collection('ambulance_fleet')
        .snapshots()
        .map((snapshot) {
      if (snapshot.docs.isEmpty) {
        return [
          const AmbulanceFleetModel(
            fleetId: 'AMB-108',
            vehicleNumber: 'MH-12-EQ-108',
            vehicleType: 'Cardiac ALS',
            status: 'Assigned',
            driverName: 'Rajesh Singh',
            paramedicName: 'Vikram Verma',
            oxygenReady: true,
            defibrillatorReady: true,
          ),
          const AmbulanceFleetModel(
            fleetId: 'AMB-102',
            vehicleNumber: 'MH-12-EQ-102',
            vehicleType: 'Trauma ALS',
            status: 'Available',
            driverName: 'Sanjay Dutt',
            paramedicName: 'Anil Kapoor',
            oxygenReady: true,
            defibrillatorReady: true,
          ),
          const AmbulanceFleetModel(
            fleetId: 'AMB-105',
            vehicleNumber: 'MH-12-EQ-105',
            vehicleType: 'Neonatal ICU',
            status: 'Available',
            driverName: 'Prakash Rao',
            paramedicName: 'Deepak Joshi',
            oxygenReady: true,
            defibrillatorReady: true,
          ),
        ];
      }
      return snapshot.docs
          .map((doc) => AmbulanceFleetModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }
}
