import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../models/admin_models.dart';
import '../../../services/admin_governance_service.dart';
import '../../../services/audit_trail_service.dart';
import '../../widgets/ecosystem_stats_grid.dart';
import '../../widgets/enterprise_analytics_chart.dart';
import '../security/security_audit_screen.dart';
import '../executive/executive_command_center_screen.dart';

class SuperAdminDashboard extends StatefulWidget {
  const SuperAdminDashboard({super.key});

  @override
  State<SuperAdminDashboard> createState() => _SuperAdminDashboardState();
}

class _SuperAdminDashboardState extends State<SuperAdminDashboard> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),
      appBar: AppBar(
        backgroundColor: const Color(0xff111827),
        elevation: 0,
        title: Row(
          children: [
            const Icon(Icons.admin_panel_settings_rounded,
                color: Color(0xff2563EB), size: 26),
            const SizedBox(width: 8),
            Text(
              'ADIHAT SuperAdmin Platform',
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
            icon: const Icon(Icons.dashboard_customize_rounded, color: Colors.cyanAccent),
            tooltip: 'Executive Command Center',
            onPressed: () => Get.to(() => const ExecutiveCommandCenterScreen()),
          ),
          IconButton(
            icon: const Icon(Icons.security_rounded, color: Colors.white),
            tooltip: 'Security Audit',
            onPressed: () => Get.to(() => const SecurityAuditScreen()),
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
                border: Border.all(color: const Color(0xff2563EB)),
              ),
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  icon: Icon(Icons.search, color: Color(0xff111827)),
                  hintText: 'Global Search (Patient ID PADH..., Doctor, Hospital, Lab, SOS...)',
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Real-time Ecosystem Aggregated Metrics Grid
            StreamBuilder<EcosystemOverviewModel>(
              stream: AdminGovernanceService.streamEcosystemMetrics(),
              builder: (context, snapshot) {
                final metrics = snapshot.data ??
                    const EcosystemOverviewModel(
                      totalPatients: 14250,
                      totalDoctors: 348,
                      totalHospitals: 42,
                      totalLabs: 68,
                      totalPharmacies: 112,
                      activeAmbulances: 85,
                      totalAppointments: 1840,
                      totalEmergencies: 124,
                      totalRevenue: 1485000.0,
                      aiRequestsToday: 4210,
                    );
                return EcosystemStatsGrid(metrics: metrics);
              },
            ),
            const SizedBox(height: 14),

            // Enterprise Analytics Chart
            const EnterpriseAnalyticsChart(),
            const SizedBox(height: 14),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Enterprise Compliance & Security Audit Logs',
                  style: TextStyle(
                    fontSize: width * 0.04,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff111827),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Real-time Audit Logs Stream
            StreamBuilder<List<AuditLogModel>>(
              stream: AuditTrailService.streamAuditLogs(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: Color(0xff111827)),
                  );
                }

                final logs = snapshot.data ?? [];

                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: logs.length,
                  separatorBuilder: (ctx, i) => const SizedBox(height: 8),
                  itemBuilder: (ctx, i) {
                    final item = logs[i];
                    return Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xff2563EB).withValues(alpha: 0.3)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${item.role} (${item.userId})',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xff111827),
                                ),
                              ),
                              Text(
                                item.timestamp,
                                style: TextStyle(
                                    fontSize: 10, color: Colors.grey.shade600),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Action: ${item.action} • Module: ${item.module}',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Color(0xff2563EB),
                            ),
                          ),
                          Text(
                            item.details,
                            style: TextStyle(
                                fontSize: 11, color: Colors.grey.shade800),
                          ),
                        ],
                      ),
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
