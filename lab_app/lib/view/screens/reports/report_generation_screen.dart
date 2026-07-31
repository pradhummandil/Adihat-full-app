import 'package:flutter/material.dart';
import '../../../models/lab_models.dart';
import '../../../services/report_generation_service.dart';

class ReportGenerationScreen extends StatefulWidget {
  final LabOrderModel order;

  const ReportGenerationScreen({Key? key, required this.order}) : super(key: key);

  @override
  State<ReportGenerationScreen> createState() => _ReportGenerationScreenState();
}

class _ReportGenerationScreenState extends State<ReportGenerationScreen> {
  final TextEditingController _param1ValController =
      TextEditingController(text: '7.4');
  final TextEditingController _param2ValController =
      TextEditingController(text: '13.5');
  bool _isCritical = false;

  Future<void> _validateAndSaveReport() async {
    final results = [
      TestResultItem(
        testParameter: widget.order.requestedTests.isNotEmpty
            ? widget.order.requestedTests.first
            : 'HbA1c',
        observedValue: _param1ValController.text.trim(),
        unit: '%',
        referenceRange: '4.0 - 5.6',
        isAbnormal: double.tryParse(_param1ValController.text) != null &&
            double.parse(_param1ValController.text) > 5.6,
        isCritical: _isCritical,
      ),
      TestResultItem(
        testParameter: 'Hemoglobin',
        observedValue: _param2ValController.text.trim(),
        unit: 'g/dL',
        referenceRange: '12.0 - 15.5',
        isAbnormal: false,
        isCritical: false,
      ),
    ];

    final report = LabReportModel(
      reportId: 'RPT-${DateTime.now().millisecondsSinceEpoch}',
      orderId: widget.order.orderId,
      patientId: widget.order.patientId,
      patientName: widget.order.patientName,
      doctorName: widget.order.requestingDoctor,
      department: widget.order.department,
      results: results,
      pathologistSignature: 'Dr. S. K. Roy (MD Pathology)',
      hasCriticalValues: _isCritical,
      aiSummary:
          'HbA1c level of ${_param1ValController.text}% indicates elevated average blood sugar over past 90 days. Recommend clinical correlation.',
    );

    final success = await ReportGenerationService.saveLabReport(report);

    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success
              ? 'Report validated & published to Patient & Doctor apps! 🔬'
              : 'Failed to publish lab report.'),
          backgroundColor:
              success ? const Color(0xff5B21B6) : Colors.red.shade700,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffF5F3FF),
      appBar: AppBar(
        backgroundColor: const Color(0xff5B21B6),
        title: Text(
          'Validate & Publish Report',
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
                border: Border.all(color: const Color(0xff7C3AED)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Patient: ${widget.order.patientName} (${widget.order.patientId})',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff5B21B6),
                    ),
                  ),
                  Text('Requested by: ${widget.order.requestingDoctor} • ${widget.order.department}'),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Observation Entry & Reference Range Verification',
              style: TextStyle(
                fontSize: width * 0.038,
                fontWeight: FontWeight.bold,
                color: const Color(0xff5B21B6),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _param1ValController,
              decoration: InputDecoration(
                labelText: '${widget.order.requestedTests.first} Observed Value (%)',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: Color(0xff7C3AED)),
                ),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _param2ValController,
              decoration: InputDecoration(
                labelText: 'Hemoglobin Observed Value (g/dL)',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: Color(0xff7C3AED)),
                ),
              ),
            ),
            const SizedBox(height: 10),
            SwitchListTile(
              title: const Text('Flag as Panic / Critical Value Warning',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              value: _isCritical,
              activeColor: Colors.red.shade700,
              onChanged: (val) => setState(() => _isCritical = val),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff5B21B6),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: _validateAndSaveReport,
                icon: const Icon(Icons.verified_rounded, color: Colors.white),
                label: const Text('Validate & Publish Digital Report',
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
