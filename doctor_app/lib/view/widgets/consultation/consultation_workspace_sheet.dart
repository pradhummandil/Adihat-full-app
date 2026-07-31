import 'package:flutter/material.dart';
import '../../../services/consultation_service.dart';

class ConsultationWorkspaceSheet extends StatefulWidget {
  final String patientId;
  final String patientName;

  const ConsultationWorkspaceSheet({
    Key? key,
    required this.patientId,
    required this.patientName,
  }) : super(key: key);

  static void show(BuildContext context,
      {required String patientId, required String patientName}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => ConsultationWorkspaceSheet(
        patientId: patientId,
        patientName: patientName,
      ),
    );
  }

  @override
  State<ConsultationWorkspaceSheet> createState() =>
      _ConsultationWorkspaceSheetState();
}

class _ConsultationWorkspaceSheetState
    extends State<ConsultationWorkspaceSheet> {
  final TextEditingController _complaintController = TextEditingController();
  final TextEditingController _observationsController = TextEditingController();
  final TextEditingController _diagnosisController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  final TextEditingController _bpController = TextEditingController(text: '120/80');
  final TextEditingController _pulseController = TextEditingController(text: '72');

  // Prescription builder state
  final TextEditingController _medNameController = TextEditingController();
  final TextEditingController _dosageController = TextEditingController(text: '500mg');
  bool _morning = true;
  bool _afternoon = false;
  bool _evening = true;
  bool _night = false;
  bool _beforeMeal = false;
  int _durationDays = 7;

  List<PrescriptionItem> _prescriptions = [];

  void _addPrescription() {
    if (_medNameController.text.trim().isNotEmpty) {
      setState(() {
        _prescriptions.add(PrescriptionItem(
          medicineName: _medNameController.text.trim(),
          dosage: _dosageController.text.trim(),
          morning: _morning,
          afternoon: _afternoon,
          evening: _evening,
          night: _night,
          beforeMeal: _beforeMeal,
          durationDays: _durationDays,
          instructions: _beforeMeal ? 'Take before meal' : 'Take after meal',
        ));
        _medNameController.clear();
      });
    }
  }

  Future<void> _saveConsultation() async {
    final record = ConsultationRecord(
      consultationId: 'CNS-${DateTime.now().millisecondsSinceEpoch}',
      patientId: widget.patientId,
      doctorId: 'DOC-101',
      doctorName: 'Dr. John (Cardiologist)',
      chiefComplaint: _complaintController.text.trim().isNotEmpty
          ? _complaintController.text.trim()
          : 'Routine Checkup',
      observations: _observationsController.text.trim(),
      diagnosis: _diagnosisController.text.trim().isNotEmpty
          ? _diagnosisController.text.trim()
          : 'Essential Hypertension',
      vitals: {
        'bloodPressure': _bpController.text,
        'pulseBpm': _pulseController.text,
      },
      prescriptions: _prescriptions,
      followUpDate: 'In 2 Weeks',
      recommendedTests: ['Lipid Profile', 'ECG'],
      doctorNotes: _notesController.text.trim(),
    );

    final success = await ConsultationService.saveConsultation(record);
    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success
              ? 'Consultation & Prescription saved to Firestore! 📋'
              : 'Failed to save consultation.'),
          backgroundColor:
              success ? const Color(0xff005AC4) : Colors.red.shade700,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      padding: EdgeInsets.all(width * 0.05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Clinical Consultation Workspace',
                style: TextStyle(
                  fontSize: width * 0.045,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xff005AC4),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff005AC4),
                ),
                onPressed: _saveConsultation,
                child: const Text('Save RX',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          Text(
            'Patient: ${widget.patientName} (${widget.patientId})',
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Chief Complaint
                  _buildInputGroup('Chief Complaint', _complaintController,
                      'e.g. Chest tightness, shortness of breath'),
                  const SizedBox(height: 10),
                  // Vitals
                  Row(
                    children: [
                      Expanded(
                        child: _buildInputGroup(
                            'Blood Pressure', _bpController, '120/80'),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildInputGroup(
                            'Pulse (BPM)', _pulseController, '72'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // Diagnosis
                  _buildInputGroup('Diagnosis & Clinical Findings',
                      _diagnosisController, 'e.g. Primary Hypertension'),
                  const SizedBox(height: 10),
                  // Prescription Builder
                  Text(
                    'Prescription Builder',
                    style: TextStyle(
                      fontSize: width * 0.04,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xff005AC4),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xffF0F8FF),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xffB2E4FF)),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: TextField(
                                controller: _medNameController,
                                decoration: const InputDecoration(
                                    hintText: 'Medicine Name'),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                controller: _dosageController,
                                decoration: const InputDecoration(
                                    hintText: 'Dosage'),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildTimingChip('M', _morning,
                                (v) => setState(() => _morning = v)),
                            _buildTimingChip('A', _afternoon,
                                (v) => setState(() => _afternoon = v)),
                            _buildTimingChip('E', _evening,
                                (v) => setState(() => _evening = v)),
                            _buildTimingChip('N', _night,
                                (v) => setState(() => _night = v)),
                            ActionChip(
                              label: Text(_beforeMeal ? 'Before' : 'After'),
                              onPressed: () =>
                                  setState(() => _beforeMeal = !_beforeMeal),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xff005AC4)),
                              onPressed: _addPrescription,
                              child: const Text('Add',
                                  style: TextStyle(color: Colors.white)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Added Prescriptions List
                  if (_prescriptions.isNotEmpty)
                    Column(
                      children: _prescriptions.map((p) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 6),
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xffB2E4FF)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${p.medicineName} ${p.dosage}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                              Text('${p.instructions} • ${p.durationDays} Days'),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  const SizedBox(height: 10),
                  // Doctor Notes
                  _buildInputGroup('Doctor Clinical Notes', _notesController,
                      'Private notes for patient record...'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimingChip(
      String label, bool isSelected, Function(bool) onToggle) {
    return FilterChip(
      label: Text(label, style: const TextStyle(fontSize: 10)),
      selected: isSelected,
      selectedColor: const Color(0xff005AC4),
      labelStyle: TextStyle(
          color: isSelected ? Colors.white : const Color(0xff005AC4)),
      onSelected: onToggle,
    );
  }

  Widget _buildInputGroup(
      String label, TextEditingController controller, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Color(0xff005AC4),
          ),
        ),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: const Color(0xffF8FCFF),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0xffB2E4FF)),
            ),
          ),
        ),
      ],
    );
  }
}
