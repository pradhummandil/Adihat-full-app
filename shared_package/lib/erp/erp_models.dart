export 'department_model.dart';
export 'employee_model.dart';
export 'asset_model.dart';
export 'vendor_model.dart';

class PurchaseOrderModel {
  final String poNumber;
  final String vendorId;
  final double totalAmount;
  final String status; // draft, issued, fulfilled, cancelled
  final DateTime orderDate;

  PurchaseOrderModel({
    required this.poNumber,
    required this.vendorId,
    required this.totalAmount,
    required this.status,
    required this.orderDate,
  });

  Map<String, dynamic> toJson() => {
        'poNumber': poNumber,
        'vendorId': vendorId,
        'totalAmount': totalAmount,
        'status': status,
        'orderDate': orderDate.toIso8601String(),
      };
}
