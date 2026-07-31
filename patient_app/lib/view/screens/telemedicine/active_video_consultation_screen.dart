import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ActiveVideoConsultationScreen extends StatefulWidget {
  final String doctorName;
  final String callId;

  const ActiveVideoConsultationScreen({
    Key? key,
    required this.doctorName,
    required this.callId,
  }) : super(key: key);

  @override
  State<ActiveVideoConsultationScreen> createState() => _ActiveVideoConsultationScreenState();
}

class _ActiveVideoConsultationScreenState extends State<ActiveVideoConsultationScreen> {
  bool _isMuted = false;
  bool _isVideoOff = false;
  bool _isSpeakerOn = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            // Main Remote Video Stream Placeholder
            Center(
              child: _isVideoOff
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircleAvatar(
                          radius: 50,
                          backgroundColor: Color(0xFF16833D),
                          child: Icon(Icons.person, size: 60, color: Colors.white),
                        ),
                        const SizedBox(height: 12),
                        Text(widget.doctorName, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                        const Text('Camera Turned Off', style: TextStyle(color: Colors.white70, fontSize: 13)),
                      ],
                    )
                  : Container(
                      color: Colors.grey.shade900,
                      child: Center(
                        child: Text(
                          'WebRTC Video Feed (${widget.doctorName})',
                          style: const TextStyle(color: Colors.white54, fontSize: 16),
                        ),
                      ),
                    ),
            ),

            // Top Status Bar (Duration & Connection Quality)
            Positioned(
              top: 16,
              left: 16,
              right: 16,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(20)),
                    child: const Row(
                      children: [
                        Icon(Icons.circle, color: Colors.green, size: 10),
                        SizedBox(width: 6),
                        Text('HD • 04:12', style: TextStyle(color: Colors.white, fontSize: 12)),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(16)),
                    child: const Text('Encrypted Session', style: TextStyle(color: Colors.white70, fontSize: 11)),
                  ),
                ],
              ),
            ),

            // Local Self Video Preview Overlay
            Positioned(
              right: 16,
              bottom: 110,
              child: Container(
                width: 110,
                height: 160,
                decoration: BoxDecoration(
                  color: Colors.grey.shade800,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white30, width: 1.5),
                ),
                child: const Center(
                  child: Text('Self Preview', style: TextStyle(color: Colors.white54, fontSize: 11)),
                ),
              ),
            ),

            // Bottom In-Call Control Bar
            Positioned(
              bottom: 24,
              left: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      icon: Icon(_isMuted ? Icons.mic_off : Icons.mic, color: _isMuted ? Colors.red : Colors.white),
                      onPressed: () => setState(() => _isMuted = !_isMuted),
                    ),
                    IconButton(
                      icon: Icon(_isVideoOff ? Icons.videocam_off : Icons.videocam, color: _isVideoOff ? Colors.red : Colors.white),
                      onPressed: () => setState(() => _isVideoOff = !_isVideoOff),
                    ),
                    IconButton(
                      icon: Icon(_isSpeakerOn ? Icons.volume_up : Icons.volume_off, color: Colors.white),
                      onPressed: () => setState(() => _isSpeakerOn = !_isSpeakerOn),
                    ),
                    FloatingActionButton(
                      backgroundColor: Colors.red,
                      mini: true,
                      onPressed: () => Get.back(),
                      child: const Icon(Icons.call_end, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
