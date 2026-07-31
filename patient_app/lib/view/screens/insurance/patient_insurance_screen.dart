import 'package:flutter/material.dart';

class PatientInsuranceScreen extends StatefulWidget {
  const PatientInsuranceScreen({Key? key}) : super(key: key);

  @override
  State<PatientInsuranceScreen> createState() => _PatientInsuranceScreenState();
}

class _PatientInsuranceScreenState extends State<PatientInsuranceScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Insurance & Cashless Network'),
        backgroundColor: const Color(0xFF16833D),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'Digital Policy Card'),
            Tab(text: 'Claims History'),
            Tab(text: 'Cashless Hospitals'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // 1. Digital Policy Card & Coverage
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Policy Renewal Expiry Alert Banner
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.orange.shade300),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.warning, color: Colors.orange),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Policy Renewal Expiry Warning', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.orange)),
                          Text('Your Star Health Policy expires in 45 days. Renew now to avoid lapse.', style: TextStyle(fontSize: 11, color: Colors.black87)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Digital Health Insurance Card Card UI
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF16833D), Color(0xFF0F5A29)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(color: const Color(0xFF16833D).withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5)),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('STAR HEALTH & ALLIED', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                        Icon(Icons.contactless, color: Colors.white),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Text('Policyholder Name', style: TextStyle(color: Colors.white70, fontSize: 10)),
                    const Text('PRASHANT PRADHAN', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 14),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Policy Number', style: TextStyle(color: Colors.white70, fontSize: 10)),
                            Text('P/181112/01/2024/009', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Sum Insured Coverage', style: TextStyle(color: Colors.white70, fontSize: 10)),
                            Text('₹10,00,000', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Coverage Balance Summary
              _buildCoverageRow('Total Sum Insured', '₹10,00,000'),
              _buildCoverageRow('Utilized Amount (Claims)', '₹45,000'),
              _buildCoverageRow('Remaining Coverage Balance', '₹9,55,000', isBold: true),
            ],
          ),

          // 2. Claims History & Status
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildClaimTile('CLM-801', 'Inpatient Ward Admission Cashless Claim', '₹45,000', 'APPROVED', const Color(0xFF16833D), 'Oct 12, 2024'),
              _buildClaimTile('CLM-802', 'Outpatient OPD Diagnostic Reimbursement', '₹12,500', 'UNDER REVIEW', Colors.orange, 'Sep 28, 2024'),
            ],
          ),

          // 3. Cashless Hospitals Network Search
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const Text('Network Hospitals (Cashless Pre-Auth Enabled)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              const SizedBox(height: 12),
              _buildHospitalTile('ADIHAT Central Super Specialty Hospital', 'Pre-Auth 24/7 • Cashless Enabled', '1.2 km away'),
              _buildHospitalTile('ADIHAT City Metro Hospital', 'Pre-Auth Enabled • Specialty Care', '3.4 km away'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCoverageRow(String label, String amount, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 13, color: isBold ? const Color(0xFF16833D) : Colors.black87, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
          Text(amount, style: TextStyle(fontSize: 14, color: isBold ? const Color(0xFF16833D) : Colors.black87, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }

  Widget _buildClaimTile(String id, String title, String amount, String status, Color color, String date) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(id, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
                child: Text(status, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 10)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 2),
          Text('Claimed Amount: $amount • Submitted: $date', style: const TextStyle(color: Colors.grey, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildHospitalTile(String name, String detail, String dist) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)), Text(detail, style: const TextStyle(color: Color(0xFF16833D), fontSize: 11))]),
          Text(dist, style: const TextStyle(color: Colors.grey, fontSize: 11)),
        ],
      ),
    );
  }
}
