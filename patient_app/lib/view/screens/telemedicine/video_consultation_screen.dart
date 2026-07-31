import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PatientVideoConsultationScreen extends StatefulWidget {
  final String meetingId;
  final String doctorName;

  const PatientVideoConsultationScreen({
    Key? key,
    this.meetingId = 'MTG-1001',
    this.doctorName = 'Dr. John Doe (Cardiology)',
  }) : super(key: key);

  @override
  State<PatientVideoConsultationScreen> createState() => _PatientVideoConsultationScreenState();
}

class _PatientVideoConsultationScreenState extends State<PatientVideoConsultationScreen> {
  bool _isMicMuted = false;
  bool _isCameraOff = false;
  bool _isSpeakerOn = true;
  bool _isInWaitingRoom = false;
  bool _isConnecting = false;

  void _toggleMic() => setState(() => _isMicMuted = !_isMicMuted);
  void _toggleCamera() => setState(() => _isCameraOff = !_isCameraOff);
  void _toggleSpeaker() => setState(() => _isSpeakerOn = !_isSpeakerOn);

  void _joinConsultation() {
    setState(() => _isConnecting = true);
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          _isConnecting = false;
          _isInWaitingRoom = true;
        });
      }
    });
  }

  void _leaveConsultation() {
    Get.back();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111827),
      appBar: AppBar(
        title: Text(widget.doctorName, style: const TextStyle(fontSize: 16)),
        backgroundColor: const Color(0xFF16833D),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                Icon(Icons.wifi, color: Colors.greenAccent, size: 14),
                SizedBox(width: 6),
                Text('HD Excellent', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          // Main Video View / Camera Preview / Waiting Room View
          Positioned.fill(
            child: _isCameraOff
                ? Container(
                    color: Colors.black87,
                    child: const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 48,
                            backgroundColor: Color(0xFF16833D),
                            child: Icon(Icons.person, size: 48, color: Colors.white),
                          ),
                          SizedBox(height: 12),
                          Text('Camera Off', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  )
                : Container(
                    color: Colors.blueGrey.shade900,
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.videocam, size: 64, color: Colors.white.withOpacity(0.3)),
                          const SizedBox(height: 12),
                          const Text('Live WebRTC Camera Stream', style: TextStyle(color: Colors.white54)),
                        ],
                      ),
                    ),
                  ),
          ),

          // Waiting Room Overlay
          if (_isInWaitingRoom)
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.85),
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(color: Color(0xFF16833D)),
                    const SizedBox(height: 20),
                    const Text('Doctor Waiting Room', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                    const SizedBox(height: 8),
                    Text('Waiting for ${widget.doctorName} to admit you to the consultation...', style: const TextStyle(color: Colors.white70, fontSize: 13), textAlign: TextAlign.center),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(color: const Color(0xFF16833D).withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.timer, color: Color(0xFF16833D), size: 16),
                          SizedBox(width: 8),
                          Text('Scheduled: 10:30 AM (In 2 mins)', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // Animated Connecting Overlay
          if (_isConnecting)
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.9),
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(color: Color(0xFF16833D)),
                      SizedBox(height: 16),
                      Text('Connecting to Encrypted Telemedicine Room...', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ),

          // Pre-call Join Meeting Card
          if (!_isInWaitingRoom && !_isConnecting)
            Positioned(
              top: 20,
              left: 20,
              right: 20,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.75),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFF16833D).withOpacity(0.5)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.video_call, color: Color(0xFF16833D), size: 32),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Ready to Consult?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                          Text('Check your mic and camera before joining', style: TextStyle(color: Colors.white70, fontSize: 11)),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF16833D),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: _joinConsultation,
                      child: const Text('Join Room'),
                    ),
                  ],
                ),
              ),
            ),

          // Bottom Control Toolbar
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.8),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.white12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    icon: Icon(_isMicMuted ? Icons.mic_off : Icons.mic, color: _isMicMuted ? Colors.red : Colors.white),
                    onPressed: _toggleMic,
                  ),
                  IconButton(
                    icon: Icon(_isCameraOff ? Icons.videocam_off : Icons.videocam, color: _isCameraOff ? Colors.red : Colors.white),
                    onPressed: _toggleCamera,
                  ),
                  IconButton(
                    icon: Icon(_isSpeakerOn ? Icons.volume_up : Icons.volume_off, color: Colors.white),
                    onPressed: _toggleSpeaker,
                  ),
                  IconButton(
                    icon: const Icon(Icons.call_end, color: Colors.white),
                    style: IconButton.styleFrom(backgroundColor: Colors.red, padding: const EdgeInsets.all(12)),
                    onPressed: _leaveConsultation,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
