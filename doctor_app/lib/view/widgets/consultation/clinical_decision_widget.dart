import 'package:flutter/material.dart';
import '../../../services/clinical_decision_service.dart';

class ClinicalDecisionWidget extends StatefulWidget {
  final String patientId;

  const ClinicalDecisionWidget({Key? key, required this.patientId})
      : super(key: key);

  @override
  State<ClinicalDecisionWidget> createState() =>
      _ClinicalDecisionWidgetState();
}

class _ClinicalDecisionWidgetState extends State<ClinicalDecisionWidget> {
  final ClinicalDecisionRepository _cdsService = ClinicalDecisionService();
  List<ClinicalWarning> _warnings = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _evaluate();
  }

  Future<void> _evaluate() async {
    final list = await _cdsService.evaluatePrescription(
      patientId: widget.patientId,
      newMedicines: ['Amlodipine', 'Penicillin'],
      currentMedicines: ['Simvastatin'],
      patientAllergies: ['Penicillin'],
      patientAge: 45,
      isPregnant: false,
    );

    if (mounted) {
      setState(() {
        _warnings = list;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading || _warnings.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xffFFF4F4),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.red.shade400, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.shield_outlined, color: Colors.red.shade800, size: 20),
              const SizedBox(width: 6),
              Text(
                'Clinical Decision Support Alerts (${_warnings.length})',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Colors.red.shade900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ..._warnings.map((w) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                '• ${w.title}: ${w.description}',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: Colors.red.shade800,
                ),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}
