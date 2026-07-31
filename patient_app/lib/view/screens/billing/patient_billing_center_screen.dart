import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PatientBillingCenterScreen extends StatefulWidget {
  const PatientBillingCenterScreen({Key? key}) : super(key: key);

  @override
  State<PatientBillingCenterScreen> createState() => _PatientBillingCenterScreenState();
}

class _PatientBillingCenterScreenState extends State<PatientBillingCenterScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _downloadInvoice(String invoiceId) {
    Get.snackbar(
      'Invoice Downloaded',
      'PDF Invoice $invoiceId saved to Downloads.',
      backgroundColor: const Color(0xFF16833D),
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void _payNow(String invoiceId, double amount) {
    Get.snackbar(
      'Processing Payment',
      'Redirecting to UPI Payment Gateway for ₹$amount...',
      backgroundColor: const Color(0xFF16833D),
      colorText: Colors.white,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Billing & Financial Center'),
        backgroundColor: const Color(0xFF16833D),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'Invoices'),
            Tab(text: 'Claims'),
            Tab(text: 'Receipts'),
            Tab(text: 'Refunds'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // 1. Invoices & Pending Payments
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildPendingBanner('₹1,450', '2 Unpaid Invoices Pending'),
              const SizedBox(height: 16),
              _buildInvoiceCard('INV-1001', 'Cardiology Video Consultation', '₹750', 'UNPAID', Colors.red, isPending: true),
              _buildInvoiceCard('INV-1002', 'Laboratory Blood Test (HbA1c)', '₹700', 'UNPAID', Colors.red, isPending: true),
              _buildInvoiceCard('INV-0998', 'ADIHAT Pharmacy Medicines', '₹1,240', 'PAID', const Color(0xFF16833D)),
            ],
          ),

          // 2. Insurance Claims
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildClaimCard('CLM-801', 'Star Health Insurance', 'Cashless IPD Claim', '₹45,000', 'APPROVED', const Color(0xFF16833D)),
              _buildClaimCard('CLM-802', 'HDFC ERGO Health', 'Reimbursement Claim', '₹12,500', 'UNDER REVIEW', Colors.orange),
            ],
          ),

          // 3. Receipts & Payment History
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildReceiptTile('RCT-9001', 'UPI (GPay)', '₹1,240', 'Oct 20, 2024'),
              _buildReceiptTile('RCT-8942', 'Credit Card (Visa)', '₹3,500', 'Sep 14, 2024'),
            ],
          ),

          // 4. Refunds History
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildRefundTile('RFD-401', 'Cancelled Appointment Deposit', '₹500', 'PROCESSED', const Color(0xFF16833D)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPendingBanner(String amount, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.red.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Outstanding Payable Balance', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 13)),
              const SizedBox(height: 2),
              Text(amount, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: Colors.black87)),
              Text(subtitle, style: const TextStyle(color: Colors.black54, fontSize: 11)),
            ],
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
            onPressed: () => _payNow('ALL', 1450),
            child: const Text('Pay All'),
          ),
        ],
      ),
    );
  }

  Widget _buildInvoiceCard(String id, String desc, String amount, String status, Color statusColor, {bool isPending = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: statusColor.withOpacity(0.3)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6, offset: const Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(id, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: statusColor.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
                child: Text(status, style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 10)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(desc, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 4),
          Text('Total Payable: $amount', style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(foregroundColor: const Color(0xFF16833D), side: const BorderSide(color: Color(0xFF16833D))),
                  icon: const Icon(Icons.download, size: 16),
                  label: const Text('PDF Invoice'),
                  onPressed: () => _downloadInvoice(id),
                ),
              ),
              if (isPending) ...[
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF16833D), foregroundColor: Colors.white),
                    icon: const Icon(Icons.payment, size: 16),
                    label: const Text('Pay Now'),
                    onPressed: () => _payNow(id, 750),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildClaimCard(String id, String company, String type, String amount, String status, Color statusColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: statusColor.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(id, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: statusColor.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
                child: Text(status, style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 10)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(company, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          Text('$type • Coverage Amount: $amount', style: const TextStyle(color: Colors.black87, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildReceiptTile(String number, String method, String amount, String date) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Receipt #$number', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)), Text('Method: $method • $date', style: const TextStyle(color: Colors.grey, fontSize: 11))]),
          Text(amount, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF16833D))),
        ],
      ),
    );
  }

  Widget _buildRefundTile(String id, String desc, String amount, String status, Color statusColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(desc, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)), Text('Refund ID: $id', style: const TextStyle(color: Colors.grey, fontSize: 11))]),
          Text(amount, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: statusColor)),
        ],
      ),
    );
  }
}
