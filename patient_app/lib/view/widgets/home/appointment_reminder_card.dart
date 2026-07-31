import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/functions_uses.dart';
import '../../screens/appointments/appointment_page.dart';

class AppointmentReminderCard extends StatelessWidget {
  const AppointmentReminderCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.95;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(width * 0.045),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFE8FAE7),
            Color(0xFFDEF1D8),
            Color(0xFFF7FFEE),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: const Color(0xFF16833D), width: 1.2),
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
                  const Icon(Icons.event_available_rounded,
                      color: Color(0xFF16833D), size: 22),
                  const SizedBox(width: 8),
                  Text(
                    'Upcoming Appointment',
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
                  color: const Color(0xFF005014),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Today 02:30 PM',
                  style: style_(
                    fontSize: width * 0.028,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: const Color(0xFF16833D).withOpacity(0.2),
                backgroundImage: const AssetImage('assets/images/doctor_image.jpeg'),
                child: null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dr. Anshika Gupta',
                      style: style_(
                        fontSize: width * 0.042,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF005014),
                      ),
                    ),
                    Text(
                      'Cardiologist • City Care Hospital',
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
                    backgroundColor: const Color(0xFF16833D),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                  onPressed: () {
                    Get.to(() => const AppointmentPage());
                  },
                  icon: const Icon(Icons.video_call_rounded, size: 18),
                  label: Text(
                    'Join Consultation',
                    style: style_(
                      fontSize: width * 0.032,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF005014),
                  side: const BorderSide(color: Color(0xFF005014), width: 1.2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Appointment reminder notification set!'),
                      backgroundColor: Color(0xFF16833D),
                    ),
                  );
                },
                icon: const Icon(Icons.notifications_active_rounded, size: 16),
                label: Text(
                  'Reminder',
                  style: style_(
                    fontSize: width * 0.03,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF005014),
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
