import 'package:flutter/material.dart';

class AdminFinancialDashboardScreen extends StatelessWidget {
  const AdminFinancialDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111827),
      appBar: AppBar(
        title: const Text('Enterprise Financial & Revenue Executive Console'),
        backgroundColor: const Color(0xFF1F2937),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Top Row KPI Metric Cards
          Row(
            children: [
              Expanded(child: _buildKpiCard('Total Revenue', '₹14.2 Cr', '+11.8%', Icons.account_balance, Colors.green)),
              const SizedBox(width: 12),
              Expanded(child: _buildKpiCard('Total Expenses', '₹8.6 Cr', '+4.2%', Icons.output, Colors.redAccent)),
              const SizedBox(width: 12),
              Expanded(child: _buildKpiCard('Outstanding Claims', '₹2.1 Cr', '48 Claims', Icons.hourglass_bottom, Colors.orange)),
              const SizedBox(width: 12),
              Expanded(child: _buildKpiCard('Collection Rate', '94.2%', 'Optimal', Icons.check_circle, Colors.cyan)),
            ],
          ),
          const SizedBox(height: 20),

          // AI Forecast & Insurance Performance Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildPanelCard(
                  title: 'Enterprise AI Financial Revenue Forecast',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildAiForecastRow('Projected Q3 2026 Revenue', '₹18.4 Cr (+16.5%)'),
                      _buildAiForecastRow('Predicted Insurance Claim Settlement Time', '14.2 Days (4d faster)'),
                      _buildAiForecastRow('Bad Debt & Default Risk Probability', '0.82% (Low Risk)'),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                        child: const Text('AI Insight: IPD occupancy rate surge projected to boost Q3 hospital billings by 16.5%.', style: TextStyle(color: Colors.greenAccent, fontSize: 11)),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildPanelCard(
                  title: 'TPA Insurance Partner Performance',
                  child: Column(
                    children: [
                      _buildInsuranceRow('Star Health & Allied', '₹4.2 Cr Approved', '98.2% Approval Rate'),
                      _buildInsuranceRow('HDFC ERGO Health', '₹3.1 Cr Approved', '95.4% Approval Rate'),
                      _buildInsuranceRow('ICICI Lombard Health', '₹2.8 Cr Approved', '93.1% Approval Rate'),
                      _buildInsuranceRow('Max Bupa (Niva Bupa)', '₹1.8 Cr Approved', '91.8% Approval Rate'),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Multi-Hospital Facility Financial Comparison Table
          _buildPanelCard(
            title: 'Facility Revenue & Expenses Comparison',
            child: Column(
              children: [
                _buildFacilityRow('ADIHAT Central Super Specialty', '₹8.4 Cr', '₹4.8 Cr', '₹3.6 Cr Net Profit', Colors.green),
                _buildFacilityRow('ADIHAT City Metro Hospital', '₹3.8 Cr', '₹2.4 Cr', '₹1.4 Cr Net Profit', Colors.blue),
                _buildFacilityRow('ADIHAT Emergency Care Center', '₹2.0 Cr', '₹1.4 Cr', '₹0.6 Cr Net Profit', Colors.teal),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKpiCard(String title, String value, String sub, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: const Color(0xFF1F2937), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white10)),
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

  Widget _buildPanelCard({required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF1F2937), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white10)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)), const SizedBox(height: 12), child]),
    );
  }

  Widget _buildAiForecastRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)), Text(value, style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 12))]),
    );
  }

  Widget _buildInsuranceRow(String partner, String approved, String rate) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.04), borderRadius: BorderRadius.circular(8)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(partner, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
          Text(approved, style: const TextStyle(color: Colors.cyanAccent, fontSize: 11)),
          Text(rate, style: const TextStyle(color: Colors.greenAccent, fontSize: 11, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildFacilityRow(String name, String rev, String exp, String profit, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.04), borderRadius: BorderRadius.circular(8)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
          Text('Rev: $rev', style: const TextStyle(color: Colors.white70, fontSize: 11)),
          Text('Exp: $exp', style: const TextStyle(color: Colors.redAccent, fontSize: 11)),
          Text(profit, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 11)),
        ],
      ),
    );
  }
}
