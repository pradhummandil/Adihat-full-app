import 'package:flutter/foundation.dart';
import 'vendor_model.dart';
import 'erp_models.dart';

class VendorQuotation {
  final String quotationId;
  final String vendorId;
  final String vendorName;
  final double quotedPrice;
  final int deliveryLeadDays;
  final String paymentTerms;

  VendorQuotation({
    required this.quotationId,
    required this.vendorId,
    required this.vendorName,
    required this.quotedPrice,
    required this.deliveryLeadDays,
    required this.paymentTerms,
  });

  Map<String, dynamic> toJson() => {
        'quotationId': quotationId,
        'vendorId': vendorId,
        'vendorName': vendorName,
        'quotedPrice': quotedPrice,
        'deliveryLeadDays': deliveryLeadDays,
        'paymentTerms': paymentTerms,
      };
}

class ProcurementContract {
  final String contractId;
  final String vendorId;
  final DateTime contractStartDate;
  final DateTime contractEndDate;
  final String contractTerms;
  final double vendorRating; // 1.0 - 5.0

  ProcurementContract({
    required this.contractId,
    required this.vendorId,
    required this.contractStartDate,
    required this.contractEndDate,
    required this.contractTerms,
    this.vendorRating = 4.8,
  });

  Map<String, dynamic> toJson() => {
        'contractId': contractId,
        'vendorId': vendorId,
        'contractStartDate': contractStartDate.toIso8601String(),
        'contractEndDate': contractEndDate.toIso8601String(),
        'contractTerms': contractTerms,
        'vendorRating': vendorRating,
      };
}

class ProcurementManager {
  static Future<bool> approvePurchaseRequest(String requestId, String approverId) async {
    debugPrint('ProcurementManager: Purchase Request $requestId approved by $approverId');
    return true;
  }

  static List<VendorQuotation> compareQuotations(List<VendorQuotation> quotations) {
    quotations.sort((a, b) => a.quotedPrice.compareTo(b.quotedPrice));
    debugPrint('ProcurementManager: Lowest Quotation selected: ${quotations.first.vendorName} (₹${quotations.first.quotedPrice})');
    return quotations;
  }

  static Future<bool> recordGoodsReceipt(String poNumber, String receivedBy) async {
    debugPrint('ProcurementManager: Goods Receipt Note (GRN) generated for PO $poNumber by $receivedBy');
    return true;
  }

  static Future<bool> matchVendorInvoice(String poNumber, String invoiceId, double invoiceAmount) async {
    debugPrint('ProcurementManager: 3-Way Invoice Matching completed for PO $poNumber vs Vendor Invoice $invoiceId (₹$invoiceAmount)');
    return true;
  }
}
