import 'package:flutter/material.dart';

class TodayScheduleWidget extends StatefulWidget {
  const TodayScheduleWidget({Key? key}) : super(key: key);

  @override
  State<TodayScheduleWidget> createState() => _TodayScheduleWidgetState();
}

class _TodayScheduleWidgetState extends State<TodayScheduleWidget> {
  int _selectedShift = 0; // 0: Morning, 1: Afternoon, 2: Evening
  final List<String> _shifts = ['Morning (9-1)', 'Afternoon (2-5)', 'Evening (6-9)'];

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xffA1D8FF), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff005AC4).withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Today's Consultation Schedule",
                style: TextStyle(
                  fontSize: width * 0.042,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xff005AC4),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xffB2E4FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  '18 Slots Booked',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff005AC4),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Shift Selector Tabs
          Row(
            children: List.generate(_shifts.length, (index) {
              final isSel = _selectedShift == index;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _selectedShift = index),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: isSel
                          ? const Color(0xff005AC4)
                          : const Color(0xffF0F8FF),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(
                      child: Text(
                        _shifts[index],
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: isSel ? FontWeight.bold : FontWeight.w600,
                          color: isSel ? Colors.white : const Color(0xff005AC4),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 14),
          // Schedule Summary Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildScheduleStatus('12', 'Upcoming', Colors.blue.shade700),
              _buildScheduleStatus('5', 'Completed', Colors.green.shade700),
              _buildScheduleStatus('1', 'Cancelled', Colors.red.shade700),
              _buildScheduleStatus('0', 'Missed', Colors.orange.shade800),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleStatus(String count, String label, Color color) {
    return Column(
      children: [
        Text(
          count,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: Colors.grey.shade700,
          ),
        ),
      ],
    );
  }
}
