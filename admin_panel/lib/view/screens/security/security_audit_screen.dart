import 'package:flutter/material.dart';
import '../../../services/admin_governance_service.dart';

class SecurityAuditScreen extends StatefulWidget {
  const SecurityAuditScreen({Key? key}) : super(key: key);

  @override
  State<SecurityAuditScreen> createState() => _SecurityAuditScreenState();
}

class _SecurityAuditScreenState extends State<SecurityAuditScreen> {
  final TextEditingController _targetUidController =
      TextEditingController(text: 'PADHE35100');
  bool _isSuspended = false;

  Future<void> _toggleGovernanceAction() async {
    final success = await AdminGovernanceService.toggleUserStatus(
      _targetUidController.text.trim(),
      _isSuspended,
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success
              ? 'Security action logged & applied to ${_targetUidController.text}! 🛡️'
              : 'Failed to update governance state.'),
          backgroundColor:
              success ? const Color(0xff111827) : Colors.red.shade700,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),
      appBar: AppBar(
        backgroundColor: const Color(0xff111827),
        title: Text(
          'Security Governance & HIPAA Audit',
          style: TextStyle(
            fontSize: width * 0.045,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xff2563EB)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'HIPAA & NDHM Regulatory Compliance Status',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff111827),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Status: COMPLIANT ✓ • Encryption: AES-256 Enabled • Audit Logging: Active',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff16A34A),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Entity Access Control & Security Suspension',
              style: TextStyle(
                fontSize: width * 0.038,
                fontWeight: FontWeight.bold,
                color: const Color(0xff111827),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _targetUidController,
              decoration: InputDecoration(
                labelText: 'Target Patient / Doctor ID (PADH...)',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: Color(0xff2563EB)),
                ),
              ),
            ),
            const SizedBox(height: 10),
            SwitchListTile(
              title: const Text('Suspend Entity Access',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              value: _isSuspended,
              activeColor: Colors.red.shade700,
              onChanged: (val) => setState(() => _isSuspended = val),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff111827),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: _toggleGovernanceAction,
                icon: const Icon(Icons.security_rounded, color: Colors.white),
                label: const Text('Apply Governance Policy',
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
