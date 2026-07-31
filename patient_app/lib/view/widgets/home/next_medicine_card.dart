import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/functions_uses.dart';
import '../../screens/medicine/my_medicine.dart';

class NextMedicineCard extends StatelessWidget {
  final Map<String, dynamic>? nextMedicine;
  final VoidCallback? onTakeNow;

  const NextMedicineCard({
    Key? key,
    this.nextMedicine,
    this.onTakeNow,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.95;

    final medName = nextMedicine?['medicine'] ?? 'Metformin — 500mg';
    final timing = nextMedicine?['timing'] ?? 'After Meal';
    final timeStr = nextMedicine?['time'] ?? 'Evening (6:00 PM)';

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(width * 0.045),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFF1FFDC),
            Color(0xFFE8FAE7),
            Color(0xFFDEF1D8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: const Color(0xFFC2E96A), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF16833D).withOpacity(0.1),
            blurRadius: 16,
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
                  const Icon(Icons.alarm_rounded,
                      color: Color(0xFF16833D), size: 22),
                  const SizedBox(width: 8),
                  Text(
                    'Next Medicine Reminder',
                    style: style_(
                      fontSize: width * 0.038,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF005014),
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF16833D).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Due in 45 mins',
                  style: style_(
                    fontSize: width * 0.028,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF16833D),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF16833D).withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Image.asset(
                  'assets/images/greenpilllogo.png',
                  width: 32,
                  height: 32,
                  errorBuilder: (ctx, err, stack) => const Icon(
                    Icons.medication_liquid_rounded,
                    color: Color(0xFF005014),
                    size: 26,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      medName,
                      style: style_(
                        fontSize: width * 0.042,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF005014),
                      ),
                    ),
                    Text(
                      '$timing • $timeStr',
                      style: style_(
                        fontSize: width * 0.03,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF005014),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                  onPressed: onTakeNow ??
                      () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Medicine marked as Taken! 💊'),
                            backgroundColor: Color(0xFF16833D),
                          ),
                        );
                      },
                  icon: const Icon(Icons.check_circle_rounded, size: 18),
                  label: Text(
                    'Take Now',
                    style: style_(
                      fontSize: width * 0.032,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Dose skipped for today.'),
                      backgroundColor: Colors.orange,
                    ),
                  );
                },
                child: Text(
                  'Skip',
                  style: style_(
                    fontSize: width * 0.03,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade700,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  Get.to(() => const MyMedicinePage());
                },
                child: Text(
                  'Details',
                  style: style_(
                    fontSize: width * 0.03,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF16833D),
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
