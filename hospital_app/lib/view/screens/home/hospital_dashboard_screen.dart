import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widgets/bed_status_grid.dart';
import '../../widgets/emergency_panel.dart';
import '../../widgets/occupancy_chart_widget.dart';
import '../admissions/admission_screen.dart';

class HospitalDashboardScreen extends StatefulWidget {
  const HospitalDashboardScreen({Key? key}) : super(key: key);

  @override
  State<HospitalDashboardScreen> createState() =>
      _HospitalDashboardScreenState();
}

class _HospitalDashboardScreenState extends State<HospitalDashboardScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffF0F9FF),
      appBar: AppBar(
        backgroundColor: const Color(0xff0A2540),
        elevation: 0,
        title: Row(
          children: [
            const Icon(Icons.local_hospital_rounded,
                color: Color(0xff0EA5E9), size: 26),
            const SizedBox(width: 8),
            Text(
              'ADIHAT HIS Workspace',
              style: TextStyle(
                fontSize: width * 0.045,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_add_alt_1_rounded, color: Colors.white),
            tooltip: 'Admit Patient',
            onPressed: () => Get.to(() => const AdmissionScreen()),
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Global Search Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xff0EA5E9)),
              ),
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  icon: Icon(Icons.search, color: Color(0xff0A2540)),
                  hintText: 'Search Patient ID (PADH...), Bed, Doctor, Ward...',
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Emergency Command Panel
            const EmergencyPanel(),
            const SizedBox(height: 14),

            // Bed Management Status Grid
            const BedStatusGrid(),
            const SizedBox(height: 14),

            // Quick Actions Row
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff0A2540),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () => Get.to(() => const AdmissionScreen()),
                    icon: const Icon(Icons.assignment_ind_rounded, size: 20),
                    label: const Text('Patient Admission',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // HIS Occupancy Chart
            const OccupancyChartWidget(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
