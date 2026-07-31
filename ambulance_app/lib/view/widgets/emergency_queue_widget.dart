import 'package:flutter/material.dart';
import '../../models/ambulance_models.dart';
import '../../services/emergency_dispatch_service.dart';

class EmergencyQueueWidget extends StatelessWidget {
  final EmergencyRequestModel request;
  final VoidCallback? onDispatchTap;

  const EmergencyQueueWidget({
    Key? key,
    required this.request,
    this.onDispatchTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final isCritical = request.severityLevel.contains('Critical');

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isCritical ? const Color(0xffFEF2F2) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isCritical ? const Color(0xffDC2626) : const Color(0xffF59E0B),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.red.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: const Color(0xffDC2626).withOpacity(0.15),
                child: const Icon(
                  Icons.warning_amber_rounded,
                  color: Color(0xffDC2626),
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          request.patientName,
                          style: TextStyle(
                            fontSize: width * 0.04,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xff991B1B),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xffDC2626),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            request.severityLevel,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'ID: ${request.patientId} • Type: ${request.emergencyType}',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.location_on_rounded,
                  color: Color(0xffDC2626), size: 16),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  request.locationAddress,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Status: ${request.status} (ETA: ${request.estimatedEta})',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xffDC2626),
                ),
              ),
              if (request.status == 'SOS Triggered')
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffDC2626),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  ),
                  onPressed: () {
                    EmergencyDispatchService.updateRequestStatus(
                        request.requestId, 'En Route',
                        fleetId: 'AMB-108', eta: '5 mins');
                    onDispatchTap?.call();
                  },
                  child: const Text('Dispatch Ambulance',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
