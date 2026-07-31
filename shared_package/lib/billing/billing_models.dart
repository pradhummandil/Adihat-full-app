export 'payment_model.dart';
export 'insurance_claim_model.dart';
export 'invoice_model.dart';

/// Billing Department Enum
enum BillingDepartment {
  hospital,
  lab,
  pharmacy,
  telemedicine,
}

/// Health Checkup Package Model
class HealthPackageItem {
  final String packageId;
  final String packageName;
  final String department;
  final List<String> includedTests;
  final double originalPrice;
  final double packagePrice;
  final double discountPercentage;

  HealthPackageItem({
    required this.packageId,
    required this.packageName,
    required this.department,
    required this.includedTests,
    required this.originalPrice,
    required this.packagePrice,
    required this.discountPercentage,
  });

  Map<String, dynamic> toJson() => {
        'packageId': packageId,
        'packageName': packageName,
        'department': department,
        'includedTests': includedTests,
        'originalPrice': originalPrice,
        'packagePrice': packagePrice,
        'discountPercentage': discountPercentage,
      };

  factory HealthPackageItem.fromJson(Map<String, dynamic> json) => HealthPackageItem(
        packageId: json['packageId'] as String? ?? '',
        packageName: json['packageName'] as String? ?? '',
        department: json['department'] as String? ?? 'lab',
        includedTests: (json['includedTests'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
        originalPrice: (json['originalPrice'] as num?)?.toDouble() ?? 0.0,
        packagePrice: (json['packagePrice'] as num?)?.toDouble() ?? 0.0,
        discountPercentage: (json['discountPercentage'] as num?)?.toDouble() ?? 0.0,
      );
}

/// Detailed Invoice Line Item Model (with GST and Discount)
class InvoiceItem {
  final String description;
  final double unitPrice;
  final int quantity;
  final double gstPercentage;
  final double gstAmount;
  final double discountAmount;
  final double totalAmount;

  InvoiceItem({
    required this.description,
    required this.unitPrice,
    this.quantity = 1,
    this.gstPercentage = 0.0,
    this.gstAmount = 0.0,
    this.discountAmount = 0.0,
    required this.totalAmount,
  });

  Map<String, dynamic> toJson() => {
        'description': description,
        'unitPrice': unitPrice,
        'quantity': quantity,
        'gstPercentage': gstPercentage,
        'gstAmount': gstAmount,
        'discountAmount': discountAmount,
        'totalAmount': totalAmount,
      };
}

/// Revenue Invoice Model
class RevenueInvoice {
  final String invoiceId;
  final String patientId;
  final String department;
  final List<InvoiceItem> lineItems;
  final double subtotal;
  final double gstTotal;
  final double discountTotal;
  final double netPayable;
  final double paidAmount;
  final double outstandingBalance;
  final String status;
  final DateTime createdAt;

  RevenueInvoice({
    required this.invoiceId,
    required this.patientId,
    required this.department,
    required this.lineItems,
    required this.subtotal,
    required this.gstTotal,
    required this.discountTotal,
    required this.netPayable,
    required this.paidAmount,
    required this.outstandingBalance,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'invoiceId': invoiceId,
        'patientId': patientId,
        'department': department,
        'lineItems': lineItems.map((i) => i.toJson()).toList(),
        'subtotal': subtotal,
        'gstTotal': gstTotal,
        'discountTotal': discountTotal,
        'netPayable': netPayable,
        'paidAmount': paidAmount,
        'outstandingBalance': outstandingBalance,
        'status': status,
        'createdAt': createdAt.toIso8601String(),
      };
}

/// Payment Receipt Model
class PaymentReceipt {
  final String receiptId;
  final String paymentId;
  final String invoiceId;
  final String patientId;
  final double amountPaid;
  final String paymentMethod;
  final String receiptUrl;
  final DateTime issuedAt;

  PaymentReceipt({
    required this.receiptId,
    required this.paymentId,
    required this.invoiceId,
    required this.patientId,
    required this.amountPaid,
    required this.paymentMethod,
    required this.receiptUrl,
    required this.issuedAt,
  });

  Map<String, dynamic> toJson() => {
        'receiptId': receiptId,
        'paymentId': paymentId,
        'invoiceId': invoiceId,
        'patientId': patientId,
        'amountPaid': amountPaid,
        'paymentMethod': paymentMethod,
        'receiptUrl': receiptUrl,
        'issuedAt': issuedAt.toIso8601String(),
      };
}

/// Refund Record Model
class RefundRecord {
  final String refundId;
  final String invoiceId;
  final String patientId;
  final double refundAmount;
  final String reason;
  final String refundStatus;
  final DateTime processedAt;

  RefundRecord({
    required this.refundId,
    required this.invoiceId,
    required this.patientId,
    required this.refundAmount,
    required this.reason,
    required this.refundStatus,
    required this.processedAt,
  });

  Map<String, dynamic> toJson() => {
        'refundId': refundId,
        'invoiceId': invoiceId,
        'patientId': patientId,
        'refundAmount': refundAmount,
        'reason': reason,
        'refundStatus': refundStatus,
        'processedAt': processedAt.toIso8601String(),
      };
}

/// Executive Revenue Cycle Summary Model
class RevenueCycleSummary {
  final double totalGrossRevenue;
  final double hospitalRevenue;
  final double labRevenue;
  final double pharmacyRevenue;
  final double collectionRatePercentage;
  final double outstandingBalance;
  final double gstTaxCollectedToday;
  final int packagesSoldTodayCount;

  RevenueCycleSummary({
    required this.totalGrossRevenue,
    required this.hospitalRevenue,
    required this.labRevenue,
    required this.pharmacyRevenue,
    required this.collectionRatePercentage,
    required this.outstandingBalance,
    required this.gstTaxCollectedToday,
    required this.packagesSoldTodayCount,
  });
}

class BillingSummaryModel {
  final String patientId;
  final double totalBilled;
  final double totalPaid;
  final double outstandingBalance;

  BillingSummaryModel({
    required this.patientId,
    required this.totalBilled,
    required this.totalPaid,
    required this.outstandingBalance,
  });

  Map<String, dynamic> toJson() => {
        'patientId': patientId,
        'totalBilled': totalBilled,
        'totalPaid': totalPaid,
        'outstandingBalance': outstandingBalance,
      };
}
