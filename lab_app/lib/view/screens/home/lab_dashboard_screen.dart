import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../models/lab_models.dart';
import '../../../services/laboratory_service.dart';
import '../../widgets/test_order_card.dart';
import '../../widgets/lab_dashboard_analytics.dart';
import '../reports/report_generation_screen.dart';

class LabDashboardScreen extends StatefulWidget {
  const LabDashboardScreen({Key? key}) : super(key: key);

  @override
  State<LabDashboardScreen> createState() => _LabDashboardScreenState();
}

class _LabDashboardScreenState extends State<LabDashboardScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffF5F3FF),
      appBar: AppBar(
        backgroundColor: const Color(0xff5B21B6),
        elevation: 0,
        title: Row(
          children: [
            const Icon(Icons.science_rounded,
                color: Color(0xffF59E0B), size: 26),
            const SizedBox(width: 8),
            Text(
              'ADIHAT LIS Workspace',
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
                border: Border.all(color: const Color(0xff7C3AED)),
              ),
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  icon: Icon(Icons.search, color: Color(0xff5B21B6)),
                  hintText: 'Search Patient ID (PADH...), Sample ID, Test...',
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Diagnostic Performance Analytics Chart
            const LabDashboardAnalytics(),
            const SizedBox(height: 14),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Incoming Diagnostic Orders Queue',
                  style: TextStyle(
                    fontSize: width * 0.04,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff5B21B6),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Live Test Orders Stream
            StreamBuilder<List<LabOrderModel>>(
              stream: LaboratoryService.streamLabOrders(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: Color(0xff5B21B6)),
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
                    return TestOrderCard(
                      order: order,
                      onProcessTap: () {
                        Get.to(() => ReportGenerationScreen(order: order));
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
