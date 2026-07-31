import 'package:flutter/foundation.dart';

enum InventoryDepartmentCategory { medicalSupplies, consumables, ot, icu, lab, pharmacy }

class InventoryStockItem {
  final String itemId; // ITM-xxxx
  final String itemName;
  final InventoryDepartmentCategory category;
  final String batchNumber;
  final String barcodeEan13;
  final int currentQuantity;
  final int reorderLevel;
  final DateTime expiryDate;
  final String warehouseLocation; // Main Store, OT Store, ICU Bay 2, Pharmacy Store

  InventoryStockItem({
    required this.itemId,
    required this.itemName,
    required this.category,
    required this.batchNumber,
    required this.barcodeEan13,
    required this.currentQuantity,
    required this.reorderLevel,
    required this.expiryDate,
    required this.warehouseLocation,
  });

  bool get isExpired => DateTime.now().isAfter(expiryDate);
  bool get isReorderNeeded => currentQuantity <= reorderLevel;

  Map<String, dynamic> toJson() => {
        'itemId': itemId,
        'itemName': itemName,
        'category': category.name,
        'batchNumber': batchNumber,
        'barcodeEan13': barcodeEan13,
        'currentQuantity': currentQuantity,
        'reorderLevel': reorderLevel,
        'expiryDate': expiryDate.toIso8601String(),
        'warehouseLocation': warehouseLocation,
        'isExpired': isExpired,
        'isReorderNeeded': isReorderNeeded,
      };
}

class EnterpriseInventoryManager {
  static Future<bool> transferStock({
    required String itemId,
    required String sourceWarehouse,
    required String destinationWarehouse,
    required int quantity,
  }) async {
    debugPrint('EnterpriseInventoryManager: Transferred $quantity units of $itemId from $sourceWarehouse to $destinationWarehouse');
    return true;
  }

  static int predictStockOutDays(int currentStock, double averageDailyConsumption) {
    if (averageDailyConsumption <= 0) return 999;
    final daysRemaining = (currentStock / averageDailyConsumption).round();
    debugPrint('EnterpriseInventoryManager: Predicted Stock-Out in $daysRemaining days');
    return daysRemaining;
  }
}
