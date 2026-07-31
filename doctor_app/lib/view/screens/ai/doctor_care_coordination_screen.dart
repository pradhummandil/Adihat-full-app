import 'package:flutter/material.dart';
import 'package:adihat_shared_package/shared_package.dart';

class DoctorCareCoordinationScreen extends StatefulWidget {
  final String patientId;

  const DoctorCareCoordinationScreen({
    super.key,
    this.patientId = 'PADHE35100',
  });

  @override
  State<DoctorCareCoordinationScreen> createState() => _DoctorCareCoordinationScreenState();
}

class _DoctorCareCoordinationScreenState extends State<DoctorCareCoordinationScreen> {
  late String _activePatientId;
  Map<String, dynamic>? _overviewData;
  CareCoordinatorSummary? _summary;
  bool _isLoading = true;
  final TextEditingController _patientSearchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _activePatientId = widget.patientId;
    _patientSearchController.text = _activePatientId;
    _loadData();
  }

  @override
  void dispose() {
    _patientSearchController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    final data = await AiCareCoordinator.getDoctorCarePlanOverview(_activePatientId);
    if (mounted) {
      setState(() {
        _overviewData = data;
        _summary = data['summary'] as CareCoordinatorSummary?;
        _isLoading = false;
      });
    }
  }

  Future<void> _sendNudgeNotification() async {
    await AiCareCoordinator.sendPersonalizedNotification(
      patientId: _activePatientId,
      title: 'Doctor Reminder from Care Coordinator',
      message: 'Dr. John Doe recommends staying hydrated and completing your evening cardio walk.',
    );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('AI Care Nudge dispatched to Patient #$_activePatientId'),
          backgroundColor: const Color(0xFF005AC4),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _showAdjustTargetDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Adjust Patient Care Plan'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Target Hydration: 3,000 mL/day'),
            SizedBox(height: 8),
            Text('Target Exercise: 30 Min Low-Impact Walk'),
            SizedBox(height: 8),
            Text('Sodium Limit: <2,000 mg/day'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF005AC4)),
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Care plan targets updated!'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text('Save & Update Plan', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: Text('Care Coordinator Oversight ($_activePatientId)'),
        backgroundColor: const Color(0xFF005AC4),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadData,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Color(0xFF005AC4)))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Search / Patient ID switcher
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.search, color: Colors.grey),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _patientSearchController,
                          decoration: const InputDecoration(
                            hintText: 'Enter Patient ID (e.g. PADHE35100)',
                            border: InputBorder.none,
                          ),
                          onSubmitted: (val) {
                            if (val.trim().isNotEmpty) {
                              setState(() => _activePatientId = val.trim());
                              _loadData();
                            }
                          },
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF005AC4),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        onPressed: () {
                          if (_patientSearchController.text.trim().isNotEmpty) {
                            setState(() => _activePatientId = _patientSearchController.text.trim());
                            _loadData();
                          }
                        },
                        child: const Text('Load Plan', style: TextStyle(color: Colors.white, fontSize: 12)),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Compliance Overview Card
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFF005AC4).withValues(alpha: 0.2)),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF005AC4).withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'AI Care Plan Compliance Overview',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF005AC4)),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.green.shade50,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.green.shade200),
                            ),
                            child: Text(
                              'Score: ${_overviewData?['overallComplianceScore']}%',
                              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green, fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _buildMetricRow('Medication Adherence:', '${_overviewData?['medicationAdherenceRate']}', Colors.green),
                      const SizedBox(height: 8),
                      _buildMetricRow('Hydration Target:', '${_overviewData?['hydrationStatus']}', Colors.teal),
                      const SizedBox(height: 8),
                      _buildMetricRow('Exercise Adherence:', '${_overviewData?['exerciseAdherence']}', Colors.blue),
                      const SizedBox(height: 8),
                      _buildMetricRow('Stress Management:', '${_overviewData?['stressProtocolStatus']}', Colors.indigo),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Doctor Actions
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF005AC4),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: _sendNudgeNotification,
                        icon: const Icon(Icons.send, size: 16),
                        label: const Text('Send AI Nudge', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF005AC4),
                          side: const BorderSide(color: Color(0xFF005AC4)),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: _showAdjustTargetDialog,
                        icon: const Icon(Icons.tune, size: 16),
                        label: const Text('Adjust Targets', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                const Text('Active Reminders & Patient Tasks', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E293B))),
                const SizedBox(height: 10),

                if (_summary != null)
                  ..._summary!.todayHealthPlan.map((item) => _buildTaskRow(item)),
              ],
            ),
    );
  }

  Widget _buildMetricRow(String label, String value, Color valueColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, color: Colors.black87)),
        Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: valueColor)),
      ],
    );
  }

  Widget _buildTaskRow(DailyHealthPlanItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: item.isCompleted ? Colors.green.withValues(alpha: 0.3) : Colors.grey.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                item.isCompleted ? Icons.check_circle : Icons.pending_actions,
                color: item.isCompleted ? Colors.green : Colors.orange,
                size: 20,
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      decoration: item.isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  Text(
                    '${item.category.toUpperCase()} • ${item.scheduledTime}',
                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: item.isCompleted ? Colors.green.shade50 : Colors.orange.shade50,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              item.isCompleted ? 'Completed' : 'Pending',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: item.isCompleted ? Colors.green : Colors.orange.shade800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
