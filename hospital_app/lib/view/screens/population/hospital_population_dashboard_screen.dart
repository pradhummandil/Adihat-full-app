import 'package:flutter/material.dart';

class HospitalPopulationDashboardScreen extends StatelessWidget {
  const HospitalPopulationDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hospital Population & Quality Intelligence'),
        backgroundColor: const Color(0xFF0A2540),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Top Row KPI Metric Cards Grid
          Row(
            children: [
              Expanded(child: _buildMetricKpiCard('Inpatient Admissions', '142', 'Active Inpatients', Icons.local_hospital, const Color(0xFF0A2540))),
              const SizedBox(width: 12),
              Expanded(child: _buildMetricKpiCard('Bed Occupancy', '88.2%', '176 / 200 Beds', Icons.hotel, Colors.blue)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _buildMetricKpiCard('Length of Stay (ALOS)', '4.2 Days', '-0.4d Optimization', Icons.access_time, Colors.teal)),
              const SizedBox(width: 12),
              Expanded(child: _buildMetricKpiCard('30-Day Readmission', '3.8%', 'Below National Avg', Icons.replay, Colors.green)),
            ],
          ),
          const SizedBox(height: 20),

          // Clinical Disease Mix Breakdown
          const Text('Inpatient Diagnostic Disease Mix', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          _buildDiseaseMixCard('Cardiovascular Diseases (ICD I20-I50)', '42 Inpatients (29.5%)', 0.80, Colors.red),
          _buildDiseaseMixCard('Respiratory & Asthma (ICD J44-J45)', '34 Inpatients (23.9%)', 0.65, Colors.orange),
          _buildDiseaseMixCard('Endocrine & Type 2 Diabetes (ICD E11)', '28 Inpatients (19.7%)', 0.50, Colors.purple),
          _buildDiseaseMixCard('Gastrointestinal & Acute Surgical', '22 Inpatients (15.5%)', 0.35, Colors.blue),

          const SizedBox(height: 20),

          // Quality Indicators & Department KPIs
          const Text('Clinical Quality & Safety Indicators', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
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
                _buildQualityIndicatorRow('Hospital-Acquired Infection (HAI) Rate', '0.02% (Target < 0.05%)', Colors.green),
                _buildQualityIndicatorRow('In-Hospital Mortality Rate', '0.42% (Optimal Baseline)', Colors.green),
                _buildQualityIndicatorRow('ICU Mechanical Ventilation Duration', '2.8 Days Avg', Colors.teal),
                _buildQualityIndicatorRow('Surgical Site Infection (SSI) Rate', '0.00% (Zero Incidents)', Colors.green),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricKpiCard(String title, String value, String sub, IconData icon, Color color) {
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

  Widget _buildDiseaseMixCard(String disease, String count, double progress, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade300)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(disease, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)), Text(count, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: color))]),
          const SizedBox(height: 6),
          LinearProgressIndicator(value: progress, backgroundColor: Colors.grey.shade200, color: color, minHeight: 6),
        ],
      ),
    );
  }

  Widget _buildQualityIndicatorRow(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: Colors.black87)),
          Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: color)),
        ],
      ),
    );
  }
}
