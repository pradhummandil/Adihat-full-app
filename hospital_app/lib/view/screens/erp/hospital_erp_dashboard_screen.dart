import 'package:flutter/material.dart';

class HospitalErpDashboardScreen extends StatelessWidget {
  const HospitalErpDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hospital Resource Planning (ERP) Dashboard'),
        backgroundColor: const Color(0xFF0A2540),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Executive ERP KPI Cards Grid
          Row(
            children: [
              Expanded(child: _buildErpKpiCard('Total Staff', '248', '18 Active Shifts', Icons.badge, const Color(0xFF0A2540))),
              const SizedBox(width: 12),
              Expanded(child: _buildErpKpiCard('Medical Assets', '1,420', '98.4% Operational', Icons.medical_services, Colors.blue)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _buildErpKpiCard('Purchase Orders', '8 Active', '₹14.5L Total', Icons.shopping_cart, Colors.orange)),
              const SizedBox(width: 12),
              Expanded(child: _buildErpKpiCard('Facility Status', '99.8%', 'Power & Water OK', Icons.business, Colors.teal)),
            ],
          ),
          const SizedBox(height: 20),

          // Department & Employee Roster Summary
          const Text('Organizational Departments & Workforce', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          _buildDeptRow('Cardiology Department', '24 Staff Members • HOD: Dr. John Doe', 'ACTIVE', Colors.green),
          _buildDeptRow('Radiology PACS Center', '18 Staff Members • HOD: Dr. Sarah Jenkins', 'ACTIVE', Colors.green),
          _buildDeptRow('Intensive Care Unit (ICU)', '32 Staff Members • HOD: Dr. Elena Rostova', 'ACTIVE', Colors.green),

          const SizedBox(height: 20),

          // Inventory & Biomedical Assets Roster
          const Text('Inventory Stock & Maintenance Roster', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          _buildStockItem('GE MRI 3T Scanner', 'Biomedical Asset • Calibration Passed', 'OPERATIONAL', Colors.blue),
          _buildStockItem('ICU Ventilators (Batch V10)', '12 Units • Preventive Service Due in 14d', 'ATTENTION DUE', Colors.orange),
          _buildStockItem('OT Surgical Consumables Store', 'Main Store • 84% Stock Level', 'HEALTHY', Colors.green),

          const SizedBox(height: 20),

          // Purchase Orders & Facility Maintenance
          const Text('Procurement & Facility Tickets', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          _buildTicketRow('PO-9001 (Siemens Healthineers)', '₹12.5L • Contrast Media & Reagents', 'ISSUED', Colors.blue),
          _buildTicketRow('TCK-402 (Room B-104 HVAC)', 'High Priority • Cooling Tower Maintenance', 'IN PROGRESS', Colors.orange),
        ],
      ),
    );
  }

  Widget _buildErpKpiCard(String title, String value, String sub, IconData icon, Color color) {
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
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Icon(icon, color: color, size: 22), Text(sub, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold))]),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: color)),
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildDeptRow(String name, String detail, String status, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade300)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)), Text(detail, style: const TextStyle(color: Colors.black54, fontSize: 11))]),
          Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(6)), child: Text(status, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 10))),
        ],
      ),
    );
  }

  Widget _buildStockItem(String title, String subtitle, String status, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade300)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)), Text(subtitle, style: const TextStyle(color: Colors.black54, fontSize: 11))]),
          Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(6)), child: Text(status, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 10))),
        ],
      ),
    );
  }

  Widget _buildTicketRow(String title, String subtitle, String status, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade300)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)), Text(subtitle, style: const TextStyle(color: Colors.black54, fontSize: 11))]),
          Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(6)), child: Text(status, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 10))),
        ],
      ),
    );
  }
}
