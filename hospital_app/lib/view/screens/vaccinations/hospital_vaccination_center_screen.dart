import 'package:flutter/material.dart';

class HospitalVaccinationCenterScreen extends StatelessWidget {
  const HospitalVaccinationCenterScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hospital Vaccine Administration Center'),
        backgroundColor: const Color(0xFF0A2540),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF0A2540).withOpacity(0.08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF0A2540).withOpacity(0.2)),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(children: [Text('340', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF0A2540))), Text('Doses Today', style: TextStyle(color: Colors.grey, fontSize: 11))]),
                Column(children: [Text('1,420', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.blue)), Text('Vaccine Stock', style: TextStyle(color: Colors.grey, fontSize: 11))]),
                Column(children: [Text('12', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.orange)), Text('Travel Clinic', style: TextStyle(color: Colors.grey, fontSize: 11))]),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text('Today\'s Vaccination Appointments Queue', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),
          _buildHospitalVaccineQueue('Prashant Pradhan (PADHE35100)', 'Yellow Fever Travel Vaccine', '11:30 AM • Booth 2', 'SCHEDULED', Colors.blue),
          _buildHospitalVaccineQueue('Aarav Sharma (PADH78102)', 'COVID-19 mRNA Booster', '11:45 AM • Booth 1', 'COMPLETED', Colors.green),
        ],
      ),
    );
  }

  Widget _buildHospitalVaccineQueue(String name, String vaccine, String time, String status, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade300)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)), Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(6)), child: Text(status, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 10)))]),
          const SizedBox(height: 4),
          Text(vaccine, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF0A2540))),
          Text(time, style: const TextStyle(color: Colors.grey, fontSize: 11)),
        ],
      ),
    );
  }
}
