import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DoctorVideoConsultationScreen extends StatefulWidget {
  final String meetingId;
  final String patientName;
  final String patientId;

  const DoctorVideoConsultationScreen({
    Key? key,
    this.meetingId = 'MTG-1001',
    this.patientName = 'Prashant Pradhan',
    this.patientId = 'PADHE35100',
  }) : super(key: key);

  @override
  State<DoctorVideoConsultationScreen> createState() => _DoctorVideoConsultationScreenState();
}

class _DoctorVideoConsultationScreenState extends State<DoctorVideoConsultationScreen> {
  bool _isCallActive = false;
  bool _showSidePanel = true;
  bool _isMicMuted = false;
  bool _isCameraOff = false;

  void _acceptCall() {
    setState(() => _isCallActive = true);
    Get.snackbar(
      'Consultation Started',
      'Connected to ${widget.patientName}',
      backgroundColor: const Color(0xFF005AC4),
      colorText: Colors.white,
    );
  }

  void _rejectCall() {
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: Text('Telemedicine Console - ${widget.patientName}'),
        backgroundColor: const Color(0xFF005AC4),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(12)),
            child: const Row(
              children: [
                Icon(Icons.wifi, color: Colors.greenAccent, size: 14),
                SizedBox(width: 4),
                Text('54 ms • 1080p', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          IconButton(
            icon: Icon(_showSidePanel ? Icons.subtitles_off : Icons.subtitles, color: Colors.white),
            onPressed: () => setState(() => _showSidePanel = !_showSidePanel),
          ),
        ],
      ),
      body: Row(
        children: [
          // Main Video Consultation Workspace
          Expanded(
            child: Stack(
              children: [
                // Video View / Preview
                Positioned.fill(
                  child: _isCallActive
                      ? Container(
                          color: Colors.blueGrey.shade900,
                          child: const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.person, size: 80, color: Colors.white54),
                                SizedBox(height: 12),
                                Text('Live Patient Video Feed', style: TextStyle(color: Colors.white70, fontSize: 16)),
                              ],
                            ),
                          ),
                        )
                      : Container(
                          color: Colors.black87,
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const CircleAvatar(
                                  radius: 40,
                                  backgroundColor: Color(0xFF005AC4),
                                  child: Icon(Icons.person, size: 40, color: Colors.white),
                                ),
                                const SizedBox(height: 14),
                                Text('Incoming Call from ${widget.patientName}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                                const SizedBox(height: 6),
                                Text('Patient ID: ${widget.patientId} • Scheduled 10:30 AM', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                                const SizedBox(height: 24),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    ElevatedButton.icon(
                                      style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12)),
                                      icon: const Icon(Icons.call_end),
                                      label: const Text('Decline'),
                                      onPressed: _rejectCall,
                                    ),
                                    const SizedBox(width: 16),
                                    ElevatedButton.icon(
                                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF005AC4), foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12)),
                                      icon: const Icon(Icons.videocam),
                                      label: const Text('Accept Call'),
                                      onPressed: _acceptCall,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                ),

                // Top Floating Timer & Actions Bar
                if (_isCallActive)
                  Positioned(
                    top: 16,
                    left: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(color: Colors.black70, borderRadius: BorderRadius.circular(20)),
                      child: const Row(
                        children: [
                          Icon(Icons.timer, color: Colors.redAccent, size: 16),
                          SizedBox(width: 6),
                          Text('Duration: 08:42', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                        ],
                      ),
                    ),
                  ),

                // Bottom Control Toolbar
                Positioned(
                  bottom: 24,
                  left: 20,
                  right: 20,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                    decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(30)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        IconButton(
                          icon: Icon(_isMicMuted ? Icons.mic_off : Icons.mic, color: _isMicMuted ? Colors.red : Colors.white),
                          onPressed: () => setState(() => _isMicMuted = !_isMicMuted),
                        ),
                        IconButton(
                          icon: Icon(_isCameraOff ? Icons.videocam_off : Icons.videocam, color: _isCameraOff ? Colors.red : Colors.white),
                          onPressed: () => setState(() => _isCameraOff = !_isCameraOff),
                        ),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF005AC4), foregroundColor: Colors.white),
                          icon: const Icon(Icons.edit_note, size: 18),
                          label: const Text('Rx Builder'),
                          onPressed: () {},
                        ),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),
                          icon: const Icon(Icons.note_add, size: 18),
                          label: const Text('SOAP Notes'),
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: const Icon(Icons.call_end, color: Colors.white),
                          style: IconButton.styleFrom(backgroundColor: Colors.red, padding: const EdgeInsets.all(10)),
                          onPressed: _rejectCall,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Patient Summary Side Panel
          if (_showSidePanel)
            Container(
              width: 300,
              color: const Color(0xFF1E293B),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Patient Longitudinal Summary', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                  const SizedBox(height: 12),
                  _buildSidePanelItem('Patient ID', widget.patientId),
                  _buildSidePanelItem('Age / Gender', '30 / Male'),
                  _buildSidePanelItem('Blood Group', 'O+ (Positive)'),
                  _buildSidePanelItem('Chronic Conditions', 'Hypertension'),
                  _buildSidePanelItem('Allergies', 'Penicillin'),
                  const Divider(color: Colors.white24, height: 24),
                  const Text('Waiting Room Queue (2)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                  const SizedBox(height: 8),
                  _buildQueueTile('Aarav Sharma', '10:45 AM'),
                  _buildQueueTile('Priya Patel', '11:00 AM'),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSidePanelItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.white54, fontSize: 10)),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildQueueTile(String name, String time) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(8)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name, style: const TextStyle(color: Colors.white, fontSize: 12)),
          Text(time, style: const TextStyle(color: Colors.white54, fontSize: 10)),
        ],
      ),
    );
  }
}
