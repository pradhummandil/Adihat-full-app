import 'package:flutter/material.dart';
import 'package:adihat_shared_package/shared_package.dart';

class AdminCareCoordinatorAnalyticsScreen extends StatefulWidget {
  const AdminCareCoordinatorAnalyticsScreen({super.key});

  @override
  State<AdminCareCoordinatorAnalyticsScreen> createState() => _AdminCareCoordinatorAnalyticsScreenState();
}

class _AdminCareCoordinatorAnalyticsScreenState extends State<AdminCareCoordinatorAnalyticsScreen> {
  Map<String, dynamic>? _analyticsData;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAnalytics();
  }

  Future<void> _loadAnalytics() async {
    setState(() => _isLoading = true);
    final data = await AiCareCoordinator.getAdminCareCoordinatorAnalytics();
    if (mounted) {
      setState(() {
        _analyticsData = data;
        _isLoading = false;
      });
    }
  }

  Future<void> _triggerBatchNudge(String patientId, String name) async {
    await AiCareCoordinator.sendPersonalizedNotification(
      patientId: patientId,
      title: 'Care Coordinator Follow-Up',
      message: 'Hello $name, your Care Coordinator noticed lower adherence today. Please complete your scheduled tasks.',
    );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Batch AI Nudge dispatched to $name ($patientId)'),
          backgroundColor: Colors.orange.shade800,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111827),
      appBar: AppBar(
        title: const Text('AI Care Coordinator Analytics & Oversight', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1F2937),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _loadAnalytics,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.blue))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Top metrics row
                Row(
                  children: [
                    Expanded(
                      child: _buildMetricTile(
                        'Active Care Plans',
                        '${_analyticsData?['activeCarePlans'] ?? 0}',
                        Icons.smart_toy,
                        Colors.blue,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildMetricTile(
                        'Avg Adherence',
                        '${_analyticsData?['avgAdherenceRate'] ?? 0}%',
                        Icons.trending_up,
                        Colors.green,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildMetricTile(
                        'Daily Notifications',
                        '${_analyticsData?['dailyNotificationsDispatched'] ?? 0}',
                        Icons.notifications_active,
                        Colors.orange,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildMetricTile(
                        'Risk Alerts',
                        '${_analyticsData?['highRiskAlerts'] ?? 0}',
                        Icons.warning_amber,
                        Colors.redAccent,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                const Text(
                  'Category Adherence Breakdown',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 12),

                _buildCategoryBreakdown(),

                const SizedBox(height: 24),

                const Text(
                  'High-Risk Patients Requiring Intervention',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 12),

                _buildRiskPatientsTable(),
              ],
            ),
    );
  }

  Widget _buildMetricTile(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1F2937),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 10),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
          const SizedBox(height: 2),
          Text(title, style: const TextStyle(color: Colors.white54, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildCategoryBreakdown() {
    final Map<String, dynamic> breakdown = _analyticsData?['categoryBreakdown'] as Map<String, dynamic>? ?? {};

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1F2937),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: breakdown.entries.map((e) {
          final val = (e.value as num).toDouble();
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                SizedBox(
                  width: 120,
                  child: Text(e.key, style: const TextStyle(color: Colors.white70, fontSize: 13)),
                ),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: val / 100,
                      backgroundColor: Colors.white12,
                      valueColor: AlwaysStoppedAnimation<Color>(val > 90 ? Colors.green : (val > 80 ? Colors.blue : Colors.orange)),
                      minHeight: 8,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text('$val%', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildRiskPatientsTable() {
    final List riskPatients = _analyticsData?['riskPatients'] as List? ?? [];

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1F2937),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: riskPatients.map((p) {
          final item = p as Map<String, dynamic>;
          final id = item['id'] as String;
          final name = item['name'] as String;
          final adh = item['adherence'] as int;
          final reason = item['reason'] as String;

          return Container(
            padding: const EdgeInsets.all(14),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.white10)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.red.withValues(alpha: 0.2),
                      child: Text(name[0], style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('$name ($id)', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                        Text(reason, style: const TextStyle(color: Colors.white54, fontSize: 11)),
                      ],
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text('$adh% Adherence', style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 12)),
                    const SizedBox(width: 12),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange.shade800,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () => _triggerBatchNudge(id, name),
                      icon: const Icon(Icons.notifications_active, size: 14),
                      label: const Text('Send Nudge', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
