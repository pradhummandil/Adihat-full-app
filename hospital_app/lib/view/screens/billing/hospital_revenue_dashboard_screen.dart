import 'package:flutter/material.dart';

class HospitalRevenueDashboardScreen extends StatelessWidget {
  const HospitalRevenueDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hospital Revenue & Financial Dashboard'),
        backgroundColor: const Color(0xFF0A2540),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Top KPI Metric Cards Grid
          Row(
            children: [
              Expanded(child: _buildRevenueKpiCard("Today's Revenue", '₹4,85,200', '+14%', Icons.payments, const Color(0xFF0A2540))),
              const SizedBox(width: 12),
              Expanded(child: _buildRevenueKpiCard('Pending Bills', '₹1,24,000', '18 Bills', Icons.hourglass_top, Colors.orange)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _buildRevenueKpiCard('Insurance Claims', '₹8,45,000', '12 Claims', Icons.health_and_safety, Colors.blue)),
              const SizedBox(width: 12),
              Expanded(child: _buildRevenueKpiCard('Cash Collection', '₹1,12,000', 'Counter 1-4', Icons.account_balance_wallet, Colors.teal)),
            ],
          ),
          const SizedBox(height: 20),

          const Text('Department Revenue Breakdown', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),

          _buildDeptRevenueCard('Inpatient IPD Ward & ICU', '₹2,45,000', 0.85, Colors.blue),
          _buildDeptRevenueCard('Outpatient OPD Consultations', '₹95,000', 0.60, Colors.teal),
          _buildDeptRevenueCard('Pharmacy Dispensary Sales', '₹68,000', 0.50, Colors.green),
          _buildDeptRevenueCard('Radiology PACS & Pathology Labs', '₹52,000', 0.40, Colors.purple),
          _buildDeptRevenueCard('Emergency Ward Services', '₹25,200', 0.25, Colors.red),

          const SizedBox(height: 20),
          const Text('Top Revenue Sources & Monthly Trends', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade300),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 3))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Monthly Growth Trend', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    Text('July 2026: ₹1.42 Cr (+8.2%)', style: TextStyle(color: Color(0xFF0A2540), fontWeight: FontWeight.bold, fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 14),
                _buildTrendRow('TPA Insurance Cashless Pre-Auth', '₹62,00,000 (43.6%)'),
                _buildTrendRow('Direct Digital UPI / Card Payments', '₹48,50,000 (34.1%)'),
                _buildTrendRow('Government Scheme Subsidies', '₹31,50,000 (22.3%)'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRevenueKpiCard(String title, String value, String sub, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.3)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6, offset: const Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Icon(icon, color: color, size: 22), Text(sub, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold))]),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: color)),
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildDeptRevenueCard(String dept, String amount, double progress, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(dept, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)), Text(amount, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: color))]),
          const SizedBox(height: 6),
          LinearProgressIndicator(value: progress, backgroundColor: Colors.grey.shade200, color: color, minHeight: 6),
        ],
      ),
    );
  }

  Widget _buildTrendRow(String source, String amount) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(source, style: const TextStyle(fontSize: 12, color: Colors.black87)), Text(amount, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFF0A2540)))]),
    );
  }
}
