class InvoiceLineItem {
  final String description;
  final double amount;
  final int quantity;

  InvoiceLineItem({
    required this.description,
    required this.amount,
    this.quantity = 1,
  });

  Map<String, dynamic> toJson() => {
        'description': description,
        'amount': amount,
        'quantity': quantity,
      };
}

class InvoiceModel {
  final String invoiceId;
  final String patientId; // PADHxxxxxx
  final String providerId; // Doctor, Hospital, Lab, Pharmacy, Ambulance
  final List<InvoiceLineItem> lineItems;
  final double totalAmount;
  final double taxAmount;
  final double discountAmount;
  final double netPayable;
  final String status; // unpaid, partially_paid, paid, cancelled
  final DateTime dueDate;
  final DateTime createdAt;

  InvoiceModel({
    required this.invoiceId,
    required this.patientId,
    required this.providerId,
    required this.lineItems,
    required this.totalAmount,
    this.taxAmount = 0.0,
    this.discountAmount = 0.0,
    required this.netPayable,
    required this.status,
    required this.dueDate,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'invoiceId': invoiceId,
        'patientId': patientId,
        'providerId': providerId,
        'lineItems': lineItems.map((e) => e.toJson()).toList(),
        'totalAmount': totalAmount,
        'taxAmount': taxAmount,
        'discountAmount': discountAmount,
        'netPayable': netPayable,
        'status': status,
        'dueDate': dueDate.toIso8601String(),
        'createdAt': createdAt.toIso8601String(),
      };
}
