import 'package:flutter/material.dart';
import 'rpm_models.dart';
import 'rpm_platform_service.dart';

/// Full Interactive Remote Patient Monitoring (RPM) Console & Dashboard Widget
class RpmDashboardWidget extends StatefulWidget {
  final String patientId;
  final String doctorId;
  final bool isDoctorView;

  const RpmDashboardWidget({
    super.key,
    this.patientId = 'PADHE35100',
    this.doctorId = 'DOC-101',
    this.isDoctorView = false,
  });

  @override
  State<RpmDashboardWidget> createState() => _RpmDashboardWidgetState();
}

class _RpmDashboardWidgetState extends State<RpmDashboardWidget> {
  late bool _isDoctorViewMode;
  RpmVitalRecord? _vitals;
  List<DoctorRpmAlert> _alerts = [];
  AiRpmRiskPrediction? _aiPrediction;
  bool _isLoading = true;
  bool _isAiRunning = false;

  @override
  void initState() {
    super.initState();
    _isDoctorViewMode = widget.isDoctorView;
    _loadRpmData();
  }

  Future<void> _loadRpmData() async {
    setState(() => _isLoading = true);
    final v = await RpmPlatformService.getPatientRpmVitals(widget.patientId);
    final a = await RpmPlatformService.getDoctorAlerts(widget.doctorId);

    if (mounted) {
      setState(() {
        _vitals = v;
        _alerts = a;
        _isLoading = false;
      });
    }
  }

  Future<void> _runAiRiskPrediction() async {
    setState(() => _isAiRunning = true);
    final ai = await RpmPlatformService.runAiRiskPrediction(widget.patientId);

    if (mounted) {
      setState(() {
        _aiPrediction = ai;
        _isAiRunning = false;
      });
    }
  }

  void _showLogComplianceDialog() {
    final takenController = TextEditingController(text: '4');
    final prescribedController = TextEditingController(text: '4');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.medication, color: Colors.teal),
            SizedBox(width: 8),
            Text('Log Today\'s Medication Compliance', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: takenController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Doses Taken Today', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: prescribedController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Total Prescribed Doses', border: OutlineInputBorder()),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
            onPressed: () async {
              final taken = int.tryParse(takenController.text.trim()) ?? 4;
              final prescribed = int.tryParse(prescribedController.text.trim()) ?? 4;
              final messenger = ScaffoldMessenger.of(context);
              final nav = Navigator.of(ctx);

              await RpmPlatformService.logMedicationCompliance(widget.patientId, taken, prescribed);

              nav.pop();
              messenger.showSnackBar(
                const SnackBar(content: Text('Medication compliance logged: 100% adherence!')),
              );
            },
            child: const Text('Save Compliance Log', style: TextStyle(color: Colors.white)),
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
        title: Text(_isDoctorViewMode ? 'Hospital Tele-ICU RPM Command' : 'Remote Patient Monitoring (RPM)', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(_isDoctorViewMode ? Icons.person : Icons.local_hospital, color: Colors.cyanAccent),
            tooltip: _isDoctorViewMode ? 'Switch to Patient View' : 'Switch to Doctor Tele-ICU View',
            onPressed: () => setState(() => _isDoctorViewMode = !_isDoctorViewMode),
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _loadRpmData,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.cyanAccent))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Top Live Telemedicine / RPM Header Banner
                _buildLiveTelemetryBanner(),
                const SizedBox(height: 16),

                // Doctor Alerts Feed Section (Doctor View Mode)
                if (_isDoctorViewMode) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Doctor Abnormal Vitals Alerts Feed', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: Colors.red.shade900.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(8)),
                        child: Text('${_alerts.length} ALERTS', style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 10)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ..._alerts.map((a) => _buildAlertCard(a)),
                  const SizedBox(height: 20),
                ],

                // Live Vitals Continuous Stream Cards
                const Text('Live Continuous Vitals Stream', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 12),
                if (_vitals != null) ...[
                  Row(
                    children: [
                      Expanded(child: _buildVitalCard('Heart Rate', '${_vitals!.heartRate} BPM', 'Normal Sinus', Icons.favorite, Colors.redAccent)),
                      const SizedBox(width: 10),
                      Expanded(child: _buildVitalCard('SpO2 Saturation', '${_vitals!.spO2}%', 'Optimal', Icons.water_drop, Colors.cyanAccent)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(child: _buildVitalCard('Blood Pressure', '${_vitals!.systolicBp}/${_vitals!.diastolicBp} mmHg', 'Normotensive', Icons.monitor_heart, Colors.greenAccent)),
                      const SizedBox(width: 10),
                      Expanded(child: _buildVitalCard('Blood Glucose', '${_vitals!.glucoseMgDl.toInt()} mg/dL', 'Fasting Normal', Icons.bloodtype, Colors.amberAccent)),
                    ],
                  ),
                ],
                const SizedBox(height: 20),

                // Medication Compliance Section
                _buildMedicationComplianceCard(),
                const SizedBox(height: 20),

                // Gemini AI Risk Prediction Button & Results Card
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple.shade700,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: _runAiRiskPrediction,
                  icon: const Icon(Icons.auto_awesome, color: Colors.white),
                  label: Text(_isAiRunning ? 'Calculating Risk Models...' : 'Run Gemini AI Decompensation Risk Model', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                ),
                if (_aiPrediction != null) ...[
                  const SizedBox(height: 16),
                  _buildAiPredictionCard(_aiPrediction!),
                ],
              ],
            ),
    );
  }

  Widget _buildLiveTelemetryBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.cyanAccent.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  CircleAvatar(radius: 4, backgroundColor: Colors.greenAccent),
                  SizedBox(width: 6),
                  Text('TELE-ICU MONITORING ACTIVE', style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 11)),
                ],
              ),
              const SizedBox(height: 4),
              Text(_isDoctorViewMode ? 'Tele-ICU Command Console' : 'Robert Chen (ID: PADHE35100)', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: Colors.blue.shade900.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(10)),
            child: const Text('24/7 Live Stream', style: TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold, fontSize: 10)),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertCard(DoctorRpmAlert alert) {
    final isCritical = alert.severity == RpmAlertSeverity.critical;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isCritical ? Colors.red.shade900.withValues(alpha: 0.6) : Colors.amber.shade900.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isCritical ? Colors.redAccent : Colors.amberAccent),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(alert.patientName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(color: isCritical ? Colors.red : Colors.amber, borderRadius: BorderRadius.circular(6)),
                child: Text(alert.severity.name.toUpperCase(), style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 9)),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(alert.alertMessage, style: const TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 4),
          Text('Trigger: ${alert.triggerValue}', style: const TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildVitalCard(String title, String value, String sub, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: const Color(0xFF1E293B), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: color, size: 22),
              Text(sub, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
          Text(title, style: const TextStyle(color: Colors.white54, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildMedicationComplianceCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.teal.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.medication, color: Colors.tealAccent, size: 20),
                  SizedBox(width: 6),
                  Text('Medication Compliance Adherence', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                ],
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4)),
                onPressed: _showLogComplianceDialog,
                child: const Text('Log Today', style: TextStyle(color: Colors.white, fontSize: 10)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Adherence Rate: 88.5%', style: TextStyle(color: Colors.tealAccent, fontWeight: FontWeight.bold, fontSize: 13)),
              Text('4 / 4 Doses Logged Today', style: TextStyle(color: Colors.white54, fontSize: 11)),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: const LinearProgressIndicator(
              value: 0.885,
              backgroundColor: Colors.white12,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.tealAccent),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAiPredictionCard(AiRpmRiskPrediction ai) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1F2937),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.purpleAccent.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.auto_awesome, color: Colors.purpleAccent, size: 18),
                  SizedBox(width: 6),
                  Text('GEMINI AI DECOMPENSATION PREDICTION', style: TextStyle(color: Colors.purpleAccent, fontWeight: FontWeight.bold, fontSize: 12)),
                ],
              ),
              Text(ai.decompensationRiskScore, style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 10)),
            ],
          ),
          const Divider(color: Colors.white10, height: 16),
          _buildAiRow('30-Day Readmission Risk', ai.readmissionRisk30Day),
          _buildAiRow('Adherence Score', ai.adherenceScore),
          const SizedBox(height: 8),
          Text(ai.aiImpression, style: const TextStyle(color: Colors.white, fontSize: 12)),
          const SizedBox(height: 8),
          const Text('Recommended Interventions:', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold, fontSize: 11)),
          ...ai.recommendedInterventions.map((r) => Text('• $r', style: const TextStyle(color: Colors.white, fontSize: 11))),
        ],
      ),
    );
  }

  Widget _buildAiRow(String label, String val) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white54, fontSize: 11)),
          Text(val, style: const TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold, fontSize: 11)),
        ],
      ),
    );
  }
}
