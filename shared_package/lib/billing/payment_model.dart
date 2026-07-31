class PaymentModel {
  final String paymentId;
  final String invoiceId;
  final String patientId; // PADHxxxxxx
  final double amountPaid;
  final String paymentMethod; // UPI, Credit Card, Debit Card, Cash, Insurance
  final String transactionReference;
  final String paymentStatus; // success, pending, failed, refunded
  final DateTime paymentDate;

  PaymentModel({
    required this.paymentId,
    required this.invoiceId,
    required this.patientId,
    required this.amountPaid,
    required this.paymentMethod,
    required this.transactionReference,
    required this.paymentStatus,
    required this.paymentDate,
  });

  Map<String, dynamic> toJson() => {
        'paymentId': paymentId,
        'invoiceId': invoiceId,
        'patientId': patientId,
        'amountPaid': amountPaid,
        'paymentMethod': paymentMethod,
        'transactionReference': transactionReference,
        'paymentStatus': paymentStatus,
        'paymentDate': paymentDate.toIso8601String(),
      };
}
