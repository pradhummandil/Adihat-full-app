import 'package:flutter/material.dart';
import 'wearable_models.dart';
import 'wearables_platform_service.dart';

/// Full Interactive Wearables Hub & Biometric Live Stream Console Widget
class WearablesHubWidget extends StatefulWidget {
  final String patientId;

  const WearablesHubWidget({
    super.key,
    this.patientId = 'PADHE35100',
  });

  @override
  State<WearablesHubWidget> createState() => _WearablesHubWidgetState();
}

class _WearablesHubWidgetState extends State<WearablesHubWidget> {
  List<WearableDevice> _devices = [];
  WearableTelemetryData? _telemetry;
  AiWearableAnalysisResult? _aiResult;
  bool _isLoading = true;
  bool _isSyncing = false;
  bool _isAiRunning = false;

  @override
  void initState() {
    super.initState();
    _loadWearableData();
  }

  Future<void> _loadWearableData() async {
    setState(() => _isLoading = true);
    final devs = await WearablesPlatformService.getConnectedDevices(widget.patientId);
    final tel = await WearablesPlatformService.getLatestTelemetry(widget.patientId);

    if (mounted) {
      setState(() {
        _devices = devs;
        _telemetry = tel;
        _isLoading = false;
      });
    }
  }

  Future<void> _triggerRealtimeSync() async {
    setState(() => _isSyncing = true);
    await Future.delayed(const Duration(milliseconds: 1000));
    final tel = await WearablesPlatformService.getLatestTelemetry(widget.patientId);

    if (mounted) {
      setState(() {
        _telemetry = tel;
        _isSyncing = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Real-time IoT telemetry synchronized across Google Fit & BLE devices!')),
      );
    }
  }

  Future<void> _runAiTelemetryAnalysis() async {
    setState(() => _isAiRunning = true);
    final ai = await WearablesPlatformService.runAiAnalysis(widget.patientId);

    if (mounted) {
      setState(() {
        _aiResult = ai;
        _isAiRunning = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text('Wearables & Biometric IoT Hub', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(_isSyncing ? Icons.sync : Icons.refresh, color: Colors.cyanAccent),
            tooltip: 'Real-Time Sync',
            onPressed: _triggerRealtimeSync,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.cyanAccent))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Top Live Telemetry Header Banner
                _buildLiveTelemetryBanner(),
                const SizedBox(height: 16),

                // Connected Integration Sources Carousel
                const Text('Connected Wearable Integrations', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 10),
                SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: _devices.length,
                    itemBuilder: (ctx, idx) => _buildDeviceCard(_devices[idx]),
                  ),
                ),
                const SizedBox(height: 20),

                // Real-Time Biometric Vitals Dashboard Cards
                const Text('Real-Time Biometric Vitals Dashboard', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 12),
                if (_telemetry != null) ...[
                  Row(
                    children: [
                      Expanded(child: _buildVitalTile('Heart Rate', '${_telemetry!.heartRateBpm} BPM', 'Normal Sinus', Icons.favorite, Colors.redAccent)),
                      const SizedBox(width: 10),
                      Expanded(child: _buildVitalTile('SpO2 Blood Oxygen', '${_telemetry!.spO2Percentage}%', 'Optimal', Icons.water_drop, Colors.cyanAccent)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(child: _buildVitalTile('Blood Pressure', '${_telemetry!.systolicBp}/${_telemetry!.diastolicBp} mmHg', 'Normotensive', Icons.monitor_heart, Colors.greenAccent)),
                      const SizedBox(width: 10),
                      Expanded(child: _buildVitalTile('Sleep Architecture', '${_telemetry!.sleepHours} hrs', '${_telemetry!.deepSleepHours}h Deep', Icons.bedtime, Colors.purpleAccent)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  _buildActivityTile(_telemetry!.stepsCount, _telemetry!.activeCalories),
                ],
                const SizedBox(height: 20),

                // Gemini AI Telemetry Analysis Trigger & Card
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple.shade700,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: _runAiTelemetryAnalysis,
                  icon: const Icon(Icons.auto_awesome, color: Colors.white),
                  label: Text(_isAiRunning ? 'Analyzing Biometric Stream...' : 'Run Gemini AI Telemetry Analysis', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                ),
                if (_aiResult != null) ...[
                  const SizedBox(height: 16),
                  _buildAiAnalysisCard(_aiResult!),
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
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(radius: 4, backgroundColor: Colors.greenAccent),
                  SizedBox(width: 6),
                  Text('BIOMETRIC STREAM ACTIVE', style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 11)),
                ],
              ),
              SizedBox(height: 4),
              Text('Continuous 24/7 Monitoring', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF005AC4)),
            onPressed: _triggerRealtimeSync,
            icon: const Icon(Icons.sync, size: 14, color: Colors.white),
            label: const Text('Sync Now', style: TextStyle(color: Colors.white, fontSize: 11)),
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceCard(WearableDevice dev) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(_getDeviceSourceIcon(dev.source), color: Colors.cyanAccent, size: 18),
              Text('${dev.batteryLevelPercentage}%', style: const TextStyle(color: Colors.white54, fontSize: 10, fontWeight: FontWeight.bold)),
            ],
          ),
          Text(dev.deviceName, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11)),
          const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.greenAccent, size: 10),
              SizedBox(width: 4),
              Text('Synced', style: TextStyle(color: Colors.greenAccent, fontSize: 9)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildVitalTile(String title, String value, String sub, IconData icon, Color color) {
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

  Widget _buildActivityTile(int steps, int kcal) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: const Color(0xFF1E293B), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.orangeAccent.withValues(alpha: 0.3))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Daily Activity & Steps Tracker', style: TextStyle(color: Colors.white54, fontSize: 11)),
              const SizedBox(height: 4),
              Text('$steps Steps ($kcal kcal burned)', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
          const Icon(Icons.directions_walk, color: Colors.orangeAccent, size: 28),
        ],
      ),
    );
  }

  Widget _buildAiAnalysisCard(AiWearableAnalysisResult ai) {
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
                  Text('GEMINI AI BIOMETRIC ANALYSIS', style: TextStyle(color: Colors.purpleAccent, fontWeight: FontWeight.bold, fontSize: 12)),
                ],
              ),
              Text(ai.overallHealthStatus, style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 10)),
            ],
          ),
          const Divider(color: Colors.white10, height: 16),
          _buildAiRow('Arrhythmia Risk Score', ai.arrhythmiaRiskScore),
          _buildAiRow('Sleep Quality Score', ai.sleepQualityScore),
          _buildAiRow('Hypertension Alert Status', ai.hypertensionAlert),
          const SizedBox(height: 8),
          const Text('Clinical Recommendations:', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold, fontSize: 11)),
          ...ai.recommendations.map((r) => Text('• $r', style: const TextStyle(color: Colors.white, fontSize: 11))),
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

  IconData _getDeviceSourceIcon(WearableSource src) {
    switch (src) {
      case WearableSource.googleFit:
        return Icons.fitbit;
      case WearableSource.appleHealth:
        return Icons.apple;
      case WearableSource.fitbit:
        return Icons.watch;
      case WearableSource.garmin:
        return Icons.navigation;
      case WearableSource.samsungHealth:
        return Icons.phone_android;
      case WearableSource.bluetoothBle:
        return Icons.bluetooth;
    }
  }
}
