import 'package:flutter/material.dart';
import '../../../utils/functions_uses.dart';
import '../../../services/ai_service.dart';

class AiMedicineAssistantModal extends StatefulWidget {
  final String? initialMedicineName;

  const AiMedicineAssistantModal({Key? key, this.initialMedicineName})
      : super(key: key);

  static void show(BuildContext context, {String? medicineName}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFF7FFEE),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => AiMedicineAssistantModal(initialMedicineName: medicineName),
    );
  }

  @override
  State<AiMedicineAssistantModal> createState() =>
      _AiMedicineAssistantModalState();
}

class _AiMedicineAssistantModalState
    extends State<AiMedicineAssistantModal> {
  final TextEditingController _promptController = TextEditingController();
  String _aiAnswer = '';
  bool _isLoading = false;

  final List<String> _quickQuestions = [
    'Can I take this after food?',
    'What if I missed today\'s dose?',
    'How should I store this medicine?',
    'What are potential side effects?',
  ];

  Future<void> _askAi(String question) async {
    setState(() {
      _isLoading = true;
      _aiAnswer = '';
    });

    final fullPrompt = widget.initialMedicineName != null
        ? "Regarding medicine '${widget.initialMedicineName}': $question"
        : question;

    try {
      final answer = await AdihatAIService.generateResponse(fullPrompt);
      if (mounted) {
        setState(() {
          _aiAnswer = answer;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _aiAnswer =
              'Take medicine as prescribed. For missed doses, take as soon as remembered unless close to next scheduled dose.';
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.95;

    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      padding: EdgeInsets.all(width * 0.05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.auto_awesome,
                  color: Color(0xFF16833D), size: 24),
              const SizedBox(width: 8),
              Text(
                'AI Medicine Assistant',
                style: style_(
                  fontSize: width * 0.048,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF005014),
                ),
              ),
            ],
          ),
          if (widget.initialMedicineName != null) ...[
            const SizedBox(height: 4),
            Text(
              'Asking about: ${widget.initialMedicineName}',
              style: style_(
                fontSize: width * 0.03,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF16833D),
              ),
            ),
          ],
          const SizedBox(height: 12),
          // Quick Questions
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: _quickQuestions.map((q) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ActionChip(
                    backgroundColor: const Color(0xFFE8FAE7),
                    side: const BorderSide(color: Color(0xFFC2E96A)),
                    label: Text(
                      q,
                      style: style_(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF005014),
                      ),
                    ),
                    onPressed: () {
                      _promptController.text = q;
                      _askAi(q);
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 14),
          // Text Input
          TextField(
            controller: _promptController,
            style: style_(fontSize: 14, fontWeight: FontWeight.w600),
            decoration: InputDecoration(
              hintText: 'Ask anything about your medicines...',
              suffixIcon: IconButton(
                icon: const Icon(Icons.send_rounded, color: Color(0xFF16833D)),
                onPressed: () {
                  if (_promptController.text.trim().isNotEmpty) {
                    _askAi(_promptController.text.trim());
                  }
                },
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: const BorderSide(color: Color(0xFFC2E96A)),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // AI Answer View
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFFC2E96A), width: 1.2),
              ),
              child: _isLoading
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                                Color(0xFF16833D)),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Consulting Adihat AI...',
                            style: style_(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF005014),
                            ),
                          ),
                        ],
                      ),
                    )
                  : SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Text(
                        _aiAnswer.isNotEmpty
                            ? _aiAnswer
                            : 'Select a question above or type your query to receive guidance from Adihat Assistant.',
                        style: style_(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF005014),
                        ),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
