import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AudioConsultationScreen extends StatefulWidget {
  final String doctorName;
  final String callId;

  const AudioConsultationScreen({
    Key? key,
    required this.doctorName,
    required this.callId,
  }) : super(key: key);

  @override
  State<AudioConsultationScreen> createState() => _AudioConsultationScreenState();
}

class _AudioConsultationScreenState extends State<AudioConsultationScreen> {
  bool _isMuted = false;
  bool _isSpeakerOn = true;
  bool _isOnHold = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A2540),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 40),
            // Header Info
            Text(
              _isOnHold ? 'CALL ON HOLD' : 'AUDIO CONSULTATION IN PROGRESS',
              style: TextStyle(
                color: _isOnHold ? Colors.amber : Colors.greenAccent,
                fontSize: 12,
                letterSpacing: 1.2,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            CircleAvatar(
              radius: 65,
              backgroundColor: Colors.white.withOpacity(0.15),
              child: const Icon(Icons.person, size: 75, color: Colors.white),
            ),
            const SizedBox(height: 16),
            Text(
              widget.doctorName,
              style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              '02:45 • HD Voice Encrypted',
              style: TextStyle(color: Colors.white70, fontSize: 13),
            ),
            const Spacer(),

            // Audio Controls Grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: GridView.count(
                shrinkWrap: true,
                crossAxisCount: 3,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: [
                  _buildAudioButton(
                    icon: _isMuted ? Icons.mic_off : Icons.mic,
                    label: _isMuted ? 'Unmute' : 'Mute',
                    isActive: _isMuted,
                    onTap: () => setState(() => _isMuted = !_isMuted),
                  ),
                  _buildAudioButton(
                    icon: _isSpeakerOn ? Icons.volume_up : Icons.volume_off,
                    label: _isSpeakerOn ? 'Speaker' : 'Earpiece',
                    isActive: _isSpeakerOn,
                    onTap: () => setState(() => _isSpeakerOn = !_isSpeakerOn),
                  ),
                  _buildAudioButton(
                    icon: Icons.bluetooth_audio,
                    label: 'Bluetooth',
                    isActive: false,
                    onTap: () {},
                  ),
                  _buildAudioButton(
                    icon: _isOnHold ? Icons.play_arrow : Icons.pause,
                    label: _isOnHold ? 'Resume' : 'Hold',
                    isActive: _isOnHold,
                    onTap: () => setState(() => _isOnHold = !_isOnHold),
                  ),
                  _buildAudioButton(
                    icon: Icons.refresh,
                    label: 'Reconnect',
                    isActive: false,
                    onTap: () {},
                  ),
                  _buildAudioButton(
                    icon: Icons.history,
                    label: 'Logs',
                    isActive: false,
                    onTap: () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // End Call Button
            FloatingActionButton.large(
              backgroundColor: Colors.red,
              onPressed: () => Get.back(),
              child: const Icon(Icons.call_end, size: 36, color: Colors.white),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildAudioButton({
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: isActive ? Colors.white : Colors.white12,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: isActive ? const Color(0xFF0A2540) : Colors.white, size: 24),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
        ],
      ),
    );
  }
}
