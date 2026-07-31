import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../viewmodels/data_controller.dart';
import '../../../utils/functions_uses.dart';

class RecentActivityFeedWidget extends StatelessWidget {
  const RecentActivityFeedWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Datacontroller data = Get.find<Datacontroller>();
    final double width = MediaQuery.of(context).size.width * 0.95;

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
            "Recent Ecosystem Activity",
            style: style_(
              fontSize: width * 0.048,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF005014),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: const Color(0xFFC2E96A), width: 1.2),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF16833D).withOpacity(0.06),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Obx(
            () => ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: data.activityFeed.length,
              separatorBuilder: (ctx, i) => const Divider(height: 16),
              itemBuilder: (ctx, i) {
                final act = data.activityFeed[i];
                return Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: (act['color'] as Color).withOpacity(0.12),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(act['icon'] as IconData,
                          color: act['color'] as Color, size: 18),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            act['title'],
                            style: style_(
                              fontSize: width * 0.034,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF005014),
                            ),
                          ),
                          Text(
                            '${act['type']} • ${act['time']}',
                            style: style_(
                              fontSize: width * 0.027,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
