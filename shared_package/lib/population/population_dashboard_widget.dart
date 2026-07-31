import 'package:flutter/material.dart';
import 'population_models.dart';
import 'population_health_service.dart';

/// Full Interactive Population Health Platform Dashboard Console for Admin Panel
class PopulationDashboardWidget extends StatefulWidget {
  const PopulationDashboardWidget({super.key});

  @override
  State<PopulationDashboardWidget> createState() => _PopulationDashboardWidgetState();
}

class _PopulationDashboardWidgetState extends State<PopulationDashboardWidget> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  PopulationDashboardSummary? _summary;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 7, vsync: this);
    _loadSummary();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadSummary() async {
    setState(() => _isLoading = true);
    final data = await PopulationHealthPlatformService.getDashboardSummary();
    if (mounted) {
      setState(() {
        _summary = data;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111827),
      appBar: AppBar(
        title: const Text('Population Health Intelligence Platform', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1F2937),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _loadSummary,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: Colors.blue,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white54,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          tabs: const [
            Tab(text: 'Overview'),
            Tab(text: 'Disease Heatmaps'),
            Tab(text: 'Risk Clusters'),
            Tab(text: 'Vaccination Stats'),
            Tab(text: 'Age & Gender'),
            Tab(text: 'Regional Reports'),
            Tab(text: 'Predictive Outbreaks'),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.blue))
          : _summary == null
              ? const Center(child: Text('Failed to load population data', style: TextStyle(color: Colors.white)))
              : TabBarView(
                  controller: _tabController,
                  children: [
                    _buildOverviewTab(),
                    _buildHeatmapsTab(),
                    _buildRiskClustersTab(),
                    _buildVaccinationTab(),
                    _buildDemographicsTab(),
                    _buildRegionalTab(),
                    _buildOutbreaksTab(),
                  ],
                ),
    );
  }

  Widget _buildOverviewTab() {
    final s = _summary!;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(child: _buildMetricCard('Monitored Patients', '${s.totalMonitoredPatients}', Icons.people, Colors.blue)),
            const SizedBox(width: 12),
            Expanded(child: _buildMetricCard('High-Risk Cohorts', '${s.highRiskCohortCount}', Icons.warning, Colors.redAccent)),
            const SizedBox(width: 12),
            Expanded(child: _buildMetricCard('Vaccination Rate', '${s.vaccinationStats.coveragePercentage}%', Icons.vaccines, Colors.green)),
            const SizedBox(width: 12),
            Expanded(child: _buildMetricCard('Outbreak Alerts', '${s.outbreakAlerts.length}', Icons.notifications_active, Colors.orange)),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: _buildDetailCard(
                'Readmission Rate Telemetry',
                '${(s.averageReadmissionRate * 100).toStringAsFixed(1)}%',
                'Average 30-day readmission rate across all hospital zones.',
                Colors.amber,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildDetailCard(
                'Preventive Care Compliance',
                '${(s.preventiveCareComplianceRate * 100).toStringAsFixed(1)}%',
                'National compliance score for preventive screenings.',
                Colors.teal,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHeatmapsTab() {
    final heatmaps = _summary!.diseaseHeatmaps;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('GIS Disease Density Heatmaps & Vector Hotspots', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 12),
        ...heatmaps.map((h) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF1F2937),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: _getRiskColor(h.riskLevel).withValues(alpha: 0.2),
                        child: Icon(Icons.location_on, color: _getRiskColor(h.riskLevel)),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(h.diseaseName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                          Text('${h.region} (${h.latitude.toStringAsFixed(2)}, ${h.longitude.toStringAsFixed(2)})', style: const TextStyle(color: Colors.white54, fontSize: 11)),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('${h.casesCount} Cases', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(color: _getRiskColor(h.riskLevel).withValues(alpha: 0.2), borderRadius: BorderRadius.circular(4)),
                        child: Text(h.riskLevel, style: TextStyle(color: _getRiskColor(h.riskLevel), fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ],
              ),
            )),
      ],
    );
  }

  Widget _buildRiskClustersTab() {
    final clusters = _summary!.riskClusters;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Stratified Patient Risk Clusters', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 12),
        ...clusters.map((c) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1F2937),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(c.clusterName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: Colors.red.shade900.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(6)),
                        child: Text('Avg Risk Score: ${c.avgRiskScore}', style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 11)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text('Primary Condition: ${c.primaryCondition}', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                  const SizedBox(height: 4),
                  Text('Region: ${c.region} • ${c.patientCount} Patients Cohort', style: const TextStyle(color: Colors.white54, fontSize: 11)),
                ],
              ),
            )),
      ],
    );
  }

  Widget _buildVaccinationTab() {
    final vax = _summary!.vaccinationStats;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFF1F2937),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.green.withValues(alpha: 0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.vaccines, color: Colors.green),
                  SizedBox(width: 8),
                  Text('IMMUNIZATION COVERAGE OVERVIEW', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 14)),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total Vaccinated: ${vax.totalVaccinated}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  Text('${vax.coveragePercentage}% Coverage', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 18)),
                ],
              ),
              const Divider(height: 20, color: Colors.white10),
              const Text('Vaccine Program Breakdown:', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold, fontSize: 12)),
              const SizedBox(height: 10),
              ...vax.vaccineBreakdown.entries.map((e) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(e.key, style: const TextStyle(color: Colors.white54, fontSize: 12)),
                        Text('${e.value} Doses', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                      ],
                    ),
                  )),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDemographicsTab() {
    final demo = _summary!.demographics;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Age Bracket Analytics', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: const Color(0xFF1F2937), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white10)),
          child: Column(
            children: demo.ageBrackets.entries.map((e) {
              final pct = (e.value['percentage'] as num).toDouble();
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    SizedBox(width: 90, child: Text(e.key, style: const TextStyle(color: Colors.white70, fontSize: 12))),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: pct / 100,
                          backgroundColor: Colors.white12,
                          valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
                          minHeight: 8,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text('${e.value['count']} ($pct%)', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 20),
        const Text('Gender Breakdown', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: const Color(0xFF1F2937), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white10)),
          child: Column(
            children: demo.genderBreakdown.entries.map((e) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(e.key, style: const TextStyle(color: Colors.white70, fontSize: 13)),
                      Text('${e.value['count']} (${e.value['percentage']}%) • Avg Risk: ${e.value['avgRiskScore']}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                    ],
                  ),
                )).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildRegionalTab() {
    final reports = _summary!.regionalReports;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Regional Health & State Hospitalization Reports', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 12),
        ...reports.map((r) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: const Color(0xFF1F2937), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white10)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${r.regionName} (${r.stateCode})', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                      Text('Monitored Pop: ${r.monitoredPopulation} • Active Cases: ${r.activeCases}', style: const TextStyle(color: Colors.white54, fontSize: 11)),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('Hosp Rate: ${(r.hospitalizationRate * 100).toStringAsFixed(1)}%', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(color: _getRiskColor(r.riskLevel).withValues(alpha: 0.2), borderRadius: BorderRadius.circular(4)),
                        child: Text(r.riskLevel, style: TextStyle(color: _getRiskColor(r.riskLevel), fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ],
              ),
            )),
      ],
    );
  }

  Widget _buildOutbreaksTab() {
    final alerts = _summary!.outbreakAlerts;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('AI Predictive Outbreak Early Warning Alerts', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 12),
        ...alerts.map((o) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1F2937),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.orange.withValues(alpha: 0.4)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.warning, color: Colors.orange),
                          const SizedBox(width: 8),
                          Text(o.diseaseName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: Colors.orange.shade900.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(6)),
                        child: Text('${o.outbreakProbability}% Probability', style: const TextStyle(color: Colors.orangeAccent, fontWeight: FontWeight.bold, fontSize: 11)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('Predicted Region: ${o.predictedRegion} • Forecasted Peak: ${o.forecastedPeakDate}', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                  const Divider(height: 16, color: Colors.white10),
                  const Text('Recommended Action Protocol:', style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 11)),
                  const SizedBox(height: 4),
                  Text(o.recommendedAction, style: const TextStyle(color: Colors.white, fontSize: 12)),
                ],
              ),
            )),
      ],
    );
  }

  Widget _buildMetricCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: const Color(0xFF1F2937), borderRadius: BorderRadius.circular(14), border: Border.all(color: Colors.white10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
          Text(title, style: const TextStyle(color: Colors.white54, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildDetailCard(String title, String value, String desc, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFF1F2937), borderRadius: BorderRadius.circular(14), border: Border.all(color: color.withValues(alpha: 0.3))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 6),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 24)),
          const SizedBox(height: 4),
          Text(desc, style: const TextStyle(color: Colors.white54, fontSize: 11)),
        ],
      ),
    );
  }

  Color _getRiskColor(String level) {
    switch (level) {
      case 'CRITICAL':
        return Colors.red;
      case 'HIGH':
        return Colors.orange;
      case 'MODERATE':
        return Colors.amber;
      case 'LOW':
        return Colors.green;
      default:
        return Colors.blue;
    }
  }
}
