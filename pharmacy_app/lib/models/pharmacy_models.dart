import 'package:cloud_firestore/cloud_firestore.dart';

class InventoryItemModel {
  final String itemCode;
  final String medicineName;
  final String dosageForm; // Tablet, Capsule, Syrup, Injection
  final int stockQuantity;
  final String batchNumber;
  final String expiryDate;
  final double unitPrice;
  final String supplierName;
  final int reorderLevel;

  const InventoryItemModel({
    required this.itemCode,
    required this.medicineName,
    required this.dosageForm,
    required this.stockQuantity,
    required this.batchNumber,
    required this.expiryDate,
    required this.unitPrice,
    required this.supplierName,
    required this.reorderLevel,
  });

  Map<String, dynamic> toMap() {
    return {
      'itemCode': itemCode,
      'medicineName': medicineName,
      'dosageForm': dosageForm,
      'stockQuantity': stockQuantity,
      'batchNumber': batchNumber,
      'expiryDate': expiryDate,
      'unitPrice': unitPrice,
      'supplierName': supplierName,
      'reorderLevel': reorderLevel,
      'lastUpdated': FieldValue.serverTimestamp(),
    };
  }

  factory InventoryItemModel.fromMap(Map<String, dynamic> map, String id) {
    return InventoryItemModel(
      itemCode: id,
      medicineName: map['medicineName'] ?? 'Medicine',
      dosageForm: map['dosageForm'] ?? 'Tablet',
      stockQuantity: map['stockQuantity'] ?? 100,
      batchNumber: map['batchNumber'] ?? 'B-9081',
      expiryDate: map['expiryDate'] ?? '2026-12-31',
      unitPrice: (map['unitPrice'] ?? 12.5).toDouble(),
      supplierName: map['supplierName'] ?? 'Apollo Health Supplies',
      reorderLevel: map['reorderLevel'] ?? 20,
    );
  }
}

class PharmacyOrderModel {
  final String orderId;
  final String prescriptionId;
  final String patientId;
  final String patientName;
  final String prescribingDoctor;
  final List<Map<String, dynamic>> medicines;
  final String status; // 'Received', 'Verified', 'Dispensed', 'Out for Delivery', 'Delivered'
  final String fulfillmentType; // 'Home Delivery', 'Counter Pickup'
  final double totalAmount;

  const PharmacyOrderModel({
    required this.orderId,
    required this.prescriptionId,
    required this.patientId,
    required this.patientName,
    required this.prescribingDoctor,
    required this.medicines,
    required this.status,
    required this.fulfillmentType,
    required this.totalAmount,
  });

  Map<String, dynamic> toMap() {
    return {
      'orderId': orderId,
      'prescriptionId': prescriptionId,
      'patientId': patientId,
      'patientName': patientName,
      'prescribingDoctor': prescribingDoctor,
      'medicines': medicines,
      'status': status,
      'fulfillmentType': fulfillmentType,
      'totalAmount': totalAmount,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  factory PharmacyOrderModel.fromMap(Map<String, dynamic> map, String id) {
    return PharmacyOrderModel(
      orderId: id,
      prescriptionId: map['prescriptionId'] ?? '',
      patientId: map['patientId'] ?? 'PADHE35100',
      patientName: map['patientName'] ?? 'Patient',
      prescribingDoctor: map['prescribingDoctor'] ?? 'Dr. John',
      medicines: List<Map<String, dynamic>>.from(map['medicines'] ?? []),
      status: map['status'] ?? 'Received',
      fulfillmentType: map['fulfillmentType'] ?? 'Home Delivery',
      totalAmount: (map['totalAmount'] ?? 240.0).toDouble(),
    );
  }
}
