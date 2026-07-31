import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../viewmodels/data_controller.dart';
import '../../../utils/functions_uses.dart';
import '../../../services/ai_service.dart';

class HealthSummaryCard extends StatefulWidget {
  const HealthSummaryCard({Key? key}) : super(key: key);

  @override
  State<HealthSummaryCard> createState() => _HealthSummaryCardState();
}

class _HealthSummaryCardState extends State<HealthSummaryCard> {
  bool _isGenerating = false;

  Future<void> _refreshAiSummary() async {
    setState(() => _isGenerating = true);
    final data = Get.find<Datacontroller>();
    try {
      final summary = await AdihatAIService.generateResponse(
          "Give me a concise 2-sentence empathetic daily health summary and encouragement based on taking medicines on time, drinking 1.8L water, and sleeping 7.5 hours.");
      data.healthSummaryText.value = summary.trim();
    } catch (e) {
      data.healthSummaryText.value =
          "Your medicines are being taken regularly. Hydration is progressing well and blood pressure is stable! 💚";
    } finally {
      setState(() => _isGenerating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final Datacontroller data = Get.find<Datacontroller>();
    final double width = MediaQuery.of(context).size.width * 0.95;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(width * 0.045),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFE8FAE7),
            Color(0xFFD5FFA6),
            Color(0xFFF7FFEE),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: const Color(0xFFC2E96A), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF16833D).withOpacity(0.08),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.auto_awesome,
                      color: Color(0xFF16833D), size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'AI Health Summary',
                    style: style_(
                      fontSize: width * 0.038,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF005014),
                    ),
                  ),
                ],
              ),
              InkWell(
                onTap: _isGenerating ? null : _refreshAiSummary,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF16833D).withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      _isGenerating
                          ? const SizedBox(
                              width: 12,
                              height: 12,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                    Color(0xFF16833D)),
                              ),
                            )
                          : const Icon(Icons.refresh_rounded,
                              color: Color(0xFF16833D), size: 14),
                      const SizedBox(width: 4),
                      Text(
                        _isGenerating ? 'Generating...' : 'Refresh AI',
                        style: style_(
                          fontSize: width * 0.026,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF16833D),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Obx(
            () => Text(
              data.healthSummaryText.value,
              style: style_(
                fontSize: width * 0.033,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF005014),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
