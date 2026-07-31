import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/pharmacy_models.dart';

class InventoryService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Real-time stream of pharmacy inventory stock items
  static Stream<List<InventoryItemModel>> streamInventory() {
    return _firestore
        .collection('pharmacy_inventory')
        .snapshots()
        .map((snapshot) {
      if (snapshot.docs.isEmpty) {
        return [
          const InventoryItemModel(
            itemCode: 'SKU-AM5',
            medicineName: 'Amlodipine 5mg',
            dosageForm: 'Tablet',
            stockQuantity: 450,
            batchNumber: 'BAT-2025-09',
            expiryDate: '2027-06-30',
            unitPrice: 4.5,
            supplierName: 'Cipla Healthcare Ltd',
            reorderLevel: 50,
          ),
          const InventoryItemModel(
            itemCode: 'SKU-MET500',
            medicineName: 'Metformin 500mg',
            dosageForm: 'Tablet',
            stockQuantity: 18, // Low stock trigger
            batchNumber: 'BAT-2025-11',
            expiryDate: '2026-11-15',
            unitPrice: 3.0,
            supplierName: 'Sun Pharma Ltd',
            reorderLevel: 50,
          ),
          const InventoryItemModel(
            itemCode: 'SKU-AT10',
            medicineName: 'Atorvastatin 10mg',
            dosageForm: 'Tablet',
            stockQuantity: 280,
            batchNumber: 'BAT-2025-12',
            expiryDate: '2027-02-28',
            unitPrice: 5.0,
            supplierName: 'Lupin Pharma Ltd',
            reorderLevel: 40,
          ),
        ];
      }
      return snapshot.docs
          .map((doc) => InventoryItemModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  /// Deducts stock after dispensing
  static Future<bool> deductStock(String itemCode, int quantity) async {
    try {
      final docRef = _firestore.collection('pharmacy_inventory').doc(itemCode);
      await _firestore.runTransaction((transaction) async {
        final snapshot = await transaction.get(docRef);
        if (snapshot.exists) {
          final current = snapshot.data()?['stockQuantity'] ?? 100;
          final updated = (current - quantity).clamp(0, 99999);
          transaction.update(docRef, {'stockQuantity': updated});
        }
      });
      return true;
    } catch (e) {
      debugPrint('Error deducting stock: $e');
      return false;
    }
  }
}
