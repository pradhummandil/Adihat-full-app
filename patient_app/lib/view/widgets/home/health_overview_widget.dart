import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../viewmodels/data_controller.dart';
import '../../../utils/functions_uses.dart';

class HealthOverviewWidget extends StatelessWidget {
  const HealthOverviewWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Datacontroller data = Get.find<Datacontroller>();
    final double width = MediaQuery.of(context).size.width * 0.95;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              decoration: const BoxDecoration(
                border: Border(
                  left: BorderSide(color: Color(0xFF16833D), width: 4),
                ),
              ),
              padding: const EdgeInsets.only(left: 8),
              child: Text(
                "Today's Health Overview",
                style: style_(
                  fontSize: width * 0.048,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF005014),
                ),
              ),
            ),
            Obx(
              () => Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFC2E96A).withOpacity(0.4),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${data.dailyGoalsCompleted.value}/${data.dailyGoalsTotal.value} Goals',
                  style: style_(
                    fontSize: width * 0.03,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF005014),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          childAspectRatio: 1.6,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [
            // Medicine Progress Card
            _buildGlassMetricCard(
              width: width,
              title: 'Medicine Progress',
              value: '3 / 4 Taken',
              subtitle: 'Next: 8:00 PM',
              icon: Icons.medication_rounded,
              color: const Color(0xFF16833D),
              bgGradient: const [Color(0xFFE8FAE7), Color(0xFFD5FFA6)],
            ),

            // Water Intake Card with +250ml action
            Obx(
              () => _buildWaterMetricCard(
                width: width,
                intake: data.waterIntakeLiters.value,
                target: data.waterTargetLiters.value,
                onAdd: () => data.addWaterIntake(0.25),
              ),
            ),

            // Sleep Duration Card
            Obx(
              () => _buildGlassMetricCard(
                width: width,
                title: 'Sleep Duration',
                value: '${data.sleepHours.value} Hours',
                subtitle: 'Deep Sleep 3.2h',
                icon: Icons.king_bed_rounded,
                color: const Color(0xFF005014),
                bgGradient: const [Color(0xFFF1FFDC), Color(0xFFE8FAE7)],
              ),
            ),

            // Mood & Heart Rate Card
            Obx(
              () => _buildGlassMetricCard(
                width: width,
                title: 'Mood & Pulse',
                value: data.moodState.value,
                subtitle: '❤️ ${data.heartRateBpm.value} BPM',
                icon: Icons.favorite_rounded,
                color: Colors.redAccent.shade700,
                bgGradient: const [Color(0xFFFFE6E6), Color(0xFFFFF0F0)],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGlassMetricCard({
    required double width,
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color color,
    required List<Color> bgGradient,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          colors: bgGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: Colors.white, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: style_(
                  fontSize: width * 0.03,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade800,
                ),
              ),
              Icon(icon, color: color, size: 20),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: style_(
                  fontSize: width * 0.038,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF005014),
                ),
              ),
              Text(
                subtitle,
                style: style_(
                  fontSize: width * 0.027,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWaterMetricCard({
    required double width,
    required double intake,
    required double target,
    required VoidCallback onAdd,
  }) {
    final progress = (intake / target).clamp(0.0, 1.0);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xFFE0F7FA), Color(0xFFB2EBF2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: Colors.white, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.teal.withOpacity(0.12),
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Water Intake',
                style: style_(
                  fontSize: width * 0.03,
                  fontWeight: FontWeight.w600,
                  color: Colors.teal.shade900,
                ),
              ),
              const Icon(Icons.water_drop_rounded,
                  color: Colors.teal, size: 20),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${intake.toStringAsFixed(1)} / ${target.toStringAsFixed(1)} L',
                    style: style_(
                      fontSize: width * 0.036,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal.shade900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: width * 0.22,
                    height: 6,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: progress,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.teal,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              InkWell(
                onTap: onAdd,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.teal,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.add, color: Colors.white, size: 14),
                      Text(
                        '250ml',
                        style: style_(
                          fontSize: width * 0.026,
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
        ],
      ),
    );
  }
}
