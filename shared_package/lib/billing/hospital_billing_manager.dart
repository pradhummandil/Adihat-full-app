import 'package:flutter/foundation.dart';
import 'invoice_model.dart';

enum HospitalBillingCategory { opd, ipd, emergency }

class HospitalChargeItem {
  final String chargeCategory; // Room, Doctor, Lab, Pharmacy, Radiology, Procedure
  final String description;
  final double amount;
  final int quantity;

  HospitalChargeItem({
    required this.chargeCategory,
    required this.description,
    required this.amount,
    this.quantity = 1,
  });

  Map<String, dynamic> toJson() => {
        'chargeCategory': chargeCategory,
        'description': description,
        'amount': amount,
        'quantity': quantity,
      };
}

class HospitalBillingManager {
  static Future<InvoiceModel> generateHospitalInvoice({
    required String patientId,
    required String hospitalId,
    required HospitalBillingCategory category,
    required List<HospitalChargeItem> charges,
    double discount = 0.0,
    double taxRatePercentage = 5.0,
  }) async {
    final invoiceId = 'HOSP-INV-${DateTime.now().millisecondsSinceEpoch}';
    
    double subtotal = 0.0;
    final List<InvoiceLineItem> lineItems = [];

    for (final charge in charges) {
      final lineAmount = charge.amount * charge.quantity;
      subtotal += lineAmount;
      lineItems.add(
        InvoiceLineItem(
          description: '[${charge.chargeCategory}] ${charge.description}',
          amount: lineAmount,
          quantity: charge.quantity,
        ),
      );
    }

    final taxAmount = (subtotal - discount) * (taxRatePercentage / 100);
    final netPayable = (subtotal - discount) + taxAmount;

    final invoice = InvoiceModel(
      invoiceId: invoiceId,
      patientId: patientId,
      providerId: hospitalId,
      lineItems: lineItems,
      totalAmount: subtotal,
      taxAmount: taxAmount,
      discountAmount: discount,
      netPayable: netPayable,
      status: 'unpaid',
      dueDate: DateTime.now().add(const Duration(days: 7)),
      createdAt: DateTime.now(),
    );

    debugPrint('HospitalBillingManager: Generated ${category.name.toUpperCase()} Invoice $invoiceId for $patientId. Total: ₹$netPayable');
    return invoice;
  }
}
