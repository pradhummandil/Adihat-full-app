import 'package:flutter/material.dart';
import '../../../services/doctor_ai_service.dart';

class DoctorFloatingAssistant extends StatefulWidget {
  final Function(String action)? onActionSelect;

  const DoctorFloatingAssistant({Key? key, this.onActionSelect})
      : super(key: key);

  @override
  State<DoctorFloatingAssistant> createState() =>
      _DoctorFloatingAssistantState();
}

class _DoctorFloatingAssistantState extends State<DoctorFloatingAssistant>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _askDoctorAi(BuildContext context) async {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Row(
          children: [
            Icon(Icons.auto_awesome, color: Color(0xff005AC4)),
            SizedBox(width: 8),
            Text('Doctor AI Assistant', style: TextStyle(fontSize: 16)),
          ],
        ),
        content: FutureBuilder<String>(
          future: DoctorAiService.generateDoctorInsight(
              'Summarize patient Prashant Pradhan history & medication adherence.'),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(color: Color(0xff005AC4)),
                  SizedBox(height: 12),
                  Text('Analyzing patient records with Gemini AI...'),
                ],
              );
            }
            return Text(
              snapshot.data ?? 'No summary available.',
              style: const TextStyle(fontSize: 13, color: Color(0xff005AC4)),
            );
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (_isExpanded) ...[
          FloatingActionButton.extended(
            heroTag: 'doc_ai_btn',
            backgroundColor: const Color(0xff005AC4),
            onPressed: () {
              setState(() => _isExpanded = false);
              _askDoctorAi(context);
            },
            icon: const Icon(Icons.auto_awesome, color: Colors.white),
            label: const Text('AI Consult Summary',
                style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(height: 8),
          FloatingActionButton.extended(
            heroTag: 'doc_rx_btn',
            backgroundColor: const Color(0xff005AC4),
            onPressed: () {
              setState(() => _isExpanded = false);
              widget.onActionSelect?.call('prescription');
            },
            icon: const Icon(Icons.description, color: Colors.white),
            label: const Text('New Prescription',
                style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(height: 8),
        ],
        AnimatedBuilder(
          animation: _animController,
          builder: (context, child) {
            final scale = 1.0 + (_animController.value * 0.08);
            return Transform.scale(
              scale: scale,
              child: FloatingActionButton(
                heroTag: 'doc_main_orb',
                backgroundColor: const Color(0xff005AC4),
                shape: const CircleBorder(),
                onPressed: () => setState(() => _isExpanded = !_isExpanded),
                child: Icon(
                  _isExpanded ? Icons.close : Icons.medical_services_rounded,
                  color: Colors.white,
                  size: 26,
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
