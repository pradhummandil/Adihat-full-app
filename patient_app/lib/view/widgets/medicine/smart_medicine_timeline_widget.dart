import 'package:flutter/material.dart';
import '../../../utils/functions_uses.dart';

class SmartMedicineTimelineWidget extends StatefulWidget {
  final List<Map<String, dynamic>> medicines;
  final Function(Map<String, dynamic>)? onTakeMedicine;

  const SmartMedicineTimelineWidget({
    Key? key,
    required this.medicines,
    this.onTakeMedicine,
  }) : super(key: key);

  @override
  State<SmartMedicineTimelineWidget> createState() =>
      _SmartMedicineTimelineWidgetState();
}

class _SmartMedicineTimelineWidgetState
    extends State<SmartMedicineTimelineWidget> {
  int _selectedPeriod = 0; // 0: Morning, 1: Afternoon, 2: Evening, 3: Night
  final List<String> _periods = ['Morning', 'Afternoon', 'Evening', 'Night'];

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.95;
    final currentPeriodName = _periods[_selectedPeriod];

    // Filter medicines for current time-of-day
    final filtered = widget.medicines.where((m) {
      final timeStr = (m['time'] ?? '').toString().toLowerCase();
      return timeStr.contains(currentPeriodName.toLowerCase()) ||
          (currentPeriodName == 'Morning' && timeStr.isEmpty);
    }).toList();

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
            "Smart Medication Timeline",
            style: style_(
              fontSize: width * 0.048,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF005014),
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Period Tabs
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(_periods.length, (index) {
            final isSelected = _selectedPeriod == index;
            return GestureDetector(
              onTap: () => setState(() => _selectedPeriod = index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.038,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFF005014)
                      : Colors.white.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF005014)
                        : const Color(0xFFC2E96A),
                  ),
                ),
                child: Text(
                  _periods[index],
                  style: style_(
                    fontSize: width * 0.032,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                    color: isSelected ? Colors.white : const Color(0xFF005014),
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 14),
        // Timeline list
        if (filtered.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.85),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: const Color(0xFFC2E96A)),
            ),
            child: Center(
              child: Text(
                'No medicines scheduled for $currentPeriodName.',
                style: style_(
                  fontSize: width * 0.032,
                  color: Colors.grey.shade600,
                ),
              ),
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filtered.length,
            separatorBuilder: (ctx, i) => const SizedBox(height: 12),
            itemBuilder: (ctx, i) {
              final med = filtered[i];
              final isTaken = med['status'] == 'taken';
              final isMissed = med['status'] == 'missed';

              String pillAsset = 'assets/images/bluepilllogo.png';
              if (isTaken) pillAsset = 'assets/images/greenpilllogo.png';
              if (isMissed) pillAsset = 'assets/images/redpilllogo.png';

              return Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: isTaken
                      ? const Color(0xFFE8FAE7)
                      : isMissed
                          ? const Color(0xFFFFF0F0)
                          : Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isTaken
                        ? const Color(0xFF16833D)
                        : isMissed
                            ? Colors.red.shade400
                            : const Color(0xFFC2E96A),
                    width: 1.2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF16833D).withOpacity(0.06),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Image.asset(
                      pillAsset,
                      width: width * 0.1,
                      height: width * 0.1,
                      errorBuilder: (ctx, err, stack) => const Icon(
                        Icons.medication_rounded,
                        color: Color(0xFF16833D),
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                med['medicine'] ?? 'Medicine',
                                style: style_(
                                  fontSize: width * 0.038,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF005014),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: isTaken
                                      ? const Color(0xFF16833D).withOpacity(0.15)
                                      : isMissed
                                          ? Colors.red.withOpacity(0.15)
                                          : Colors.orange.withOpacity(0.15),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  isTaken
                                      ? 'Taken ✓'
                                      : isMissed
                                          ? 'Missed ✕'
                                          : 'Pending',
                                  style: style_(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: isTaken
                                        ? const Color(0xFF16833D)
                                        : isMissed
                                            ? Colors.red.shade800
                                            : Colors.orange.shade800,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${med['timing'] ?? 'After Meal'} • Condition: ${med['disease'] ?? 'General'}',
                            style: style_(
                              fontSize: width * 0.029,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey.shade700,
                            ),
                          ),
                          Text(
                            'Prescribed by Dr. Anshika Gupta • Stock: 15 Pills',
                            style: style_(
                              fontSize: width * 0.026,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
      ],
    );
  }
}
