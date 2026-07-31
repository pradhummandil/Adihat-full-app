import 'package:flutter/material.dart';
import '../../../utils/functions_uses.dart';

class HealthInsightsWidget extends StatelessWidget {
  const HealthInsightsWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.95;

    final List<Map<String, dynamic>> insights = [
      {
        'title': 'Consistent Pill Adherence',
        'desc':
            'You have achieved 92% medication adherence this week! Keep up the excellent routine.',
        'icon': Icons.insights_rounded,
        'color': const Color(0xFF16833D),
      },
      {
        'title': 'Hydration Target',
        'desc':
            'Reaching 2.5L daily supports optimal kidney health and blood pressure regulation.',
        'icon': Icons.water_drop_rounded,
        'color': Colors.teal,
      },
      {
        'title': 'Sleep & Mood Balance',
        'desc':
            'Your recorded 7.5 hours of sleep correlates positively with your calm mood logs.',
        'icon': Icons.psychology_rounded,
        'color': const Color(0xFF005014),
      },
    ];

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
            "Personalized Health Insights",
            style: style_(
              fontSize: width * 0.048,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF005014),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 130,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: insights.length,
            itemBuilder: (ctx, i) {
              final item = insights[i];
              return Container(
                width: width * 0.72,
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: (item['color'] as Color).withOpacity(0.3),
                    width: 1.2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: (item['color'] as Color).withOpacity(0.08),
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
                        Icon(item['icon'] as IconData,
                            color: item['color'] as Color, size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            item['title'],
                            style: style_(
                              fontSize: width * 0.035,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF005014),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      item['desc'],
                      style: style_(
                        fontSize: width * 0.029,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade700,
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
  }
}
