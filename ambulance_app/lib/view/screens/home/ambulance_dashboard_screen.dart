import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../models/ambulance_models.dart';
import '../../../services/emergency_dispatch_service.dart';
import '../../widgets/emergency_queue_widget.dart';
import '../../widgets/ems_analytics_dashboard.dart';
import '../dispatch/incident_workspace_screen.dart';

class AmbulanceDashboardScreen extends StatefulWidget {
  const AmbulanceDashboardScreen({Key? key}) : super(key: key);

  @override
  State<AmbulanceDashboardScreen> createState() =>
      _AmbulanceDashboardScreenState();
}

class _AmbulanceDashboardScreenState extends State<AmbulanceDashboardScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffFEF2F2),
      appBar: AppBar(
        backgroundColor: const Color(0xffDC2626),
        elevation: 0,
        title: Row(
          children: [
            const Icon(Icons.warning_amber_rounded,
                color: Colors.white, size: 26),
            const SizedBox(width: 8),
            Text(
              'ADIHAT EMS Command',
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
                border: Border.all(color: const Color(0xffDC2626)),
              ),
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  icon: Icon(Icons.search, color: Color(0xffDC2626)),
                  hintText: 'Search Patient ID (PADH...), SOS Request ID...',
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Performance Analytics Chart
            const EmsAnalyticsDashboard(),
            const SizedBox(height: 14),

            Text(
              'Live SOS Emergency Requests Queue',
              style: TextStyle(
                fontSize: width * 0.04,
                fontWeight: FontWeight.bold,
                color: const Color(0xff991B1B),
              ),
            ),
            const SizedBox(height: 10),

            // Live SOS Requests Stream
            StreamBuilder<List<EmergencyRequestModel>>(
              stream: EmergencyDispatchService.streamEmergencyRequests(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: Color(0xffDC2626)),
                  );
                }

                final requests = snapshot.data ?? [];

                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: requests.length,
                  separatorBuilder: (ctx, i) => const SizedBox(height: 10),
                  itemBuilder: (ctx, i) {
                    final req = requests[i];
                    return EmergencyQueueWidget(
                      request: req,
                      onDispatchTap: () {
                        Get.to(() => IncidentWorkspaceScreen(request: req));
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
