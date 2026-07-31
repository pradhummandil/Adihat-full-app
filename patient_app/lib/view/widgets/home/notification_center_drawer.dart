import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../viewmodels/data_controller.dart';
import '../../../utils/functions_uses.dart';

class NotificationCenterDrawer extends StatelessWidget {
  const NotificationCenterDrawer({Key? key}) : super(key: key);

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFF7FFEE),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => const NotificationCenterDrawer(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Datacontroller data = Get.find<Datacontroller>();
    final double width = MediaQuery.of(context).size.width * 0.95;

    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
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
              Row(
                children: [
                  const Icon(Icons.notifications_active_rounded,
                      color: Color(0xFF16833D), size: 24),
                  const SizedBox(width: 8),
                  Text(
                    'Notification Center',
                    style: style_(
                      fontSize: width * 0.05,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF005014),
                    ),
                  ),
                ],
              ),
              TextButton(
                onPressed: () => data.markAllNotificationsAsRead(),
                child: Text(
                  'Mark all read',
                  style: style_(
                    fontSize: width * 0.03,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF16833D),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Obx(() {
              if (data.notificationsList.isEmpty) {
                return _buildEmptyNotifications(width);
              }

              final todayList = data.notificationsList
                  .where((n) => n['timeCategory'] == 'Today')
                  .toList();
              final yesterdayList = data.notificationsList
                  .where((n) => n['timeCategory'] == 'Yesterday')
                  .toList();
              final olderList = data.notificationsList
                  .where((n) => n['timeCategory'] == 'Older')
                  .toList();

              return ListView(
                physics: const BouncingScrollPhysics(),
                children: [
                  if (todayList.isNotEmpty) ...[
                    _buildSectionHeader('Today', width),
                    ...todayList.map((n) => _buildNotificationTile(n, width, data)),
                  ],
                  if (yesterdayList.isNotEmpty) ...[
                    _buildSectionHeader('Yesterday', width),
                    ...yesterdayList.map((n) => _buildNotificationTile(n, width, data)),
                  ],
                  if (olderList.isNotEmpty) ...[
                    _buildSectionHeader('Older', width),
                    ...olderList.map((n) => _buildNotificationTile(n, width, data)),
                  ],
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, double width) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        title,
        style: style_(
          fontSize: width * 0.035,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF16833D),
        ),
      ),
    );
  }

  Widget _buildNotificationTile(
      Map<String, dynamic> n, double width, Datacontroller data) {
    final bool isRead = n['isRead'] == true;

    IconData icon = Icons.notifications_rounded;
    Color color = const Color(0xFF16833D);
    if (n['category'] == 'Medicine') {
      icon = Icons.medication_rounded;
      color = const Color(0xFF16833D);
    } else if (n['category'] == 'Appointment') {
      icon = Icons.event_rounded;
      color = const Color(0xFF005014);
    } else if (n['category'] == 'Lab Report') {
      icon = Icons.science_rounded;
      color = Colors.indigo;
    } else if (n['category'] == 'AI Suggestion') {
      icon = Icons.auto_awesome_rounded;
      color = Colors.purple;
    }

    return Dismissible(
      key: Key(n['id']),
      onDismissed: (_) {
        data.notificationsList.removeWhere((item) => item['id'] == n['id']);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isRead ? Colors.white.withOpacity(0.7) : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isRead ? Colors.grey.shade300 : const Color(0xFFC2E96A),
            width: isRead ? 1.0 : 1.5,
          ),
          boxShadow: isRead
              ? []
              : [
                  BoxShadow(
                    color: const Color(0xFF16833D).withOpacity(0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
        ),
        child: InkWell(
          onTap: () => data.markNotificationAsRead(n['id']),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 20),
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
                          n['title'],
                          style: style_(
                            fontSize: width * 0.035,
                            fontWeight:
                                isRead ? FontWeight.w600 : FontWeight.bold,
                            color: const Color(0xFF005014),
                          ),
                        ),
                        if (!isRead)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      n['body'],
                      style: style_(
                        fontSize: width * 0.03,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      n['timeLabel'],
                      style: style_(
                        fontSize: width * 0.026,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyNotifications(double width) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.notifications_off_rounded,
              color: Colors.green.shade300, size: 64),
          const SizedBox(height: 12),
          Text(
            'All Caught Up!',
            style: style_(
              fontSize: width * 0.045,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF005014),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'No unread notifications or medicine alerts right now.',
            style: style_(
              fontSize: width * 0.032,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}
