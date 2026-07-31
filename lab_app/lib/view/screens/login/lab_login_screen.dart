import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../home/lab_dashboard_screen.dart';

class LabLoginScreen extends StatefulWidget {
  const LabLoginScreen({Key? key}) : super(key: key);

  @override
  State<LabLoginScreen> createState() => _LabLoginScreenState();
}

class _LabLoginScreenState extends State<LabLoginScreen> {
  final TextEditingController _staffIdController =
      TextEditingController(text: 'LAB-TECH-01');
  String _selectedRole = 'Lab Technician';

  final List<String> _roles = [
    'Laboratory Administrator',
    'Pathologist',
    'Lab Technician',
    'Sample Collection Staff',
    'Reception',
  ];

  void _login() {
    Get.offAll(() => const LabDashboardScreen());
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffF5F3FF),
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
                    color: Color(0xff5B21B6),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.science_rounded,
                      color: Color(0xffF59E0B), size: 48),
                ),
                const SizedBox(height: 16),
                Text(
                  'ADIHAT LIS Platform',
                  style: TextStyle(
                    fontSize: width * 0.06,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff5B21B6),
                  ),
                ),
                Text(
                  'Laboratory Information System & Diagnostic Intelligence',
                  style: TextStyle(
                    fontSize: width * 0.03,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 28),
                // Role Dropdown
                DropdownButtonFormField<String>(
                  value: _selectedRole,
                  decoration: InputDecoration(
                    labelText: 'Select Staff Role',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xff7C3AED)),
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
                // Staff ID Field
                TextField(
                  controller: _staffIdController,
                  decoration: InputDecoration(
                    labelText: 'Staff Credentials ID',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xff7C3AED)),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff5B21B6),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: _login,
                    child: const Text(
                      'Access Laboratory Portal',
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
