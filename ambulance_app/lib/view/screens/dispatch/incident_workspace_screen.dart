import 'package:flutter/material.dart';
import '../../../models/ambulance_models.dart';
import '../../../services/emergency_dispatch_service.dart';

class IncidentWorkspaceScreen extends StatefulWidget {
  final EmergencyRequestModel request;

  const IncidentWorkspaceScreen({Key? key, required this.request})
      : super(key: key);

  @override
  State<IncidentWorkspaceScreen> createState() =>
      _IncidentWorkspaceScreenState();
}

class _IncidentWorkspaceScreenState extends State<IncidentWorkspaceScreen> {
  final TextEditingController _bpController =
      TextEditingController(text: '145/95');
  final TextEditingController _pulseController =
      TextEditingController(text: '108');
  final TextEditingController _spo2Controller =
      TextEditingController(text: '94');
  final TextEditingController _notesController =
      TextEditingController(text: 'Patient conscious. Oxygen therapy initiated at 4L/min.');

  Future<void> _updateIncidentAndHandover() async {
    final success = await EmergencyDispatchService.updateRequestStatus(
      widget.request.requestId,
      'Delivered',
      eta: 'Arrived at ER',
    );

    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success
              ? 'Emergency handover logged & hospital notified! 🚑'
              : 'Failed to update emergency status.'),
          backgroundColor:
              success ? const Color(0xffDC2626) : Colors.red.shade900,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffFEF2F2),
      appBar: AppBar(
        backgroundColor: const Color(0xffDC2626),
        title: Text(
          'Paramedic Clinical Workspace',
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
                border: Border.all(color: const Color(0xffDC2626)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Patient: ${widget.request.patientName} (${widget.request.patientId})',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff991B1B),
                    ),
                  ),
                  Text('Location: ${widget.request.locationAddress}'),
                  Text('Destination: ${widget.request.destinationHospital}'),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'En-Route Vitals & Clinical Observation Log',
              style: TextStyle(
                fontSize: width * 0.038,
                fontWeight: FontWeight.bold,
                color: const Color(0xff991B1B),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(child: _buildField('Blood Pressure', _bpController)),
                const SizedBox(width: 8),
                Expanded(child: _buildField('Pulse (BPM)', _pulseController)),
                const SizedBox(width: 8),
                Expanded(child: _buildField('SpO2 (%)', _spo2Controller)),
              ],
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _notesController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Paramedic Emergency Clinical Notes',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: Color(0xffDC2626)),
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffDC2626),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: _updateIncidentAndHandover,
                icon: const Icon(Icons.local_hospital_rounded, color: Colors.white),
                label: const Text('Complete Hospital ER Handover',
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xffDC2626)),
        ),
      ),
    );
  }
}
