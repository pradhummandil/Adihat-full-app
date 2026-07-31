import 'package:flutter/foundation.dart';

class PrescriptionMeta {
  final String prescriptionId;
  final String doctorId;
  final String doctorName;
  final String visitId;
  final String patientId;
  final DateTime datePrescribed;

  const PrescriptionMeta({
    required this.prescriptionId,
    required this.doctorId,
    required this.doctorName,
    required this.visitId,
    required this.patientId,
    required this.datePrescribed,
  });
}

class PharmacyOrderMeta {
  final String orderId;
  final String pharmacyId;
  final String pharmacyName;
  final String status; // 'Processing', 'Out for Delivery', 'Delivered'
  final String estimatedArrival;
  final double totalAmount;

  const PharmacyOrderMeta({
    required this.orderId,
    required this.pharmacyId,
    required this.pharmacyName,
    required this.status,
    required this.estimatedArrival,
    required this.totalAmount,
  });
}

abstract class DoctorPharmacyRepository {
  Future<PrescriptionMeta?> fetchPrescriptionDetails(String prescriptionId);
  Future<PharmacyOrderMeta> createRefillOrder(String medicineName, int quantity);
}

class DoctorPharmacyService implements DoctorPharmacyRepository {
  @override
  Future<PrescriptionMeta?> fetchPrescriptionDetails(String prescriptionId) async {
    debugPrint('DoctorPharmacyService fetching prescription meta: $prescriptionId');
    return PrescriptionMeta(
      prescriptionId: prescriptionId,
      doctorId: 'doc_101',
      doctorName: 'Dr. Anshika Gupta',
      visitId: 'visit_88',
      patientId: 'PADHE35100',
      datePrescribed: DateTime.now().subtract(const Duration(days: 15)),
    );
  }

  @override
  Future<PharmacyOrderMeta> createRefillOrder(String medicineName, int quantity) async {
    debugPrint('DoctorPharmacyService created refill order for $medicineName x$quantity');
    return const PharmacyOrderMeta(
      orderId: 'ORD-99812',
      pharmacyId: 'ph_01',
      pharmacyName: 'Apollo Pharmacy Central',
      status: 'Processing',
      estimatedArrival: 'Tomorrow, 4:00 PM',
      totalAmount: 240.0,
    );
  }
}
