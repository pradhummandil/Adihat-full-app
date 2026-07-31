import 'package:flutter/material.dart';
import 'insurance_models.dart';
import 'insurance_platform_service.dart';

/// Full Interactive Patient Health Insurance Dashboard Widget
class PatientInsuranceDashboardWidget extends StatefulWidget {
  final String patientId;

  const PatientInsuranceDashboardWidget({
    super.key,
    this.patientId = 'PADHE35100',
  });

  @override
  State<PatientInsuranceDashboardWidget> createState() => _PatientInsuranceDashboardWidgetState();
}

class _PatientInsuranceDashboardWidgetState extends State<PatientInsuranceDashboardWidget> {
  InsurancePolicy? _policy;
  List<InsuranceClaim> _claims = [];
  List<InsuranceProvider> _providers = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadInsuranceData();
  }

  Future<void> _loadInsuranceData() async {
    setState(() => _isLoading = true);
    final pol = await InsurancePlatformService.validatePolicy('POL-BLUE-99120', widget.patientId);
    final clms = await InsurancePlatformService.getPatientClaims(widget.patientId);
    final provs = await InsurancePlatformService.getEmpaneledProviders();

    if (mounted) {
      setState(() {
        _policy = pol;
        _claims = clms;
        _providers = provs;
        _isLoading = false;
      });
    }
  }

  void _showPreAuthDialog() {
    final diagController = TextEditingController(text: 'ICD-10 K80.2 (Gallstones with Acute Cholecystitis)');
    final costController = TextEditingController(text: '85000');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.shield, color: Color(0xFF005AC4)),
            SizedBox(width: 8),
            Text('Request Cashless Pre-Authorization', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Policy: POL-BLUE-99120 (BlueCross Platinum TPA)', style: TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 12),
            TextField(
              controller: diagController,
              decoration: const InputDecoration(labelText: 'Diagnosis & ICD-10 Code', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: costController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Estimated Hospitalization Cost (USD)', border: OutlineInputBorder()),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF005AC4)),
            onPressed: () async {
              final cost = double.tryParse(costController.text.trim()) ?? 85000.0;
              final messenger = ScaffoldMessenger.of(context);
              final nav = Navigator.of(ctx);
              await InsurancePlatformService.submitPreAuth(
                policyNumber: 'POL-BLUE-99120',
                patientId: widget.patientId,
                hospitalId: 'HOSP-01',
                hospitalName: 'ADIHAT Central Hospital',
                diagnosisCode: diagController.text.trim(),
                estimatedCost: cost,
              );
              nav.pop();
              messenger.showSnackBar(
                const SnackBar(content: Text('Cashless Pre-Authorization APPROVED by TPA!')),
              );
              _loadInsuranceData();
            },
            child: const Text('Submit Pre-Auth', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showFileClaimDialog() {
    final amountController = TextEditingController(text: '76500');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('File New Insurance Claim', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Claim Amount (USD)', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(8)),
              child: const Row(
                children: [
                  Icon(Icons.attach_file, color: Color(0xFF005AC4), size: 18),
                  SizedBox(width: 8),
                  Text('2 Documents Attached (Bill & Discharge)', style: TextStyle(fontSize: 11, color: Color(0xFF005AC4), fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF005AC4)),
            onPressed: () async {
              final amt = double.tryParse(amountController.text.trim()) ?? 76500.0;
              final messenger = ScaffoldMessenger.of(context);
              final nav = Navigator.of(ctx);
              await InsurancePlatformService.fileClaim(
                policyNumber: 'POL-BLUE-99120',
                patientId: widget.patientId,
                hospitalId: 'HOSP-01',
                hospitalName: 'ADIHAT Central Hospital',
                claimAmount: amt,
                documents: ['discharge_summary.pdf', 'hospital_bill.pdf'],
              );
              nav.pop();
              messenger.showSnackBar(
                const SnackBar(content: Text('Insurance claim filed successfully!')),
              );
              _loadInsuranceData();
            },
            child: const Text('File Claim', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text('Health Insurance & Cashless Desk', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFF005AC4),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: _loadInsuranceData,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Color(0xFF005AC4)))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Active Policy Card
                if (_policy != null) _buildPolicyCard(_policy!),
                const SizedBox(height: 16),

                // Quick Actions Bar
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF005AC4),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: _showPreAuthDialog,
                        icon: const Icon(Icons.verified_user, size: 18, color: Colors.white),
                        label: const Text('Submit Pre-Auth', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: _showFileClaimDialog,
                        icon: const Icon(Icons.post_add, size: 18, color: Colors.white),
                        label: const Text('File Claim', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Real-Time Claims Tracker
                const Text('Real-Time Claims Tracker', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
                const SizedBox(height: 10),
                ..._claims.map((c) => _buildClaimCard(c)),
                const SizedBox(height: 20),

                // Empaneled Network Insurance Providers
                const Text('Empaneled TPA Insurance Networks', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
                const SizedBox(height: 10),
                ..._providers.map((p) => Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(p.providerName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                              Text('TPA: ${p.tpaName} • ${p.contactEmail}', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(6)),
                            child: Text('${p.empaneledHospitalsCount} Hospitals', style: TextStyle(color: Colors.blue.shade800, fontWeight: FontWeight.bold, fontSize: 10)),
                          ),
                        ],
                      ),
                    )),
              ],
            ),
    );
  }

  Widget _buildPolicyCard(InsurancePolicy pol) {
    final remainingRatio = (pol.remainingBalance / pol.sumInsured).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(pol.providerName, style: const TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold, fontSize: 14)),
              if (pol.isCashlessEligible)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(color: Colors.green.shade900.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(8)),
                  child: const Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.greenAccent, size: 12),
                      SizedBox(width: 4),
                      Text('CASHLESS ELIGIBLE', style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 9)),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text('Policy No: ${pol.policyNumber}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 1.1)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Remaining Balance: \$${pol.remainingBalance.toStringAsFixed(0)}', style: const TextStyle(color: Colors.white70, fontSize: 12)),
              Text('Sum Insured: \$${pol.sumInsured.toStringAsFixed(0)}', style: const TextStyle(color: Colors.white54, fontSize: 11)),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: remainingRatio,
              backgroundColor: Colors.white12,
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.cyanAccent),
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 10),
          Text('Valid Until: ${pol.validUntil}', style: const TextStyle(color: Colors.white38, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildClaimCard(InsuranceClaim claim) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(claim.claimId, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF005AC4))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(color: _getClaimStatusColor(claim.status).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(6)),
                child: Text(claim.status.name.toUpperCase(), style: TextStyle(color: _getClaimStatusColor(claim.status), fontWeight: FontWeight.bold, fontSize: 10)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text('${claim.hospitalName} • ${claim.claimType}', style: const TextStyle(fontSize: 12, color: Colors.black87)),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Claim Amount: \$${claim.claimAmount.toStringAsFixed(0)}', style: const TextStyle(fontSize: 11, color: Colors.grey)),
              Text('Approved: \$${claim.approvedAmount.toStringAsFixed(0)}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.green)),
            ],
          ),
        ],
      ),
    );
  }

  Color _getClaimStatusColor(ClaimStatus status) {
    switch (status) {
      case ClaimStatus.submitted:
        return Colors.blue;
      case ClaimStatus.preauthorized:
        return Colors.amber;
      case ClaimStatus.underReview:
        return Colors.orange;
      case ClaimStatus.approved:
        return Colors.green;
      case ClaimStatus.settled:
        return Colors.teal;
      case ClaimStatus.rejected:
        return Colors.red;
    }
  }
}
