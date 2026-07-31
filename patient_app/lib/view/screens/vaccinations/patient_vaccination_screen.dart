import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PatientVaccinationScreen extends StatefulWidget {
  const PatientVaccinationScreen({Key? key}) : super(key: key);

  @override
  State<PatientVaccinationScreen> createState() => _PatientVaccinationScreenState();
}

class _PatientVaccinationScreenState extends State<PatientVaccinationScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _downloadCertificate(String vaccineName) {
    Get.snackbar(
      'Certificate Downloaded',
      'Official Immunization Certificate for $vaccineName saved.',
      backgroundColor: const Color(0xFF16833D),
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Immunization & Vaccine Record'),
        backgroundColor: const Color(0xFF16833D),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'Completed Vaccines'),
            Tab(text: 'Upcoming Boosters'),
            Tab(text: 'Child & Adult Schedule'),
            Tab(text: 'Travel Vaccines'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // 1. Completed Vaccines & Certificates
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildVaccineCard('COVID-19 mRNA Booster', 'Booster 1 • Oct 12, 2024', 'ADIHAT Central Hospital', 'LOT-99824', isCompleted: true),
              _buildVaccineCard('Hepatitis B 3-Dose Series', 'Dose 3 • Jan 15, 2023', 'City Health Center', 'LOT-44102', isCompleted: true),
            ],
          ),

          // 2. Upcoming Boosters & Reminders
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildBoosterAlert('Influenza Quadrivalent Annual', 'Overdue by 5 days', 'Recommended for winter flu prevention'),
              _buildBoosterAlert('Tetanus Toxoid (TT) Booster', 'Due in 45 days', '10-Year Periodic Adult Booster'),
            ],
          ),

          // 3. Child & Adult Schedule
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildScheduleTile('MMR (Measles, Mumps, Rubella)', 'Childhood Schedule • Age 15 Months', 'COMPLETED'),
              _buildScheduleTile('Polio (OPV / IPV)', 'Childhood Schedule • Birth to 5 Yrs', 'COMPLETED'),
              _buildScheduleTile('HPV 9-Valent Vaccine', 'Adult Schedule • 2-Dose Series', 'RECOMMENDED'),
            ],
          ),

          // 4. Travel Vaccines
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildVaccineCard('Yellow Fever International Vaccine', 'Single Dose • Scheduled Nov 10', 'ADIHAT Travel Clinic', 'LOT-PENDING', isCompleted: false),
              _buildVaccineCard('Typhoid Conjugate Vaccine', 'Travel Advisory • Scheduled Nov 12', 'ADIHAT Travel Clinic', 'LOT-PENDING', isCompleted: false),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildVaccineCard(String name, String dose, String facility, String lot, {required bool isCompleted}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF16833D).withOpacity(0.3)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6, offset: const Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              Icon(isCompleted ? Icons.verified : Icons.schedule, color: isCompleted ? const Color(0xFF16833D) : Colors.orange, size: 20),
            ],
          ),
          const SizedBox(height: 4),
          Text('$dose • Facility: $facility', style: const TextStyle(fontSize: 12, color: Colors.black87)),
          Text('Batch Lot Number: $lot', style: const TextStyle(fontSize: 11, color: Colors.grey)),
          if (isCompleted) ...[
            const SizedBox(height: 10),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(foregroundColor: const Color(0xFF16833D), side: const BorderSide(color: Color(0xFF16833D))),
              icon: const Icon(Icons.workspace_premium, size: 16),
              label: const Text('Download Official Immunization Certificate'),
              onPressed: () => _downloadCertificate(name),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBoosterAlert(String name, String dueText, String note) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.orange.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.orange)),
              Text(dueText, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.red)),
            ],
          ),
          const SizedBox(height: 4),
          Text(note, style: const TextStyle(fontSize: 12, color: Colors.black87)),
        ],
      ),
    );
  }

  Widget _buildScheduleTile(String name, String schedule, String status) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)), Text(schedule, style: const TextStyle(color: Colors.grey, fontSize: 11))]),
          Text(status, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: status == 'COMPLETED' ? const Color(0xFF16833D) : Colors.orange)),
        ],
      ),
    );
  }
}
