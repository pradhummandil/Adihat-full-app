import 'dart:async';
import 'package:flutter/material.dart';
import 'telemedicine_models.dart';
import 'telemedicine_service.dart';

/// Full Interactive Telemedicine Video & Audio Consultation Call Console Widget
class TelemedicineCallViewWidget extends StatefulWidget {
  final String meetingId;
  final String patientId;
  final String doctorId;
  final String doctorName;
  final ConsultationType consultationType;

  const TelemedicineCallViewWidget({
    super.key,
    this.meetingId = 'MTG-1001',
    this.patientId = 'PADHE35100',
    this.doctorId = 'DOC-101',
    this.doctorName = 'Dr. Sarah Jenkins, MD',
    this.consultationType = ConsultationType.video,
  });

  @override
  State<TelemedicineCallViewWidget> createState() => _TelemedicineCallViewWidgetState();
}

class _TelemedicineCallViewWidgetState extends State<TelemedicineCallViewWidget> {
  bool _isMicMuted = false;
  bool _isVideoMuted = false;
  bool _isScreenSharing = false;
  int _secondsElapsed = 865;
  late Timer _timer;
  final String _networkQuality = 'EXCELLENT 5G (98%)';

  List<InCallChatMessage> _chatMessages = [];
  final TextEditingController _chatController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _startTimer();
    _loadChat();
  }

  @override
  void dispose() {
    _timer.cancel();
    _chatController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() => _secondsElapsed++);
      }
    });
  }

  Future<void> _loadChat() async {
    final msgs = await TelemedicinePlatformService.getChatMessages(widget.meetingId);
    if (mounted) setState(() => _chatMessages = msgs);
  }

  String _formatTimer(int totalSecs) {
    final mins = (totalSecs ~/ 60).toString().padLeft(2, '0');
    final secs = (totalSecs % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  void _showLiveChatDrawer() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => StatefulBuilder(
        builder: (dialogCtx, setModalState) => Container(
          height: MediaQuery.of(context).size.height * 0.7,
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Live In-Call Chat & Images', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white54),
                    onPressed: () => Navigator.pop(dialogCtx),
                  ),
                ],
              ),
              const Divider(color: Colors.white10),
              Expanded(
                child: ListView.builder(
                  itemCount: _chatMessages.length,
                  itemBuilder: (context, idx) {
                    final msg = _chatMessages[idx];
                    final isMe = msg.senderId == widget.patientId;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isMe ? const Color(0xFF005AC4) : const Color(0xFF334155),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(msg.senderName, style: const TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 2),
                            if (msg.text.isNotEmpty) Text(msg.text, style: const TextStyle(color: Colors.white, fontSize: 13)),
                            if (msg.imageUrl != null) ...[
                              const SizedBox(height: 6),
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(8)),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.image, color: Colors.cyanAccent, size: 16),
                                    SizedBox(width: 6),
                                    Text('Shared Image Attachment', style: TextStyle(color: Colors.cyanAccent, fontSize: 11)),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.attach_file, color: Colors.cyanAccent),
                    onPressed: () async {
                      final newMsg = await TelemedicinePlatformService.sendInCallChatMessage(
                        meetingId: widget.meetingId,
                        senderId: widget.patientId,
                        senderName: 'Robert Chen',
                        text: 'Attached DICOM Radiology image scan.',
                        imageUrl: 'https://storage.adihat.health/samples/radiology_sample.png',
                      );
                      setModalState(() => _chatMessages.add(newMsg));
                      setState(() {});
                    },
                  ),
                  Expanded(
                    child: TextField(
                      controller: _chatController,
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                      decoration: const InputDecoration(
                        hintText: 'Type message...',
                        hintStyle: TextStyle(color: Colors.white38),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send, color: Colors.blue),
                    onPressed: () async {
                      if (_chatController.text.trim().isNotEmpty) {
                        final newMsg = await TelemedicinePlatformService.sendInCallChatMessage(
                          meetingId: widget.meetingId,
                          senderId: widget.patientId,
                          senderName: 'Robert Chen',
                          text: _chatController.text.trim(),
                        );
                        _chatController.clear();
                        setModalState(() => _chatMessages.add(newMsg));
                        setState(() {});
                      }
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showPrescriptionModal() {
    final medController = TextEditingController(text: 'Amlodipine 5mg OD');
    final instController = TextEditingController(text: 'Take 1 tablet daily after morning breakfast.');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.description, color: Colors.greenAccent),
            SizedBox(width: 8),
            Text('Issue In-Call Digital Prescription', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: medController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(labelText: 'Medication & Dosage', labelStyle: TextStyle(color: Colors.white70)),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: instController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(labelText: 'Instructions', labelStyle: TextStyle(color: Colors.white70)),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel', style: TextStyle(color: Colors.white54))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            onPressed: () async {
              final messenger = ScaffoldMessenger.of(context);
              final nav = Navigator.of(ctx);
              await TelemedicinePlatformService.createInCallPrescription(
                meetingId: widget.meetingId,
                patientId: widget.patientId,
                doctorId: widget.doctorId,
                medications: [
                  {'name': medController.text.trim(), 'dosage': '1 tablet daily', 'durationDays': '30'},
                ],
                instructions: instController.text.trim(),
              );
              nav.pop();
              messenger.showSnackBar(
                const SnackBar(content: Text('In-call digital prescription issued!')),
              );
            },
            child: const Text('Issue Prescription', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showNotesDrawer() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Clinical Call Notes', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            TextField(
              controller: _notesController,
              maxLines: 4,
              style: const TextStyle(color: Colors.white, fontSize: 13),
              decoration: const InputDecoration(
                hintText: 'Enter clinical observations during consultation...',
                hintStyle: TextStyle(color: Colors.white38),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF005AC4)),
              onPressed: () {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Consultation call notes saved!')),
                );
              },
              child: const Text('Save Notes', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: SafeArea(
        child: Stack(
          children: [
            // Remote Video Surface View
            Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black87,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 54,
                    backgroundColor: Colors.blue.shade900,
                    child: const Icon(Icons.person, size: 64, color: Colors.white),
                  ),
                  const SizedBox(height: 14),
                  Text(widget.doctorName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 4),
                  Text('Cardiology Tele-ICU Consultation (${widget.consultationType.name.toUpperCase()})', style: const TextStyle(color: Colors.white54, fontSize: 12)),
                ],
              ),
            ),

            // Top Status Bar Overlay (Timer & Network Indicator)
            Positioned(
              top: 16,
              left: 16,
              right: 16,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(12)),
                    child: Row(
                      children: [
                        const CircleAvatar(radius: 4, backgroundColor: Colors.red),
                        const SizedBox(width: 6),
                        Text(_formatTimer(_secondsElapsed), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(12)),
                    child: Row(
                      children: [
                        const Icon(Icons.wifi, color: Colors.greenAccent, size: 14),
                        const SizedBox(width: 4),
                        Text(_networkQuality, style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 10)),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Local PIP Picture-in-Picture View
            Positioned(
              top: 70,
              right: 16,
              child: Container(
                width: 100,
                height: 140,
                decoration: BoxDecoration(
                  color: Colors.grey.shade900,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white24, width: 2),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(_isVideoMuted ? Icons.videocam_off : Icons.face, color: Colors.white70, size: 32),
                    const SizedBox(height: 4),
                    const Text('You (PIP)', style: TextStyle(color: Colors.white54, fontSize: 9)),
                  ],
                ),
              ),
            ),

            // In-Call Action Control Bar
            Positioned(
              bottom: 24,
              left: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B).withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white10),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      icon: Icon(_isMicMuted ? Icons.mic_off : Icons.mic, color: _isMicMuted ? Colors.red : Colors.white),
                      onPressed: () => setState(() => _isMicMuted = !_isMicMuted),
                    ),
                    IconButton(
                      icon: Icon(_isVideoMuted ? Icons.videocam_off : Icons.videocam, color: _isVideoMuted ? Colors.red : Colors.white),
                      onPressed: () => setState(() => _isVideoMuted = !_isVideoMuted),
                    ),
                    IconButton(
                      icon: Icon(Icons.screen_share, color: _isScreenSharing ? Colors.green : Colors.white),
                      tooltip: 'Screen Sharing Hook',
                      onPressed: () {
                        setState(() => _isScreenSharing = !_isScreenSharing);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(_isScreenSharing ? 'Screen sharing active!' : 'Screen sharing stopped.')),
                        );
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.chat, color: Colors.cyanAccent),
                      tooltip: 'Live Chat',
                      onPressed: _showLiveChatDrawer,
                    ),
                    IconButton(
                      icon: const Icon(Icons.description, color: Colors.greenAccent),
                      tooltip: 'In-Call Prescription',
                      onPressed: _showPrescriptionModal,
                    ),
                    IconButton(
                      icon: const Icon(Icons.note_alt, color: Colors.amber),
                      tooltip: 'Call Notes',
                      onPressed: _showNotesDrawer,
                    ),
                    IconButton(
                      icon: const Icon(Icons.call_end, color: Colors.white),
                      style: IconButton.styleFrom(backgroundColor: Colors.red),
                      onPressed: () {
                        Navigator.pop(context);
                      },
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
