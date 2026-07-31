import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../home/ambulance_dashboard_screen.dart';

class AmbulanceLoginScreen extends StatefulWidget {
  const AmbulanceLoginScreen({Key? key}) : super(key: key);

  @override
  State<AmbulanceLoginScreen> createState() => _AmbulanceLoginScreenState();
}

class _AmbulanceLoginScreenState extends State<AmbulanceLoginScreen> {
  final TextEditingController _staffIdController =
      TextEditingController(text: 'EMS-DISPATCH-01');
  String _selectedRole = 'Dispatcher';

  final List<String> _roles = [
    'EMS Administrator',
    'Dispatcher',
    'Ambulance Driver',
    'Paramedic',
    'Fleet Manager',
    'Emergency Coordinator',
  ];

  void _login() {
    Get.offAll(() => const AmbulanceDashboardScreen());
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffFEF2F2),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Color(0xffDC2626),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.warning_amber_rounded,
                      color: Colors.white, size: 48),
                ),
                const SizedBox(height: 16),
                Text(
                  'ADIHAT EMS Platform',
                  style: TextStyle(
                    fontSize: width * 0.06,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff991B1B),
                  ),
                ),
                Text(
                  'Emergency Medical Services & Dispatch Command',
                  style: TextStyle(
                    fontSize: width * 0.03,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 28),
                DropdownButtonFormField<String>(
                  value: _selectedRole,
                  decoration: InputDecoration(
                    labelText: 'Select EMS Staff Role',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xffDC2626)),
                    ),
                  ),
                  items: _roles.map((role) {
                    return DropdownMenuItem(value: role, child: Text(role));
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _selectedRole = val);
                  },
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _staffIdController,
                  decoration: InputDecoration(
                    labelText: 'Staff Credentials ID',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xffDC2626)),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xffDC2626),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: _login,
                    child: const Text(
                      'Access Dispatch Command',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
