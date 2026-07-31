import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../viewmodels/data_controller.dart';
import '../../../utils/functions_uses.dart';

class SmartGreetingWidget extends StatelessWidget {
  const SmartGreetingWidget({Key? key}) : super(key: key);

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning ☀️';
    if (hour < 17) return 'Good Afternoon 🌤️';
    return 'Good Evening 🌙';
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
            Color(0xFFD7F3B8),
            Color(0xFFF7FFEE),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: const Color(0xFFC2E96A), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF16833D).withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _getGreeting(),
                    style: style_(
                      fontSize: width * 0.038,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF16833D),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Obx(
                    () => Text(
                      data.patient_name.value.isNotEmpty
                          ? data.patient_name.value
                          : 'Valued Patient',
                      style: style_(
                        fontSize: width * 0.055,
                        fontWeight: FontWeight.w900,
                        color: const Color(0xFF005014),
                      ),
                    ),
                  ),
                ],
              ),
              // Patient ID badge
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.03,
                  vertical: width * 0.015,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF005014),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF005014).withOpacity(0.2),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Obx(
                  () => Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.verified_user,
                          color: Color(0xFFC2E96A), size: 14),
                      const SizedBox(width: 4),
                      Text(
                        data.patient_ID.value.isNotEmpty
                            ? data.patient_ID.value
                            : 'PADHE35100',
                        style: style_(
                          fontSize: width * 0.032,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Health Score & Weather Row
          Row(
            children: [
              // Health Score Badge
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(width * 0.028),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: Colors.green.shade200),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: const Color(0xFF16833D).withOpacity(0.12),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.favorite,
                            color: Color(0xFF16833D), size: 20),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Health Score',
                            style: style_(
                              fontSize: width * 0.028,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey.shade700,
                            ),
                          ),
                          Obx(
                            () => Text(
                              '${data.healthScore.value}/100 Optimal',
                              style: style_(
                                fontSize: width * 0.034,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF005014),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              // Weather Badge
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.03,
                  vertical: width * 0.025,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.green.shade200),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.wb_sunny_rounded,
                        color: Colors.orangeAccent, size: 20),
                    const SizedBox(width: 6),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '26°C',
                          style: style_(
                            fontSize: width * 0.032,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF005014),
                          ),
                        ),
                        Text(
                          'Sunny',
                          style: style_(
                            fontSize: width * 0.026,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // AI Motivational Sentence
          Obx(
            () => Container(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.03,
                vertical: width * 0.02,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFF16833D).withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  const Icon(Icons.auto_awesome,
                      color: Color(0xFF16833D), size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      data.aiMotivationQuote.value,
                      style: style_(
                        fontSize: width * 0.031,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF005014),
                      ),
                    ),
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
