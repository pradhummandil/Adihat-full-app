import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/functions_uses.dart';
import '../../screens/emergency/emergency.dart';

class EmergencyFabWidget extends StatelessWidget {
  const EmergencyFabWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      heroTag: 'emergency_sos_fab',
      onPressed: () {
        Get.to(() => const EmergencyPage());
      },
      backgroundColor: Colors.red.shade700,
      elevation: 8,
      icon: const Icon(Icons.warning_amber_rounded, color: Colors.white),
      label: Text(
        'SOS Emergency',
        style: style_(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}
