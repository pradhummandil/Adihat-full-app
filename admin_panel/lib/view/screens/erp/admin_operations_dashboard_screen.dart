import 'package:flutter/material.dart';

class AdminOperationsDashboardScreen extends StatelessWidget {
  const AdminOperationsDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111827),
      appBar: AppBar(
        title: const Text('Enterprise Hospital Operations Executive Console'),
        backgroundColor: const Color(0xFF1F2937),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Top KPI Metric Cards Row
          Row(
            children: [
              Expanded(child: _buildKpiCard('Total Employees', '1,248', '96.2% Attendance', Icons.people, Colors.blue)),
              const SizedBox(width: 12),
              Expanded(child: _buildKpiCard('Asset Uptime', '99.4%', '1,420 Active Assets', Icons.build, Colors.green)),
              const SizedBox(width: 12),
              Expanded(child: _buildKpiCard('Inventory Buffer', '86.4%', '42 Days Buffer', Icons.inventory, Colors.teal)),
              const SizedBox(width: 12),
              Expanded(child: _buildKpiCard('Vendor On-Time', '94.8%', '32 Active Vendors', Icons.local_shipping, Colors.orange)),
            ],
          ),
          const SizedBox(height: 20),

          // AI Operational Insights & Asset Health Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildPanelCard(
                  title: 'Enterprise AI Operations Telemetry',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildAiInsightRow('Predicted Medical Hardware Maintenance', 'GE MRI 3T Scanner (Due in 6 Days)'),
                      _buildAiInsightRow('OT Supply Chain Stock-Out Alert', 'Optimal Stock Level (42 Days Remaining)'),
                      _buildAiInsightRow('Shift Workforce Capacity Index', '100% Coverage across All ICU Bays'),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: Colors.cyan.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                        child: const Text('AI Optimization: Vendor Lead Time decreased by 2.4 days after automated Purchase Order dispatch.', style: TextStyle(color: Colors.cyanAccent, fontSize: 11)),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildPanelCard(
                  title: 'High-Value Biomedical Asset Uptime',
                  child: Column(
                    children: [
                      _buildAssetRow('GE MRI 3T Scanner', 'Radiology PACS', 'OPERATIONAL', 0.98, Colors.green),
                      _buildAssetRow('Siemens CT Somatom 128', 'Radiology PACS', 'OPERATIONAL', 0.96, Colors.green),
                      _buildAssetRow('Mindray ICU Ventilator V10', 'Intensive Care Unit', 'CALIBRATION DUE', 0.88, Colors.orange),
                      _buildAssetRow('Phillips HeartStart Defibrillator', 'Emergency Ward', 'OPERATIONAL', 1.0, Colors.green),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Vendor Rating & Purchase Orders Matrix
          _buildPanelCard(
            title: 'Top Vendor Performance & Active Procurement POs',
            child: Column(
              children: [
                _buildVendorRow('Siemens Healthineers', 'PO-9001 (₹12.5L)', 'Rating: 4.9 / 5.0 • 98% On-Time', Colors.green),
                _buildVendorRow('Philips Healthcare India', 'PO-8942 (₹8.2L)', 'Rating: 4.7 / 5.0 • 94% On-Time', Colors.blue),
                _buildVendorRow('Sun Pharmaceutical Industries', 'PO-8812 (₹4.5L)', 'Rating: 4.8 / 5.0 • 96% On-Time', Colors.teal),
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

  Widget _buildAiInsightRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)), Text(value, style: const TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold, fontSize: 12))]),
    );
  }

  Widget _buildAssetRow(String name, String dept, String status, double value, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(name, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)), Text(status, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 10))]),
          const SizedBox(height: 4),
          LinearProgressIndicator(value: value, backgroundColor: Colors.white10, color: color, minHeight: 5),
        ],
      ),
    );
  }

  Widget _buildVendorRow(String name, String po, String detail, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.04), borderRadius: BorderRadius.circular(8)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
          Text(po, style: const TextStyle(color: Colors.cyanAccent, fontSize: 11)),
          Text(detail, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
