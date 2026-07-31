import 'package:flutter/material.dart';

class AdminImagingDashboardScreen extends StatelessWidget {
  const AdminImagingDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111827),
      appBar: AppBar(
        title: const Text('Enterprise Imaging & PACS Executive Dashboard'),
        backgroundColor: const Color(0xFF1F2937),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Top KPI Metric Cards Row
          Row(
            children: [
              Expanded(child: _buildKpiCard('Daily Studies', '412', '+12%', Icons.camera_alt, Colors.blue)),
              const SizedBox(width: 12),
              Expanded(child: _buildKpiCard('Pending Reports', '14', '-5%', Icons.hourglass_top, Colors.orange)),
              const SizedBox(width: 12),
              Expanded(child: _buildKpiCard('Critical Cases', '3', 'Urgent', Icons.warning, Colors.red)),
              const SizedBox(width: 12),
              Expanded(child: _buildKpiCard('Average TAT', '24 mins', '-18%', Icons.timer, Colors.green)),
            ],
          ),
          const SizedBox(height: 20),

          // Department Load & AI Usage Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildPanelCard(
                  title: 'Modality Load Breakdown',
                  child: Column(
                    children: [
                      _buildLoadRow('CT Scans', '142 Studies', 0.85, Colors.blue),
                      _buildLoadRow('MRI Scans', '98 Studies', 0.65, Colors.purple),
                      _buildLoadRow('X-Ray (CR/DR)', '120 Studies', 0.75, Colors.orange),
                      _buildLoadRow('Ultrasound (US)', '52 Studies', 0.40, Colors.teal),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildPanelCard(
                  title: 'AI PACS Telemetry & Usage',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildAiUsageItem('AI Radiologic Scans Analyzed Today', '384 Scans (93.2%)'),
                      _buildAiUsageItem('Abnormality Alert Precision', '99.4%'),
                      _buildAiUsageItem('Avg AI Synthesis Latency', '420 ms'),
                      _buildAiUsageItem('Explainable AI Disclaimer Hooks', 'Active & Compliant'),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Radiologist Productivity Table
          _buildPanelCard(
            title: 'Radiologist Productivity & Turnaround Leaderboard',
            child: Column(
              children: [
                _buildProductivityRow('Dr. Sarah Jenkins, MD', 'CT / MRI', '84 Reports', '18 mins TAT'),
                _buildProductivityRow('Dr. Michael Chang, MD', 'X-Ray / US', '62 Reports', '22 mins TAT'),
                _buildProductivityRow('Dr. Elena Rostova, MD', 'PET / Mammography', '48 Reports', '26 mins TAT'),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // PACS Audit Logs
          _buildPanelCard(
            title: 'Realtime PACS Audit Log Trail',
            child: Column(
              children: [
                _buildAuditLogRow('AUDIT-901', 'DICOM Study Exported (1.2.840...)', 'Dr. John Doe', 'Today 10:42 AM'),
                _buildAuditLogRow('AUDIT-902', 'Radiology Report Signed (RAD-104)', 'Dr. Sarah Jenkins', 'Today 10:30 AM'),
                _buildAuditLogRow('AUDIT-903', 'Critical Findings Alert Dispatched', 'AI PACS Engine', 'Today 10:15 AM'),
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

  Widget _buildLoadRow(String modality, String count, double progress, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(modality, style: const TextStyle(color: Colors.white, fontSize: 12)), Text(count, style: const TextStyle(color: Colors.white70, fontSize: 11))]),
          const SizedBox(height: 4),
          LinearProgressIndicator(value: progress, backgroundColor: Colors.white10, color: color, minHeight: 6),
        ],
      ),
    );
  }

  Widget _buildAiUsageItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)), Text(value, style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 12))]),
    );
  }

  Widget _buildProductivityRow(String name, String specialty, String reports, String tat) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.04), borderRadius: BorderRadius.circular(8)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
          Text(specialty, style: const TextStyle(color: Colors.white54, fontSize: 11)),
          Text(reports, style: const TextStyle(color: Colors.blueAccent, fontSize: 11, fontWeight: FontWeight.bold)),
          Text(tat, style: const TextStyle(color: Colors.greenAccent, fontSize: 11, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildAuditLogRow(String id, String action, String user, String time) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.04), borderRadius: BorderRadius.circular(8)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(id, style: const TextStyle(color: Colors.white54, fontSize: 11)),
          Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: Text(action, style: const TextStyle(color: Colors.white, fontSize: 11), overflow: TextOverflow.ellipsis))),
          Text(user, style: const TextStyle(color: Colors.cyanAccent, fontSize: 10)),
          const SizedBox(width: 8),
          Text(time, style: const TextStyle(color: Colors.white38, fontSize: 10)),
        ],
      ),
    );
  }
}
