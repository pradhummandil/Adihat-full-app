import 'package:flutter/material.dart';

class PatientSummaryCard extends StatelessWidget {
  final Map<String, dynamic> patientData;
  final VoidCallback onOpenProfile;

  const PatientSummaryCard({
    Key? key,
    required this.patientData,
    required this.onOpenProfile,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final info = patientData['personalInfo'] ?? patientData;

    final name = info['name'] ?? 'Prashant Pradhan';
    final pid = info['patient_ID'] ?? info['patientId'] ?? 'PADHE35100';
    final age = info['age'] ?? '28';
    final bloodGroup = info['bloodGroup'] ?? 'O+';
    final gender = info['gender'] ?? 'Male';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xff005AC4), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff005AC4).withOpacity(0.08),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 28,
                backgroundColor: Color(0xffB2E4FF),
                backgroundImage: AssetImage('assets/images/doctor_image.jpeg'),
                child: null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: width * 0.045,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xff005AC4),
                      ),
                    ),
                    Text(
                      'Patient ID: $pid',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      '$age Yrs • $gender • Blood Group: $bloodGroup',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff005AC4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: onOpenProfile,
                child: const Text(
                  'Full Profile',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 8),
          // Health Score & Vitals Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildMetric('Health Score', '92/100', Colors.green.shade700),
              _buildMetric('BMI', '23.4 (Normal)', const Color(0xff005AC4)),
              _buildMetric('Allergies', 'Penicillin', Colors.red.shade700),
              _buildMetric('Emergency Contact', 'Father (+91 987...)', Colors.orange.shade800),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetric(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w500,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}
