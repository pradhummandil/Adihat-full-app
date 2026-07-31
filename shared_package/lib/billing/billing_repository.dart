import 'package:flutter/foundation.dart';
import 'invoice_model.dart';
import 'payment_model.dart';

class SharedBillingRepository {
  Future<InvoiceModel?> getInvoice(String invoiceId) async {
    debugPrint('SharedBillingRepository: Fetching invoice $invoiceId');
    return InvoiceModel(
      invoiceId: invoiceId,
      patientId: 'PADHE35100',
      providerId: 'DOC-101',
      lineItems: [InvoiceLineItem(description: 'Cardiology Video Consultation', amount: 750.0)],
      totalAmount: 750.0,
      netPayable: 750.0,
      status: 'unpaid',
      dueDate: DateTime.now().add(const Duration(days: 7)),
      createdAt: DateTime.now(),
    );
  }

  Future<PaymentModel> processPayment(PaymentModel payment) async {
    debugPrint('SharedBillingRepository: Processing payment ${payment.paymentId} for invoice ${payment.invoiceId}');
    return payment;
  }
}
