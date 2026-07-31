import 'package:flutter/material.dart';

class DoctorNotificationDrawer extends StatelessWidget {
  const DoctorNotificationDrawer({Key? key}) : super(key: key);

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xffF0F8FF),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => const DoctorNotificationDrawer(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    final notifications = [
      {
        'title': 'Emergency SOS Alert Received',
        'subtitle': 'Patient Prashant Pradhan triggered SOS from Emergency FAB',
        'time': 'Today, 10:15 AM',
        'icon': Icons.warning_amber_rounded,
        'color': Colors.red.shade700,
        'group': 'Today',
      },
      {
        'title': 'New Lab Result Uploaded',
        'subtitle': 'HbA1c & Lipid Profile available for PADH9823A',
        'time': 'Today, 09:30 AM',
        'icon': Icons.description_rounded,
        'color': Colors.purple.shade700,
        'group': 'Today',
      },
      {
        'title': 'Refill Request Pending',
        'subtitle': 'Amlodipine 5mg refill requested by Patient Sunita',
        'time': 'Yesterday',
        'icon': Icons.local_pharmacy_rounded,
        'color': const Color(0xff005AC4),
        'group': 'Yesterday',
      },
    ];

    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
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
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Doctor Notification Center',
                style: TextStyle(
                  fontSize: width * 0.045,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xff005AC4),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red.shade700,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  '3 New',
                  style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Expanded(
            child: ListView.separated(
              physics: const BouncingScrollPhysics(),
              itemCount: notifications.length,
              separatorBuilder: (ctx, i) => const SizedBox(height: 10),
              itemBuilder: (ctx, i) {
                final item = notifications[i];
                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: const Color(0xffB2E4FF)),
                  ),
                  child: Row(
                    children: [
                      Icon(item['icon'] as IconData,
                          color: item['color'] as Color, size: 24),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item['title'].toString(),
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Color(0xff005AC4),
                              ),
                            ),
                            Text(
                              item['subtitle'].toString(),
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey.shade700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
