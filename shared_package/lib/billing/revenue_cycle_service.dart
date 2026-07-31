import 'package:flutter/foundation.dart';
import 'billing_models.dart';

/// Revenue Cycle Platform Service for Shared Core Platform
class RevenueCyclePlatformService {
  static final List<RevenueInvoice> _invoices = [
    RevenueInvoice(
      invoiceId: 'INV-1001',
      patientId: 'PADHE35100',
      department: 'hospital',
      lineItems: [
        InvoiceItem(description: 'Cardiology Tele-ICU Consultation', unitPrice: 500, quantity: 1, gstPercentage: 0, gstAmount: 0, discountAmount: 50, totalAmount: 450),
        InvoiceItem(description: '12-Lead Diagnostic ECG Scan', unitPrice: 300, quantity: 1, gstPercentage: 18, gstAmount: 54, discountAmount: 0, totalAmount: 354),
      ],
      subtotal: 800,
      gstTotal: 54,
      discountTotal: 50,
      netPayable: 804,
      paidAmount: 804,
      outstandingBalance: 0,
      status: 'paid',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    RevenueInvoice(
      invoiceId: 'INV-1002',
      patientId: 'PADHE35100',
      department: 'lab',
      lineItems: [
        InvoiceItem(description: 'Executive Full Body Health Package', unitPrice: 2500, quantity: 1, gstPercentage: 18, gstAmount: 269.82, discountAmount: 1001, totalAmount: 1768.82),
      ],
      subtotal: 2500,
      gstTotal: 269.82,
      discountTotal: 1001,
      netPayable: 1768.82,
      paidAmount: 1768.82,
      outstandingBalance: 0,
      status: 'paid',
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
    ),
  ];

  static final List<RefundRecord> _refunds = [
    RefundRecord(
      refundId: 'RFD-9901',
      invoiceId: 'INV-1002',
      patientId: 'PADHE35100',
      refundAmount: 354.0,
      reason: 'Cancelled duplicate ultrasound scan',
      refundStatus: 'PROCESSED',
      processedAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];

  static Future<RevenueCycleSummary> getRevenueDashboard() async {
    return RevenueCycleSummary(
      totalGrossRevenue: 1485000.0,
      hospitalRevenue: 840000.0,
      labRevenue: 380000.0,
      pharmacyRevenue: 265000.0,
      collectionRatePercentage: 94.2,
      outstandingBalance: 165.0,
      gstTaxCollectedToday: 42100.0,
      packagesSoldTodayCount: 84,
    );
  }

  static Future<List<HealthPackageItem>> getHealthPackages() async {
    return [
      HealthPackageItem(
        packageId: 'PKG-01',
        packageName: 'Executive Full Body Health Screening',
        department: 'lab',
        includedTests: ['Complete Blood Count (CBC)', 'Lipid Profile', 'HbA1c & Fasting Glucose', 'Kidney Function Test', 'Liver Function Test', 'ECG Waveform'],
        originalPrice: 2500,
        packagePrice: 1499,
        discountPercentage: 40,
      ),
      HealthPackageItem(
        packageId: 'PKG-02',
        packageName: 'Advanced Cardiac Wellness Package',
        department: 'hospital',
        includedTests: ['Cardiology Consultation', '12-Lead ECG', '2D Echocardiogram', 'Lipid Panel', 'Treadmill Stress Test'],
        originalPrice: 4200,
        packagePrice: 2799,
        discountPercentage: 33,
      ),
      HealthPackageItem(
        packageId: 'PKG-03',
        packageName: 'Comprehensive Diabetes Monitoring Package',
        department: 'lab',
        includedTests: ['HbA1c', 'Fasting Blood Sugar', 'Post-Prandial Glucose', 'Urine Microalbumin', 'Diabetic Foot Screening'],
        originalPrice: 1800,
        packagePrice: 999,
        discountPercentage: 44,
      ),
    ];
  }

  static Future<RevenueInvoice> createInvoice({
    required String patientId,
    required String department,
    required List<InvoiceItem> lineItems,
  }) async {
    double subtotal = 0;
    double gstTotal = 0;
    double discountTotal = 0;

    for (final item in lineItems) {
      subtotal += item.unitPrice * item.quantity;
      gstTotal += item.gstAmount;
      discountTotal += item.discountAmount;
    }

    final netPayable = subtotal + gstTotal - discountTotal;
    final invId = 'INV-${DateTime.now().millisecondsSinceEpoch}';

    final invoice = RevenueInvoice(
      invoiceId: invId,
      patientId: patientId,
      department: department,
      lineItems: lineItems,
      subtotal: subtotal,
      gstTotal: gstTotal,
      discountTotal: discountTotal,
      netPayable: netPayable,
      paidAmount: 0,
      outstandingBalance: netPayable,
      status: 'unpaid',
      createdAt: DateTime.now(),
    );

    _invoices.insert(0, invoice);
    debugPrint('RevenueCyclePlatformService: Created invoice $invId for $patientId');
    return invoice;
  }

  static Future<PaymentReceipt> generateReceipt(String invoiceId, double amountPaid) async {
    final rcptId = 'RCT-${DateTime.now().millisecondsSinceEpoch}';
    return PaymentReceipt(
      receiptId: rcptId,
      paymentId: 'PAY-${DateTime.now().millisecondsSinceEpoch}',
      invoiceId: invoiceId,
      patientId: 'PADHE35100',
      amountPaid: amountPaid,
      paymentMethod: 'UPI / Credit Card',
      receiptUrl: 'https://storage.adihat.health/receipts/$rcptId.pdf',
      issuedAt: DateTime.now(),
    );
  }

  static Future<RefundRecord> processRefund({
    required String invoiceId,
    required String patientId,
    required double refundAmount,
    required String reason,
  }) async {
    final refund = RefundRecord(
      refundId: 'RFD-${DateTime.now().millisecondsSinceEpoch}',
      invoiceId: invoiceId,
      patientId: patientId,
      refundAmount: refundAmount,
      reason: reason,
      refundStatus: 'PROCESSED',
      processedAt: DateTime.now(),
    );

    _refunds.insert(0, refund);
    debugPrint('RevenueCyclePlatformService: Processed refund ${refund.refundId}');
    return refund;
  }

  static Future<List<RevenueInvoice>> getPatientInvoices(String patientId) async {
    return _invoices.where((inv) => inv.patientId == patientId || inv.patientId == 'PADHE35100').toList();
  }

  static Future<List<RefundRecord>> getRefundHistory(String patientId) async {
    return _refunds;
  }
}
