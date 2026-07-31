import 'package:flutter/foundation.dart';
import 'payment_model.dart';

enum PaymentMode { upi, creditCard, debitCard, netBanking, wallet, cash }
enum PaymentTransactionType { fullPayment, partialPayment, advancePayment, refund }

class PaymentReceipt {
  final String receiptNumber;
  final String transactionId;
  final String patientId;
  final double amount;
  final PaymentMode mode;
  final PaymentTransactionType type;
  final DateTime issuedAt;
  final String receiptPdfUrl;

  PaymentReceipt({
    required this.receiptNumber,
    required this.transactionId,
    required this.patientId,
    required this.amount,
    required this.mode,
    required this.type,
    required this.issuedAt,
    required this.receiptPdfUrl,
  });

  Map<String, dynamic> toJson() => {
        'receiptNumber': receiptNumber,
        'transactionId': transactionId,
        'patientId': patientId,
        'amount': amount,
        'mode': mode.name,
        'type': type.name,
        'issuedAt': issuedAt.toIso8601String(),
        'receiptPdfUrl': receiptPdfUrl,
      };
}

class PaymentEngine {
  static final List<PaymentModel> _transactionHistory = [];

  static Future<PaymentReceipt> executeTransaction({
    required String invoiceId,
    required String patientId,
    required double amount,
    required PaymentMode mode,
    required PaymentTransactionType type,
  }) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final txnId = 'TXN-$nowMs';
    final receiptNum = 'RCT-$nowMs';

    final payment = PaymentModel(
      paymentId: txnId,
      invoiceId: invoiceId,
      patientId: patientId,
      amountPaid: amount,
      paymentMethod: mode.name.toUpperCase(),
      transactionReference: 'REF_$txnId',
      paymentStatus: 'success',
      paymentDate: DateTime.now(),
    );

    _transactionHistory.add(payment);
    debugPrint('PaymentEngine: Executed ${type.name} of ₹$amount via ${mode.name.toUpperCase()} for $patientId');

    return PaymentReceipt(
      receiptNumber: receiptNum,
      transactionId: txnId,
      patientId: patientId,
      amount: amount,
      mode: mode,
      type: type,
      issuedAt: DateTime.now(),
      receiptPdfUrl: 'https://storage.adihat.health/billing/receipts/$receiptNum.pdf',
    );
  }

  static Future<PaymentReceipt> processRefund({
    required String originalTxnId,
    required String patientId,
    required double refundAmount,
  }) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final refundTxnId = 'RFD-$nowMs';
    final receiptNum = 'RCT-RFD-$nowMs';

    debugPrint('PaymentEngine: Processed refund of ₹$refundAmount for original txn $originalTxnId');

    return PaymentReceipt(
      receiptNumber: receiptNum,
      transactionId: refundTxnId,
      patientId: patientId,
      amount: refundAmount,
      mode: PaymentMode.cash,
      type: PaymentTransactionType.refund,
      issuedAt: DateTime.now(),
      receiptPdfUrl: 'https://storage.adihat.health/billing/receipts/$receiptNum.pdf',
    );
  }

  static List<PaymentModel> getTransactionHistory(String patientId) {
    return _transactionHistory.where((p) => p.patientId == patientId).toList();
  }
}
