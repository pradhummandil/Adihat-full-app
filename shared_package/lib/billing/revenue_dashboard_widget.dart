import 'package:flutter/material.dart';
import 'billing_models.dart';
import 'revenue_cycle_service.dart';

/// Full Interactive Revenue Cycle Management Console & Dashboard Widget
class RevenueDashboardWidget extends StatefulWidget {
  const RevenueDashboardWidget({super.key});

  @override
  State<RevenueDashboardWidget> createState() => _RevenueDashboardWidgetState();
}

class _RevenueDashboardWidgetState extends State<RevenueDashboardWidget> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  RevenueCycleSummary? _summary;
  List<RevenueInvoice> _invoices = [];
  List<HealthPackageItem> _packages = [];
  List<RefundRecord> _refunds = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _loadData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    final sum = await RevenueCyclePlatformService.getRevenueDashboard();
    final invs = await RevenueCyclePlatformService.getPatientInvoices('PADHE35100');
    final pkgs = await RevenueCyclePlatformService.getHealthPackages();
    final rfds = await RevenueCyclePlatformService.getRefundHistory('PADHE35100');

    if (mounted) {
      setState(() {
        _summary = sum;
        _invoices = invs;
        _packages = pkgs;
        _refunds = rfds;
        _isLoading = false;
      });
    }
  }

  void _showCreateInvoiceDialog() {
    final descController = TextEditingController(text: 'Diagnostic Pathology Panel');
    final priceController = TextEditingController(text: '1200');
    final discountController = TextEditingController(text: '100');
    bool isGstApplicable = true;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (dialogCtx, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Create New Invoice (GST & Discounts)', style: TextStyle(fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: descController,
                decoration: const InputDecoration(labelText: 'Item Description', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Unit Price (USD)', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: discountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Discount Amount (USD)', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Checkbox(
                    value: isGstApplicable,
                    activeColor: const Color(0xFF005AC4),
                    onChanged: (val) => setDialogState(() => isGstApplicable = val ?? true),
                  ),
                  const Text('Apply GST (18%)', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogCtx), child: const Text('Cancel')),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF005AC4)),
              onPressed: () async {
                final price = double.tryParse(priceController.text.trim()) ?? 1200.0;
                final discount = double.tryParse(discountController.text.trim()) ?? 100.0;
                final gstAmt = isGstApplicable ? ((price - discount) * 0.18) : 0.0;
                final total = (price - discount) + gstAmt;

                final messenger = ScaffoldMessenger.of(context);
                final nav = Navigator.of(dialogCtx);

                await RevenueCyclePlatformService.createInvoice(
                  patientId: 'PADHE35100',
                  department: 'lab',
                  lineItems: [
                    InvoiceItem(
                      description: descController.text.trim(),
                      unitPrice: price,
                      quantity: 1,
                      gstPercentage: isGstApplicable ? 18.0 : 0.0,
                      gstAmount: gstAmt,
                      discountAmount: discount,
                      totalAmount: total,
                    ),
                  ],
                );

                nav.pop();
                messenger.showSnackBar(
                  const SnackBar(content: Text('Invoice generated with GST calculation!')),
                );
                _loadData();
              },
              child: const Text('Generate Invoice', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  void _showProcessRefundDialog() {
    final amountController = TextEditingController(text: '354');
    final reasonController = TextEditingController(text: 'Test cancelled by patient request');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Process Patient Refund', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Refund Amount (USD)', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: reasonController,
              decoration: const InputDecoration(labelText: 'Refund Reason', border: OutlineInputBorder()),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              final amt = double.tryParse(amountController.text.trim()) ?? 354.0;
              final messenger = ScaffoldMessenger.of(context);
              final nav = Navigator.of(ctx);

              await RevenueCyclePlatformService.processRefund(
                invoiceId: 'INV-1001',
                patientId: 'PADHE35100',
                refundAmount: amt,
                reason: reasonController.text.trim(),
              );

              nav.pop();
              messenger.showSnackBar(
                const SnackBar(content: Text('Refund processed successfully!')),
              );
              _loadData();
            },
            child: const Text('Process Refund', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text('Revenue Cycle Management Console', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _loadData,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: Colors.cyanAccent,
          labelColor: Colors.cyanAccent,
          unselectedLabelColor: Colors.white54,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          tabs: const [
            Tab(text: 'Dashboard'),
            Tab(text: 'Invoices & Receipts'),
            Tab(text: 'Health Packages'),
            Tab(text: 'Refunds'),
            Tab(text: 'Outstanding Ledger'),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.cyanAccent))
          : TabBarView(
              controller: _tabController,
              children: [
                _buildDashboardTab(),
                _buildInvoicesTab(),
                _buildPackagesTab(),
                _buildRefundsTab(),
                _buildOutstandingTab(),
              ],
            ),
    );
  }

  Widget _buildDashboardTab() {
    final s = _summary!;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(child: _buildMetricTile('Gross Revenue', '\$${s.totalGrossRevenue.toStringAsFixed(0)}', '+12.4%', Icons.attach_money, Colors.green)),
            const SizedBox(width: 10),
            Expanded(child: _buildMetricTile('Hospital Billing', '\$${s.hospitalRevenue.toStringAsFixed(0)}', 'Hospital', Icons.local_hospital, Colors.blue)),
            const SizedBox(width: 10),
            Expanded(child: _buildMetricTile('Lab Billing', '\$${s.labRevenue.toStringAsFixed(0)}', 'Pathology', Icons.biotech, Colors.purple)),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(child: _buildMetricTile('Pharmacy Billing', '\$${s.pharmacyRevenue.toStringAsFixed(0)}', 'Pharmacy', Icons.local_pharmacy, Colors.teal)),
            const SizedBox(width: 10),
            Expanded(child: _buildMetricTile('Collection Rate', '${s.collectionRatePercentage}%', 'Target Met', Icons.check_circle, Colors.amber)),
            const SizedBox(width: 10),
            Expanded(child: _buildMetricTile('GST Tax Today', '\$${s.gstTaxCollectedToday.toStringAsFixed(0)}', '18% GST', Icons.receipt_long, Colors.cyanAccent)),
          ],
        ),
      ],
    );
  }

  Widget _buildInvoicesTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Invoices & Payment Receipts', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF005AC4)),
              onPressed: _showCreateInvoiceDialog,
              icon: const Icon(Icons.add, size: 16),
              label: const Text('Create Invoice', style: TextStyle(color: Colors.white, fontSize: 12)),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ..._invoices.map((inv) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: const Color(0xFF1E293B), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white10)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(inv.invoiceId, style: const TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold, fontSize: 14)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(color: Colors.green.shade900.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(6)),
                        child: Text(inv.status.toUpperCase(), style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 10)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text('Department: ${inv.department.toUpperCase()} • Net Payable: \$${inv.netPayable.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                  Text('GST Tax: \$${inv.gstTotal.toStringAsFixed(2)} • Discount: -\$${inv.discountTotal.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white54, fontSize: 11)),
                  const Divider(color: Colors.white10, height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('1 Payment Receipt Available', style: TextStyle(color: Colors.white38, fontSize: 10)),
                      TextButton.icon(
                        onPressed: () async {
                          final messenger = ScaffoldMessenger.of(context);
                          final rcpt = await RevenueCyclePlatformService.generateReceipt(inv.invoiceId, inv.paidAmount);
                          messenger.showSnackBar(
                            SnackBar(content: Text('Receipt ${rcpt.receiptId} generated: ${rcpt.receiptUrl}')),
                          );
                        },
                        icon: const Icon(Icons.download, size: 14, color: Colors.cyanAccent),
                        label: const Text('Download Receipt', style: TextStyle(color: Colors.cyanAccent, fontSize: 11)),
                      ),
                    ],
                  ),
                ],
              ),
            )),
      ],
    );
  }

  Widget _buildPackagesTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Health Checkup Package Catalog & Bundle Discounts', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 12),
        ..._packages.map((p) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: const Color(0xFF1E293B), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.blue.withValues(alpha: 0.3))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(p.packageName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: Colors.green.shade900.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(6)),
                        child: Text('${p.discountPercentage.toInt()}% OFF', style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 11)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text('\$${p.packagePrice.toInt()}', style: const TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold, fontSize: 18)),
                      const SizedBox(width: 8),
                      Text('\$${p.originalPrice.toInt()}', style: const TextStyle(color: Colors.white38, decoration: TextDecoration.lineThrough, fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text('Included Diagnostics:', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold, fontSize: 11)),
                  Text(p.includedTests.join(', '), style: const TextStyle(color: Colors.white54, fontSize: 11)),
                ],
              ),
            )),
      ],
    );
  }

  Widget _buildRefundsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Patient Refunds & Adjudications', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: _showProcessRefundDialog,
              icon: const Icon(Icons.replay, size: 16),
              label: const Text('Process Refund', style: TextStyle(color: Colors.white, fontSize: 12)),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ..._refunds.map((r) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: const Color(0xFF1E293B), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.red.withValues(alpha: 0.3))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Refund: ${r.refundId} (Invoice ${r.invoiceId})', style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 13)),
                      Text('Reason: ${r.reason}', style: const TextStyle(color: Colors.white70, fontSize: 11)),
                    ],
                  ),
                  Text('\$${r.refundAmount.toStringAsFixed(2)}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                ],
              ),
            )),
      ],
    );
  }

  Widget _buildOutstandingTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Patient Outstanding Balance Ledger', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: const Color(0xFF1E293B), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.amber.withValues(alpha: 0.4))),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Patient ID: PADHE35100 (Robert Chen)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                  Text('Total Outstanding: \$165.00', style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
              Divider(color: Colors.white10, height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('• Lab Pathology Outstanding:', style: TextStyle(color: Colors.white70, fontSize: 12)),
                  Text('\$120.00', style: TextStyle(color: Colors.white, fontSize: 12)),
                ],
              ),
              SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('• Pharmacy Outstanding:', style: TextStyle(color: Colors.white70, fontSize: 12)),
                  Text('\$45.00', style: TextStyle(color: Colors.white, fontSize: 12)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMetricTile(String title, String value, String sub, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: const Color(0xFF1E293B), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Icon(icon, color: color, size: 20), Text(sub, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold))]),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
          Text(title, style: const TextStyle(color: Colors.white54, fontSize: 11)),
        ],
      ),
    );
  }
}
