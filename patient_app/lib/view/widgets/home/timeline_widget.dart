import 'package:flutter/material.dart';
import '../../../utils/functions_uses.dart';

class TimelineWidget extends StatefulWidget {
  const TimelineWidget({Key? key}) : super(key: key);

  @override
  State<TimelineWidget> createState() => _TimelineWidgetState();
}

class _TimelineWidgetState extends State<TimelineWidget> {
  int _selectedTab = 0; // 0: Morning, 1: Afternoon, 2: Evening, 3: Night

  final List<String> _tabs = ['Morning', 'Afternoon', 'Evening', 'Night'];

  final Map<int, List<Map<String, dynamic>>> _timelineData = {
    0: [
      {
        'time': '07:30 AM',
        'title': 'Amlodipine 5mg',
        'category': 'Medicine',
        'detail': 'Before Meal — 1 Pill',
        'icon': Icons.medication_rounded,
        'color': Color(0xFF16833D),
        'isDone': true,
      },
      {
        'time': '08:00 AM',
        'title': 'Low Salt Breakfast',
        'category': 'Meal',
        'detail': 'Oats & Fresh Fruit',
        'icon': Icons.restaurant_rounded,
        'color': Colors.orange,
        'isDone': true,
      },
      {
        'time': '09:00 AM',
        'title': '20 mins Morning Walk',
        'category': 'Workout',
        'detail': 'Gentle stroll in garden',
        'icon': Icons.directions_walk_rounded,
        'color': Colors.blue,
        'isDone': true,
      },
    ],
    1: [
      {
        'time': '01:00 PM',
        'title': 'Lunch & Hydration',
        'category': 'Meal',
        'detail': 'Salad & 500ml Water',
        'icon': Icons.local_dining_rounded,
        'color': Colors.orange,
        'isDone': true,
      },
      {
        'time': '02:30 PM',
        'title': 'Dr. Anshika Gupta',
        'category': 'Appointment',
        'detail': 'Cardiology Consultation',
        'icon': Icons.calendar_today_rounded,
        'color': Color(0xFF005014),
        'isDone': false,
      },
    ],
    2: [
      {
        'time': '06:00 PM',
        'title': 'Metformin 500mg',
        'category': 'Medicine',
        'detail': 'After Meal — 1 Pill',
        'icon': Icons.medication_rounded,
        'color': Color(0xFF16833D),
        'isDone': false,
      },
      {
        'time': '07:30 PM',
        'title': '10 min Breathing Exercise',
        'category': 'Meditation',
        'detail': 'Calm Mindfulness session',
        'icon': Icons.self_improvement_rounded,
        'color': Colors.purple,
        'isDone': false,
      },
    ],
    3: [
      {
        'time': '09:30 PM',
        'title': 'Voice Mood Check',
        'category': 'Mood Log',
        'detail': 'Record evening sentiment',
        'icon': Icons.mic_rounded,
        'color': Colors.pink,
        'isDone': false,
      },
      {
        'time': '10:00 PM',
        'title': 'Night Rest Preparation',
        'category': 'Sleep',
        'detail': 'Target 7.5 hours sleep',
        'icon': Icons.bedtime_rounded,
        'color': Colors.indigo,
        'isDone': false,
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.95;
    final activeList = _timelineData[_selectedTab] ?? [];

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
            "Today's Schedule & Timeline",
            style: style_(
              fontSize: width * 0.048,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF005014),
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Time Segmented Tabs
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: List.generate(_tabs.length, (index) {
              final isSelected = _selectedTab == index;
              return GestureDetector(
                onTap: () => setState(() => _selectedTab = index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.only(right: 8),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF005014)
                        : Colors.white.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF005014)
                          : const Color(0xFFC2E96A),
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: const Color(0xFF005014).withOpacity(0.2),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            )
                          ]
                        : [],
                  ),
                  child: Text(
                    _tabs[index],
                    style: style_(
                      fontSize: width * 0.034,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.w600,
                      color: isSelected ? Colors.white : const Color(0xFF005014),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
        const SizedBox(height: 14),
        // Vertical Timeline Items
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.85),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFFC2E96A), width: 1.2),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF16833D).withOpacity(0.06),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: activeList.length,
            separatorBuilder: (ctx, i) => const Divider(height: 20),
            itemBuilder: (ctx, i) {
              final item = activeList[i];
              return Row(
                children: [
                  // Time indicator
                  SizedBox(
                    width: width * 0.2,
                    child: Text(
                      item['time'],
                      style: style_(
                        fontSize: width * 0.031,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF16833D),
                      ),
                    ),
                  ),
                  // Vertical dot icon
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: (item['color'] as Color).withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      item['icon'] as IconData,
                      color: item['color'] as Color,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Content details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              item['title'],
                              style: style_(
                                fontSize: width * 0.036,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF005014),
                              ),
                            ),
                            const Spacer(),
                            if (item['isDone'] == true)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF16833D)
                                      .withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  'Done ✓',
                                  style: style_(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF16833D),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        Text(
                          '${item['category']} • ${item['detail']}',
                          style: style_(
                            fontSize: width * 0.028,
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
      ],
    );
  }
}
