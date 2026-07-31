import 'package:flutter/material.dart';
import '../../../models/hospital_models.dart';
import '../../../services/admission_service.dart';

class AdmissionScreen extends StatefulWidget {
  const AdmissionScreen({Key? key}) : super(key: key);

  @override
  State<AdmissionScreen> createState() => _AdmissionScreenState();
}

class _AdmissionScreenState extends State<AdmissionScreen> {
  final TextEditingController _pidController =
      TextEditingController(text: 'PADHE35100');
  final TextEditingController _nameController =
      TextEditingController(text: 'Prashant Pradhan');
  String _admissionType = 'IPD';
  String _department = 'Cardiology';
  String _bedNumber = 'ICU-01';
  String _doctor = 'Dr. John';

  Future<void> _submitAdmission() async {
    final model = AdmissionModel(
      admissionId: 'ADM-${DateTime.now().millisecondsSinceEpoch}',
      patientId: _pidController.text.trim(),
      patientName: _nameController.text.trim(),
      admissionType: _admissionType,
      department: _department,
      bedNumber: _bedNumber,
      attendingDoctor: _doctor,
      admissionDate: 'Today',
      status: 'Admitted',
    );

    final success = await AdmissionService.createAdmission(model);
    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success
              ? 'Patient ${_nameController.text} admitted & bed allocated! 🏥'
              : 'Failed to record admission.'),
          backgroundColor:
              success ? const Color(0xff0A2540) : Colors.red.shade700,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xffF0F9FF),
      appBar: AppBar(
        backgroundColor: const Color(0xff0A2540),
        title: Text(
          'Patient Admission System',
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
            _buildField('Patient ID (PADH...)', _pidController),
            const SizedBox(height: 10),
            _buildField('Full Patient Name', _nameController),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _admissionType,
                    decoration: const InputDecoration(
                      labelText: 'Type',
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    items: ['OPD', 'IPD', 'Emergency'].map((t) {
                      return DropdownMenuItem(value: t, child: Text(t));
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) setState(() => _admissionType = val);
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _department,
                    decoration: const InputDecoration(
                      labelText: 'Department',
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    items: ['Cardiology', 'Neurology', 'Emergency', 'General']
                        .map((d) {
                      return DropdownMenuItem(value: d, child: Text(d));
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) setState(() => _department = val);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _buildField('Allocated Bed Number', TextEditingController(text: _bedNumber)),
            const SizedBox(height: 10),
            _buildField('Attending Doctor', TextEditingController(text: _doctor)),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff0A2540),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: _submitAdmission,
                child: const Text('Confirm Admission & Bed Allocation',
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
          borderSide: const BorderSide(color: Color(0xff0EA5E9)),
        ),
      ),
    );
  }
}
