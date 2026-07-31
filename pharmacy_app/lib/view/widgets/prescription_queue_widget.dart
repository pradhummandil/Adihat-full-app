import 'package:flutter/material.dart';
import '../../models/pharmacy_models.dart';
import '../../services/pharmacy_service.dart';

class PrescriptionQueueWidget extends StatelessWidget {
  final PharmacyOrderModel order;
  final VoidCallback? onDispenseTap;

  const PrescriptionQueueWidget({
    Key? key,
    required this.order,
    this.onDispenseTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final isDelivery = order.fulfillmentType == 'Home Delivery';

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xff059669), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff0F766E).withOpacity(0.06),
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
                backgroundColor: const Color(0xff059669).withOpacity(0.15),
                child: Icon(
                  isDelivery
                      ? Icons.local_shipping_rounded
                      : Icons.storefront_rounded,
                  color: const Color(0xff0F766E),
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
                            color: const Color(0xff0F766E),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: order.status == 'Dispensed'
                                ? const Color(0xff059669)
                                : Colors.orange.shade800,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            order.status,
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
                      'ID: ${order.patientId} • Prescribed by ${order.prescribingDoctor}',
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
          ...order.medicines.map((m) {
            return Text(
              '• ${m['name']} — ${m['dosage']} (Qty: ${m['qty']})',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade800,
              ),
            );
          }).toList(),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total: ₹${order.totalAmount.toStringAsFixed(0)} (${order.fulfillmentType})',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff0F766E),
                ),
              ),
              if (order.status != 'Dispensed')
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff0F766E),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  ),
                  onPressed: () {
                    PharmacyService.updateOrderStatus(
                        order.orderId, 'Dispensed');
                    onDispenseTap?.call();
                  },
                  child: const Text('Verify & Dispense',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
