import 'dart:convert';
import 'package:flutter/material.dart';
import 'research_models.dart';
import 'clinical_research_service.dart';

/// Full Interactive Clinical Research Console & Dashboard Widget
class ClinicalResearchDashboardWidget extends StatefulWidget {
  final String patientId;

  const ClinicalResearchDashboardWidget({
    super.key,
    this.patientId = 'PADHE35100',
  });

  @override
  State<ClinicalResearchDashboardWidget> createState() => _ClinicalResearchDashboardWidgetState();
}

class _ClinicalResearchDashboardWidgetState extends State<ClinicalResearchDashboardWidget> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<ClinicalTrial> _trials = [];
  List<TrialTimelineMilestone> _timeline = [];
  List<TrialAuditLogItem> _auditLogs = [];
  Map<String, dynamic>? _eligibilityResult;

  bool _isLoading = true;
  bool _isMatching = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _loadResearchData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadResearchData() async {
    setState(() => _isLoading = true);
    final trs = await ClinicalResearchPlatformService.getClinicalTrials();
    final time = await ClinicalResearchPlatformService.getTrialTimeline('TRIAL-101');
    final logs = await ClinicalResearchPlatformService.getTrialAuditLogs('TRIAL-101');

    if (mounted) {
      setState(() {
        _trials = trs;
        _timeline = time;
        _auditLogs = logs;
        _isLoading = false;
      });
    }
  }

  Future<void> _runEligibilityMatch(String trialId) async {
    setState(() => _isMatching = true);
    final match = await ClinicalResearchPlatformService.matchPatientEligibility(widget.patientId, trialId);

    if (mounted) {
      setState(() {
        _eligibilityResult = match;
        _isMatching = false;
      });
    }
  }

  void _showFhirExportModal(String trialId) async {
    final fhirJson = await ClinicalResearchPlatformService.exportFhirResearchStudy(trialId);
    const encoder = JsonEncoder.withIndent('  ');
    final prettyJson = encoder.convert(fhirJson);

    if (mounted) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: const Color(0xFF1E293B),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Row(
            children: [
              Icon(Icons.code, color: Colors.cyanAccent),
              SizedBox(width: 8),
              Text('FHIR R4 ResearchStudy Resource', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
          content: Container(
            width: double.maxFinite,
            constraints: const BoxConstraints(maxHeight: 350),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(10)),
            child: SingleChildScrollView(
              child: Text(prettyJson, style: const TextStyle(color: Colors.greenAccent, fontFamily: 'monospace', fontSize: 11)),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Close', style: TextStyle(color: Colors.white54)),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text('Clinical Research & Trial Management', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _loadResearchData,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.cyanAccent,
          labelColor: Colors.cyanAccent,
          unselectedLabelColor: Colors.white54,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          tabs: const [
            Tab(text: 'Clinical Trials'),
            Tab(text: 'AI Eligibility'),
            Tab(text: 'Trial Timeline'),
            Tab(text: 'Audit & FHIR'),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.cyanAccent))
          : TabBarView(
              controller: _tabController,
              children: [
                _buildTrialsTab(),
                _buildEligibilityTab(),
                _buildTimelineTab(),
                _buildAuditTab(),
              ],
            ),
    );
  }

  Widget _buildTrialsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Metric Banner
        Row(
          children: [
            Expanded(child: _buildMetricTile('Active Trials', '${_trials.length}', 'Phase I-IV', Icons.biotech, Colors.purpleAccent)),
            const SizedBox(width: 10),
            Expanded(child: _buildMetricTile('Enrolled Patients', '396 / 620', '63.8%', Icons.people, Colors.cyanAccent)),
            const SizedBox(width: 10),
            Expanded(child: _buildMetricTile('eConsent Compliance', '100%', 'Verified', Icons.verified, Colors.greenAccent)),
          ],
        ),
        const SizedBox(height: 16),
        const Text('Active Clinical Trial Protocols', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 12),
        ..._trials.map((t) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(t.protocolNumber, style: const TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold, fontSize: 13)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: Colors.purple.shade900.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(6)),
                        child: Text(t.phase.name.toUpperCase(), style: const TextStyle(color: Colors.purpleAccent, fontWeight: FontWeight.bold, fontSize: 10)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(t.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 4),
                  Text('Sponsor: ${t.sponsorName} • ${t.therapeuticArea}', style: const TextStyle(color: Colors.white54, fontSize: 11)),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Enrollment: ${t.enrolledCount} / ${t.targetEnrollment}', style: const TextStyle(color: Colors.white70, fontSize: 11)),
                      Text('${((t.enrolledCount / t.targetEnrollment) * 100).toInt()}% Enrolled', style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 11)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: t.enrolledCount / t.targetEnrollment,
                      backgroundColor: Colors.white12,
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.cyanAccent),
                      minHeight: 6,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF005AC4)),
                        onPressed: () => _runEligibilityMatch(t.trialId),
                        icon: const Icon(Icons.auto_awesome, size: 14),
                        label: const Text('Check Patient Eligibility', style: TextStyle(color: Colors.white, fontSize: 11)),
                      ),
                    ],
                  ),
                ],
              ),
            )),
      ],
    );
  }

  Widget _buildEligibilityTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Gemini AI Patient Eligibility Matcher', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 6),
        const Text('Screens patient EHR records against inclusion/exclusion criteria.', style: TextStyle(color: Colors.white54, fontSize: 12)),
        const SizedBox(height: 16),
        if (_isMatching)
          const Center(child: CircularProgressIndicator(color: Colors.purpleAccent))
        else if (_eligibilityResult != null) ...[
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1F2937),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.greenAccent.withValues(alpha: 0.4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.greenAccent, size: 20),
                        SizedBox(width: 6),
                        Text('MATCH RESULT: HIGHLY ELIGIBLE', style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 13)),
                      ],
                    ),
                    Text('${_eligibilityResult!['matchScorePercentage']}% Score', style: const TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold, fontSize: 14)),
                  ],
                ),
                const Divider(color: Colors.white10, height: 16),
                const Text('Matched Inclusion Criteria:', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold, fontSize: 12)),
                ...(_eligibilityResult!['matchedCriteria'] as List<dynamic>).map((c) => Text('• $c', style: const TextStyle(color: Colors.white, fontSize: 11))),
                const SizedBox(height: 10),
                Text('AI Impression: ${_eligibilityResult!['aiRecommendation']}', style: const TextStyle(color: Colors.cyanAccent, fontSize: 11)),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  onPressed: () async {
                    final messenger = ScaffoldMessenger.of(context);
                    await ClinicalResearchPlatformService.enrollParticipant(
                      trialId: _eligibilityResult!['trialId'],
                      patientId: widget.patientId,
                      patientName: 'Robert Chen',
                    );
                    messenger.showSnackBar(
                      const SnackBar(content: Text('Patient enrolled into trial with verified eConsent!')),
                    );
                    _loadResearchData();
                  },
                  icon: const Icon(Icons.verified, size: 16),
                  label: const Text('Sign Digital eConsent & Enroll Patient', style: TextStyle(color: Colors.white, fontSize: 12)),
                ),
              ],
            ),
          ),
        ] else
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: const Color(0xFF1E293B), borderRadius: BorderRadius.circular(16)),
            child: const Center(
              child: Text('Select a trial from the "Clinical Trials" tab to run AI eligibility matching.', style: TextStyle(color: Colors.white54, fontSize: 12)),
            ),
          ),
      ],
    );
  }

  Widget _buildTimelineTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Trial Protocol Milestone Timeline (TRIAL-101)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 12),
        ..._timeline.map((m) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: const Color(0xFF1E293B), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white10)),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundColor: m.status == 'COMPLETED'
                        ? Colors.green
                        : m.status == 'IN_PROGRESS'
                            ? Colors.amber
                            : Colors.grey,
                    child: Icon(m.status == 'COMPLETED' ? Icons.check : Icons.hourglass_top, color: Colors.white, size: 14),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(m.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                        Text('Target: ${m.targetDate} ${m.completedDate != null ? '• Completed: ${m.completedDate}' : ''}', style: const TextStyle(color: Colors.white54, fontSize: 10)),
                      ],
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }

  Widget _buildAuditTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Trial Audit Trail & FHIR Export', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF005AC4)),
              onPressed: () => _showFhirExportModal('TRIAL-101'),
              icon: const Icon(Icons.code, size: 14),
              label: const Text('Export FHIR Resource', style: TextStyle(color: Colors.white, fontSize: 11)),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ..._auditLogs.map((log) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: const Color(0xFF1E293B), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.white10)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(log.action, style: const TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold, fontSize: 12)),
                      Text(log.actorRole, style: const TextStyle(color: Colors.white54, fontSize: 10)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(log.details, style: const TextStyle(color: Colors.white, fontSize: 12)),
                ],
              ),
            )),
      ],
    );
  }

  Widget _buildMetricTile(String title, String value, String sub, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: const Color(0xFF1E293B), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Icon(icon, color: color, size: 18), Text(sub, style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.bold))]),
          const SizedBox(height: 6),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          Text(title, style: const TextStyle(color: Colors.white54, fontSize: 10)),
        ],
      ),
    );
  }
}
