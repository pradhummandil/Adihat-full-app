import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../viewmodels/data_controller.dart';
import '../../../utils/functions_uses.dart';
import '../../../services/insights_engine.dart';

class SmartInsightsCard extends StatelessWidget {
  const SmartInsightsCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Datacontroller data = Get.find<Datacontroller>();
    final double width = MediaQuery.of(context).size.width * 0.95;

    return Obx(() {
      final dynamicInsights = InsightsEngine.generateInsights(
        takenMedicines: 3,
        totalMedicines: 4,
        missedCount: 1,
        waterIntakeLiters: data.waterIntakeLiters.value,
        waterTargetLiters: data.waterTargetLiters.value,
        sleepHours: data.sleepHours.value,
        moodState: data.moodState.value,
      );

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: const BoxDecoration(
              border: Border(
                left: BorderSide(color: Color(0xFF16833D), width: 4),
              ),
            ),
            padding: const EdgeInsets.only(left: 8),
            child: Text(
              "Smart Patient Insights Engine",
              style: style_(
                fontSize: width * 0.048,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF005014),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 135,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: dynamicInsights.length,
              itemBuilder: (ctx, i) {
                final item = dynamicInsights[i];
                IconData icon = Icons.insights_rounded;
                Color color = const Color(0xFF16833D);

                if (item.iconType == 'water') {
                  icon = Icons.water_drop_rounded;
                  color = Colors.teal;
                } else if (item.iconType == 'sleep') {
                  icon = Icons.king_bed_rounded;
                  color = const Color(0xFF005014);
                } else if (item.iconType == 'medicine') {
                  icon = Icons.medication_rounded;
                  color = item.isPositive ? const Color(0xFF16833D) : Colors.orange.shade800;
                }

                return Container(
                  width: width * 0.74,
                  margin: const EdgeInsets.only(right: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: item.isPositive
                        ? Colors.white.withOpacity(0.9)
                        : const Color(0xFFFFF8F0),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: color.withOpacity(0.35),
                      width: 1.2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: color.withOpacity(0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(icon, color: color, size: 22),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              item.title,
                              style: style_(
                                fontSize: width * 0.036,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF005014),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        item.description,
                        style: style_(
                          fontSize: width * 0.03,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey.shade800,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      );
    });
  }
}
