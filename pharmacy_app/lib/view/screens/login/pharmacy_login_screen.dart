import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../home/pharmacy_dashboard_screen.dart';

class PharmacyLoginScreen extends StatefulWidget {
  const PharmacyLoginScreen({Key? key}) : super(key: key);

  @override
  State<PharmacyLoginScreen> createState() => _PharmacyLoginScreenState();
}

class _PharmacyLoginScreenState extends State<PharmacyLoginScreen> {
  final TextEditingController _staffIdController =
      TextEditingController(text: 'PHARM-01');
  String _selectedRole = 'Chief Pharmacist';

  final List<String> _roles = [
    'Pharmacy Administrator',
    'Chief Pharmacist',
    'Pharmacist',
    'Pharmacy Assistant',
    'Inventory Manager',
    'Delivery Coordinator',
    'Billing Staff',
  ];

  void _login() {
    Get.offAll(() => const PharmacyDashboardScreen());
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffF0FDF4),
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
                    color: Color(0xff0F766E),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.local_pharmacy_rounded,
                      color: Color(0xff06B6D4), size: 48),
                ),
                const SizedBox(height: 16),
                Text(
                  'ADIHAT PMS Platform',
                  style: TextStyle(
                    fontSize: width * 0.06,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff0F766E),
                  ),
                ),
                Text(
                  'Pharmacy Management System & Medication Fulfillment',
                  style: TextStyle(
                    fontSize: width * 0.03,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 28),
                DropdownButtonFormField<String>(
                  value: _selectedRole,
                  decoration: InputDecoration(
                    labelText: 'Select Staff Role',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xff059669)),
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
                      borderSide: const BorderSide(color: Color(0xff059669)),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff0F766E),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: _login,
                    child: const Text(
                      'Access Pharmacy Portal',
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
