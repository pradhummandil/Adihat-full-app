import 'package:flutter/material.dart';
import '../../models/lab_models.dart';
import '../../services/laboratory_service.dart';

class TestOrderCard extends StatelessWidget {
  final LabOrderModel order;
  final VoidCallback? onProcessTap;

  const TestOrderCard({
    Key? key,
    required this.order,
    this.onProcessTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final isEmergency = order.priority == 'Emergency';

    Color priorityColor = const Color(0xff7C3AED);
    if (isEmergency) priorityColor = Colors.red.shade700;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isEmergency ? const Color(0xffFFF0F0) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: priorityColor, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: priorityColor.withOpacity(0.06),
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
                backgroundColor: priorityColor.withOpacity(0.15),
                child: Icon(
                  isEmergency ? Icons.warning_amber_rounded : Icons.science,
                  color: priorityColor,
                  size: 20,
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
                          order.patientName,
                          style: TextStyle(
                            fontSize: width * 0.038,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xff5B21B6),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: priorityColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            order.priority,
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
                      'ID: ${order.patientId} • ${order.department}',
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
          Text(
            'Requested Tests: ${order.requestedTests.join(", ")}',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade800,
            ),
          ),
          Text(
            'Requested by: ${order.requestingDoctor}',
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Status: ${order.status}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xff7C3AED),
                ),
              ),
              if (order.status != 'Report Ready')
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff5B21B6),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  ),
                  onPressed: () {
                    LaboratoryService.updateOrderStatus(
                        order.orderId, 'Processing');
                    onProcessTap?.call();
                  },
                  child: const Text('Process & Validate',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
