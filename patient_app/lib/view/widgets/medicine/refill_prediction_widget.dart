import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/functions_uses.dart';
import '../../../services/medicine_intelligence_service.dart';
import '../../screens/medicine/refill_page.dart';

class RefillPredictionWidget extends StatelessWidget {
  const RefillPredictionWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.95;
    final predictions = MedicineIntelligenceService.predictRefills([]);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(width * 0.045),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFE8FAE7),
            Color(0xFFDEF1D8),
            Color(0xFFF7FFEE),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: const Color(0xFFC2E96A), width: 1.2),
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
                  const Icon(Icons.local_pharmacy_rounded,
                      color: Color(0xFF16833D), size: 22),
                  const SizedBox(width: 8),
                  Text(
                    'Smart Refill Prediction Engine',
                    style: style_(
                      fontSize: width * 0.038,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF005014),
                    ),
                  ),
                ],
              ),
              InkWell(
                onTap: () => Get.to(() => const RefillPage()),
                child: Text(
                  'Order All',
                  style: style_(
                    fontSize: width * 0.03,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF16833D),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: predictions.length,
            separatorBuilder: (ctx, i) => const SizedBox(height: 10),
            itemBuilder: (ctx, i) {
              final item = predictions[i];
              final isUrgent = item.urgencyLevel == 'Urgent Refill';

              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isUrgent ? const Color(0xFFFFF0F0) : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isUrgent
                        ? Colors.red.shade300
                        : const Color(0xFFC2E96A),
                  ),
                ),
                child: Row(
                  children: [
                    Image.asset(
                      isUrgent
                          ? 'assets/images/redpilllogo.png'
                          : 'assets/images/greenpilllogo.png',
                      width: 28,
                      height: 28,
                      errorBuilder: (ctx, err, stack) => const Icon(
                        Icons.medication_rounded,
                        color: Color(0xFF16833D),
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.medicineName,
                            style: style_(
                              fontSize: width * 0.035,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF005014),
                            ),
                          ),
                          Text(
                            'Stock: ${item.remainingPills} pills left (${item.remainingDays} days remaining)',
                            style: style_(
                              fontSize: width * 0.028,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey.shade700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isUrgent
                            ? Colors.red.shade700
                            : const Color(0xFF16833D),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                      ),
                      onPressed: () {
                        Get.to(() => const RefillPage());
                      },
                      child: Text(
                        isUrgent ? 'Urgent Refill' : 'Refill',
                        style: style_(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
