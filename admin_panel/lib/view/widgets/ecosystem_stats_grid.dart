import 'package:flutter/material.dart';
import '../../models/admin_models.dart';

class EcosystemStatsGrid extends StatelessWidget {
  final EcosystemOverviewModel metrics;

  const EcosystemStatsGrid({Key? key, required this.metrics}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 1.6,
      children: [
        _buildMetricCard('Patients', '${metrics.totalPatients}', Icons.people_alt_rounded, const Color(0xff16A34A)),
        _buildMetricCard('Doctors', '${metrics.totalDoctors}', Icons.medical_services_rounded, const Color(0xff2563EB)),
        _buildMetricCard('Hospitals', '${metrics.totalHospitals}', Icons.local_hospital_rounded, const Color(0xff111827)),
        _buildMetricCard('Laboratories', '${metrics.totalLabs}', Icons.science_rounded, const Color(0xff7C3AED)),
        _buildMetricCard('Pharmacies', '${metrics.totalPharmacies}', Icons.local_pharmacy_rounded, const Color(0xff059669)),
        _buildMetricCard('Ambulances', '${metrics.activeAmbulances}', Icons.warning_amber_rounded, const Color(0xffDC2626)),
      ],
    );
  }

  Widget _buildMetricCard(String label, String val, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 18),
              const SizedBox(width: 6),
              Text(
                val,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }
}
