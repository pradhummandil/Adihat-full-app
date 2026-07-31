import 'package:flutter/material.dart';

class DoctorVaccinationWorkspaceScreen extends StatelessWidget {
  final String patientId;

  const DoctorVaccinationWorkspaceScreen({
    Key? key,
    this.patientId = 'PADHE35100',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Clinical Immunization Workspace ($patientId)'),
        backgroundColor: const Color(0xFF005AC4),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF005AC4).withOpacity(0.08),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFF005AC4).withOpacity(0.2)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Immunization Status: FULLY VACCINATED', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF005AC4))),
                SizedBox(height: 4),
                Text('All mandatory childhood and adult COVID booster series completed. Overdue for annual flu shot.', style: TextStyle(fontSize: 12, color: Colors.black87)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text('Administered Vaccines History', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF005AC4))),
          const SizedBox(height: 8),
          _buildDoctorVaccineTile('COVID-19 mRNA Booster', 'Oct 12, 2024 • Lot #99824', 'ADIHAT Central Hospital'),
          _buildDoctorVaccineTile('Hepatitis B 3-Dose Series', 'Jan 15, 2023 • Lot #44102', 'City Health Center'),
        ],
      ),
    );
  }

  Widget _buildDoctorVaccineTile(String title, String detail, String facility) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade300)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)), Text(detail, style: const TextStyle(color: Colors.black54, fontSize: 11)), Text(facility, style: const TextStyle(color: Colors.grey, fontSize: 10))]),
          const Icon(Icons.check_circle, color: Colors.green, size: 20),
        ],
      ),
    );
  }
}
