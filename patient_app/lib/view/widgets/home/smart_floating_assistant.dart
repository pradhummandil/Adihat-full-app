import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/functions_uses.dart';
import '../../screens/chat/ai_chat_screen.dart';
import '../../screens/appointments/appointment_page.dart';
import '../../screens/emergency/emergency.dart';
import '../../screens/medicine/my_medicine.dart';
import '../../screens/profile/pradhumnew_information_form.dart';

class SmartFloatingAssistant extends StatefulWidget {
  const SmartFloatingAssistant({Key? key}) : super(key: key);

  @override
  State<SmartFloatingAssistant> createState() => _SmartFloatingAssistantState();
}

class _SmartFloatingAssistantState extends State<SmartFloatingAssistant>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _scaleAnim = Tween<double>(begin: 0.94, end: 1.06).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _showQuickActionWheel(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.95;
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFFF7FFEE),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.all(width * 0.05),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(Icons.auto_awesome,
                    color: Color(0xFF16833D), size: 24),
                const SizedBox(width: 8),
                Text(
                  'Adihat AI Assistant Orb',
                  style: style_(
                    fontSize: width * 0.048,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF005014),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              childAspectRatio: 1.1,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: [
                _buildActionItem(context, 'Talk to AI', Icons.chat_rounded,
                    const Color(0xFF16833D), () {
                  Navigator.pop(ctx);
                  Get.to(() => const AiPage());
                }),
                _buildActionItem(context, 'Appointments', Icons.event_rounded,
                    const Color(0xFF005014), () {
                  Navigator.pop(ctx);
                  Get.to(() => const AppointmentPage());
                }),
                _buildActionItem(context, 'Emergency', Icons.warning_amber_rounded,
                    Colors.red.shade700, () {
                  Navigator.pop(ctx);
                  Get.to(() => const EmergencyPage());
                }),
                _buildActionItem(context, 'Medicines', Icons.medication_rounded,
                    Colors.teal, () {
                  Navigator.pop(ctx);
                  Get.to(() => const MyMedicinePage());
                }),
                _buildActionItem(context, 'Scan Report', Icons.camera_alt_rounded,
                    Colors.purple, () {
                  Navigator.pop(ctx);
                  Get.to(() => InformationForm());
                }),
              ],
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildActionItem(BuildContext context, String title, IconData icon,
      Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFC2E96A), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 6),
            Text(
              title,
              style: style_(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF005014),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleAnim,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnim.value,
          child: InkWell(
            onTap: () => _showQuickActionWheel(context),
            borderRadius: BorderRadius.circular(30),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF005014),
                    Color(0xFF16833D),
                    Color(0xFFC2E96A),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF16833D).withOpacity(0.35),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.auto_awesome, color: Colors.white, size: 20),
                  const SizedBox(width: 6),
                  Text(
                    'AI Orb',
                    style: style_(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
