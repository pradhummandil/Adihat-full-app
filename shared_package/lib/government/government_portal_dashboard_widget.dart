import 'package:flutter/material.dart';
import 'government_models.dart';
import 'government_integration_service.dart';

/// Full Interactive Government Healthcare Portal & ABDM Integration Console Widget
class GovernmentPortalDashboardWidget extends StatefulWidget {
  final String patientId;

  const GovernmentPortalDashboardWidget({
    super.key,
    this.patientId = 'PADHE35100',
  });

  @override
  State<GovernmentPortalDashboardWidget> createState() => _GovernmentPortalDashboardWidgetState();
}

class _GovernmentPortalDashboardWidgetState extends State<GovernmentPortalDashboardWidget> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  AbhaHealthProfile? _abhaProfile;
  List<VaccinationRecord> _vaccinations = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _loadGovernmentData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadGovernmentData() async {
    setState(() => _isLoading = true);
    final profile = await GovernmentIntegrationPlatformService.getAbhaProfile(widget.patientId);
    final vacs = await GovernmentIntegrationPlatformService.getPatientVaccinations(widget.patientId);

    if (mounted) {
      setState(() {
        _abhaProfile = profile;
        _vaccinations = vacs;
        _isLoading = false;
      });
    }
  }

  void _showReportDiseaseDialog() {
    final diseaseController = TextEditingController(text: 'Dengue Hemorrhagic Fever (ICD-10 A91)');
    final countController = TextEditingController(text: '1');
    final regionController = TextEditingController(text: 'REG-MH-MUMBAI-01');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.flag, color: Colors.amber),
            SizedBox(width: 8),
            Text('Public Health Disease Report', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: diseaseController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(labelText: 'Notifiable Disease Name & ICD-10', labelStyle: TextStyle(color: Colors.white70)),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: countController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(labelText: 'Confirmed Case Count', labelStyle: TextStyle(color: Colors.white70)),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: regionController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(labelText: 'Epidemic Region Code', labelStyle: TextStyle(color: Colors.white70)),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel', style: TextStyle(color: Colors.white54))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.amber.shade800),
            onPressed: () async {
              final count = int.tryParse(countController.text.trim()) ?? 1;
              final messenger = ScaffoldMessenger.of(context);
              final nav = Navigator.of(ctx);

              await GovernmentIntegrationPlatformService.submitPublicHealthReport(
                diseaseName: diseaseController.text.trim(),
                caseCount: count,
                regionCode: regionController.text.trim(),
              );

              nav.pop();
              messenger.showSnackBar(
                const SnackBar(content: Text('Notifiable disease report submitted to National Surveillance Portal!')),
              );
            },
            child: const Text('Submit Disease Report', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showFhirBundleModal() async {
    final bundle = await GovernmentIntegrationPlatformService.generateAbdmFhirBundle(widget.patientId);

    if (mounted) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: const Color(0xFF1E293B),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Row(
            children: [
              Icon(Icons.sync, color: Colors.cyanAccent),
              SizedBox(width: 8),
              Text('ABDM FHIR R4 Bundle Payload', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
          content: Container(
            width: double.maxFinite,
            constraints: const BoxConstraints(maxHeight: 320),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(10)),
            child: SingleChildScrollView(
              child: Text(bundle.jsonPayload, style: const TextStyle(color: Colors.greenAccent, fontFamily: 'monospace', fontSize: 11)),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close', style: TextStyle(color: Colors.white54))),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text('Government Healthcare & ABDM Portal', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _loadGovernmentData,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.cyanAccent,
          labelColor: Colors.cyanAccent,
          unselectedLabelColor: Colors.white54,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          tabs: const [
            Tab(text: 'ABHA & PM-JAY'),
            Tab(text: 'Vaccination'),
            Tab(text: 'Public Health'),
            Tab(text: 'ABDM FHIR'),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.cyanAccent))
          : TabBarView(
              controller: _tabController,
              children: [
                _buildAbhaTab(),
                _buildVaccinationTab(),
                _buildPublicHealthTab(),
                _buildFhirTab(),
              ],
            ),
    );
  }

  Widget _buildAbhaTab() {
    if (_abhaProfile == null) return const SizedBox();
    final p = _abhaProfile!;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Digital ABHA Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF005AC4), Color(0xFF0F172A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, 4)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Ayushman Bharat Digital Mission (ABDM)', style: TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold, fontSize: 13)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(color: Colors.green.shade900.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(8)),
                    child: const Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.greenAccent, size: 12),
                        SizedBox(width: 4),
                        Text('ABHA VERIFIED', style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 9)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(p.fullName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              Text('ABHA Address: ${p.abhaAddress}', style: const TextStyle(color: Colors.white70, fontSize: 12)),
              const SizedBox(height: 14),
              Text('ABHA Number: ${p.abhaNumber}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 1.2)),
              const SizedBox(height: 12),
              const Divider(color: Colors.white10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('PM-JAY Scheme: ${p.pmjayCardNumber}', style: const TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.bold, fontSize: 11)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(color: Colors.amber.shade900.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(6)),
                    child: const Text('PM-JAY CASHLESS COVER', style: TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.bold, fontSize: 9)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVaccinationTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Universal Immunization & Vaccine Registry', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 12),
        ..._vaccinations.map((v) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: const Color(0xFF1E293B), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white10)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(v.vaccineName, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: Colors.green.shade900.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(6)),
                        child: Text('Dose ${v.doseNumber}/${v.totalDoses}', style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 10)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text('Manufacturer: ${v.manufacturer} • Batch: ${v.batchNumber}', style: const TextStyle(color: Colors.white54, fontSize: 11)),
                  Text('Administered by ${v.administeredBy} at ${v.hospitalName}', style: const TextStyle(color: Colors.white70, fontSize: 11)),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF005AC4)),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Downloading QR Signed Vaccine Certificate: ${v.certificateQrUrl}')),
                          );
                        },
                        icon: const Icon(Icons.qr_code, size: 14, color: Colors.white),
                        label: const Text('Download QR Certificate', style: TextStyle(color: Colors.white, fontSize: 11)),
                      ),
                    ],
                  ),
                ],
              ),
            )),
      ],
    );
  }

  Widget _buildPublicHealthTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Public Health & Epidemic Surveillance', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.amber.shade800),
              onPressed: _showReportDiseaseDialog,
              icon: const Icon(Icons.flag, size: 14),
              label: const Text('Report Case', style: TextStyle(color: Colors.white, fontSize: 11)),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: const Color(0xFF1E293B), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.amber.withValues(alpha: 0.3))),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.warning, color: Colors.amberAccent, size: 18),
                  SizedBox(width: 6),
                  Text('NOTIFIABLE DISEASE REPORTING ACTIVE', style: TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.bold, fontSize: 12)),
                ],
              ),
              SizedBox(height: 6),
              Text('Mandatory reporting for Dengue, Malaria, Tuberculosis & COVID-19 to Integrated Disease Surveillance Programme (IDSP).', style: TextStyle(color: Colors.white70, fontSize: 11)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFhirTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('ABDM FHIR R4 Health Exchange', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF005AC4)),
              onPressed: _showFhirBundleModal,
              icon: const Icon(Icons.code, size: 14),
              label: const Text('View ABDM Bundle', style: TextStyle(color: Colors.white, fontSize: 11)),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: const Color(0xFF1E293B), borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white10)),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('ABDM Health Information Provider (HIP) Status: ACTIVE', style: TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold, fontSize: 13)),
              SizedBox(height: 4),
              Text('Compliant with ABDM Health Information Exchange Guidelines (M1, M2, M3 Milestones verified).', style: TextStyle(color: Colors.white54, fontSize: 11)),
            ],
          ),
        ),
      ],
    );
  }
}
