import 'invoice_model.dart';
import 'payment_model.dart';
import 'billing_repository.dart';

class SharedBillingService {
  final SharedBillingRepository _repository = SharedBillingRepository();

  Future<InvoiceModel?> fetchInvoiceDetails(String invoiceId) {
    return _repository.getInvoice(invoiceId);
  }

  Future<PaymentModel> executePayment(PaymentModel payment) {
    return _repository.processPayment(payment);
  }
}
