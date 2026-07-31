import 'package:flutter/material.dart';
import '../../../models/pharmacy_models.dart';
import '../../../services/pharmacy_service.dart';
import '../../widgets/prescription_queue_widget.dart';
import '../../widgets/analytics_dashboard.dart';

class PharmacyDashboardScreen extends StatefulWidget {
  const PharmacyDashboardScreen({Key? key}) : super(key: key);

  @override
  State<PharmacyDashboardScreen> createState() =>
      _PharmacyDashboardScreenState();
}

class _PharmacyDashboardScreenState extends State<PharmacyDashboardScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffF0FDF4),
      appBar: AppBar(
        backgroundColor: const Color(0xff0F766E),
        elevation: 0,
        title: Row(
          children: [
            const Icon(Icons.local_pharmacy_rounded,
                color: Color(0xff06B6D4), size: 26),
            const SizedBox(width: 8),
            Text(
              'ADIHAT PMS Workspace',
              style: TextStyle(
                fontSize: width * 0.045,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xff059669)),
              ),
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  icon: Icon(Icons.search, color: Color(0xff0F766E)),
                  hintText: 'Search Patient ID (PADH...), Prescription ID...',
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Performance Analytics Chart
            const AnalyticsDashboard(),
            const SizedBox(height: 14),

            Text(
              'Digital Prescriptions Fulfillment Queue',
              style: TextStyle(
                fontSize: width * 0.04,
                fontWeight: FontWeight.bold,
                color: const Color(0xff0F766E),
              ),
            ),
            const SizedBox(height: 10),

            // Live Prescription Orders Stream
            StreamBuilder<List<PharmacyOrderModel>>(
              stream: PharmacyService.streamPharmacyOrders(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: Color(0xff0F766E)),
                  );
                }

                final orders = snapshot.data ?? [];

                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: orders.length,
                  separatorBuilder: (ctx, i) => const SizedBox(height: 10),
                  itemBuilder: (ctx, i) {
                    final order = orders[i];
                    return PrescriptionQueueWidget(
                      order: order,
                      onDispenseTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                'Prescription ${order.prescriptionId} verified & dispensed! 💊'),
                            backgroundColor: const Color(0xff0F766E),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
