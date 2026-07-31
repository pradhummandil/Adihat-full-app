import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/functions_uses.dart';
import '../../screens/appointments/appointment_page.dart';
import '../../screens/medicine/refill_page.dart';
import '../../screens/chat/ai_chat_screen.dart';
import '../../screens/emergency/emergency.dart';
import '../../screens/profile/pradhumnew_information_form.dart';
import '../../screens/medicine/my_medicine.dart';

class QuickServicesWidget extends StatelessWidget {
  const QuickServicesWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.95;

    final List<Map<String, dynamic>> services = [
      {
        'title': 'Doctor',
        'subtitle': 'Consult',
        'icon': Icons.medical_services_rounded,
        'color': const Color(0xFF16833D),
        'onTap': () => Get.to(() => const AppointmentPage()),
      },
      {
        'title': 'Appointments',
        'subtitle': '4 Active',
        'icon': Icons.calendar_today_rounded,
        'color': const Color(0xFF005014),
        'onTap': () => Get.to(() => const AppointmentPage()),
      },
      {
        'title': 'Emergency',
        'subtitle': 'SOS Help',
        'icon': Icons.warning_amber_rounded,
        'color': Colors.red.shade700,
        'onTap': () => Get.to(() => const EmergencyPage()),
      },
      {
        'title': 'Pharmacy',
        'subtitle': 'Refills',
        'icon': Icons.medication_rounded,
        'color': Colors.teal,
        'onTap': () => Get.to(() => const RefillPage()),
      },
      {
        'title': 'AI Assist',
        'subtitle': 'Adihat Bot',
        'icon': Icons.chat_bubble_rounded,
        'color': Colors.purple.shade700,
        'onTap': () => Get.to(() => const AiPage()),
      },
      {
        'title': 'My Medicines',
        'subtitle': 'Active List',
        'icon': Icons.medication_rounded,
        'color': Colors.green.shade800,
        'onTap': () => Get.to(() => const MyMedicinePage()),
      },
      {
        'title': 'Lab Reports',
        'subtitle': 'Test History',
        'icon': Icons.science_rounded,
        'color': Colors.indigo,
        'onTap': () => Get.to(() => InformationForm()),
      },
      {
        'title': 'Nutrition',
        'subtitle': 'Diet Plan',
        'icon': Icons.eco_rounded,
        'color': Colors.orange.shade800,
        'onTap': () => Get.to(() => InformationForm()),
      },
      {
        'title': 'Health Form',
        'subtitle': 'Edit Profile',
        'icon': Icons.assignment_rounded,
        'color': const Color(0xFF16833D),
        'onTap': () => Get.to(() => InformationForm()),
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
            "Quick Healthcare Services",
            style: style_(
              fontSize: width * 0.048,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF005014),
            ),
          ),
        ),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: services.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 0.95,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (ctx, i) {
            final s = services[i];
            return InkWell(
              onTap: s['onTap'] as VoidCallback,
              borderRadius: BorderRadius.circular(22),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(22),
                  border:
                      Border.all(color: const Color(0xFFC2E96A), width: 1.2),
                  boxShadow: [
                    BoxShadow(
                      color: (s['color'] as Color).withOpacity(0.08),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: (s['color'] as Color).withOpacity(0.12),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        s['icon'] as IconData,
                        color: s['color'] as Color,
                        size: 22,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      s['title'],
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: style_(
                        fontSize: width * 0.031,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF005014),
                      ),
                    ),
                    Text(
                      s['subtitle'],
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: style_(
                        fontSize: width * 0.026,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
