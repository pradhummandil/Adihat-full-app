import 'package:flutter/material.dart';
import '../../../utils/functions_uses.dart';
import '../../widgets/medicine/ai_medicine_assistant_modal.dart';

class MedicineDetailsPage extends StatelessWidget {
  final Map<String, dynamic> medicineData;

  const MedicineDetailsPage({
    Key? key,
    required this.medicineData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final double width = SizeConfig.screenWidth;
    final double height = SizeConfig.screenHeight;

    final name = medicineData['medicine'] ?? medicineData['name'] ?? 'Amlodipine 5mg';
    final disease = medicineData['disease'] ?? 'Hypertension';
    final timing = medicineData['timing'] ?? 'Before Meal';
    final doctor = medicineData['doctor'] ?? 'Dr. Anshika Gupta';

    return Scaffold(
      backgroundColor: const Color(0xFFF7FFEE),
      appBar: AppBar(
        backgroundColor: const Color(0xFF16833D),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Medicine Details',
          style: style_(
            fontSize: width * 0.048,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.all(width * 0.045),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Pill Image & Name Header Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: const Color(0xFFC2E96A), width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF16833D).withOpacity(0.08),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Image.asset(
                    'assets/images/pill.png',
                    width: width * 0.16,
                    height: width * 0.16,
                    errorBuilder: (ctx, err, stack) => const Icon(
                      Icons.medication_rounded,
                      color: Color(0xFF16833D),
                      size: 48,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: style_(
                            fontSize: width * 0.048,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF005014),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Condition: $disease',
                          style: style_(
                            fontSize: width * 0.032,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF16833D),
                          ),
                        ),
                        Text(
                          'Timing: $timing',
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
              ),
            ),
            const SizedBox(height: 16),
            // AI Explanation Button
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF005014),
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, height * 0.06),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              onPressed: () {
                AiMedicineAssistantModal.show(context, medicineName: name);
              },
              icon: const Icon(Icons.auto_awesome, color: Color(0xFFC2E96A)),
              label: Text(
                'Ask AI Assistant About This Medicine',
                style: style_(
                  fontSize: width * 0.035,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Details Grid Section
            _buildDetailTile(
              'Prescribing Doctor',
              doctor,
              Icons.medical_services_rounded,
              width,
            ),
            _buildDetailTile(
              'Instructions & Dosage',
              'Take 1 pill daily after meal with water. Do not skip doses.',
              Icons.assignment_rounded,
              width,
            ),
            _buildDetailTile(
              'Meal Timing Relation',
              timing.toString(),
              Icons.restaurant_rounded,
              width,
            ),
            _buildDetailTile(
              'Potential Side Effects',
              'Mild dizziness, drowsiness. Consult doctor if severe.',
              Icons.warning_amber_rounded,
              width,
            ),
            _buildDetailTile(
              'Refill & Stock Status',
              '15 pills remaining (15 days supply). Stock level Good.',
              Icons.local_pharmacy_rounded,
              width,
            ),
            _buildDetailTile(
              'Adherence History',
              '94% adherence past 30 days • 14-day streak active.',
              Icons.insights_rounded,
              width,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailTile(
      String title, String detail, IconData icon, double width) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFC2E96A)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF16833D), size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: style_(
                    fontSize: width * 0.034,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF005014),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  detail,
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
    );
  }
}
