import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../viewmodels/data_controller.dart';
import '../../../utils/functions_uses.dart';
import 'notification_center_drawer.dart';
import 'dashboard_search_sheet.dart';

class SyncStatusHeader extends StatelessWidget {
  const SyncStatusHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Datacontroller data = Get.find<Datacontroller>();
    final double width = MediaQuery.of(context).size.width * 0.95;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Sync & Last Synced Status Badge
        Obx(
          () => Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: data.isOffline.value
                  ? Colors.orange.shade100
                  : const Color(0xFFE8FAE7),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: data.isOffline.value
                    ? Colors.orange
                    : const Color(0xFFC2E96A),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (data.isSyncing.value)
                  const SizedBox(
                    width: 12,
                    height: 12,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor:
                          AlwaysStoppedAnimation<Color>(Color(0xFF16833D)),
                    ),
                  )
                else
                  Icon(
                    data.isOffline.value
                        ? Icons.wifi_off_rounded
                        : Icons.sync_sharp,
                    size: 14,
                    color: data.isOffline.value
                        ? Colors.orange.shade900
                        : const Color(0xFF16833D),
                  ),
                const SizedBox(width: 6),
                Text(
                  data.isOffline.value
                      ? 'Offline Mode'
                      : 'Synced: ${data.lastSyncedTime.value}',
                  style: style_(
                    fontSize: width * 0.028,
                    fontWeight: FontWeight.bold,
                    color: data.isOffline.value
                        ? Colors.orange.shade900
                        : const Color(0xFF005014),
                  ),
                ),
              ],
            ),
          ),
        ),
        // Search & Notification Bell Icons
        Row(
          children: [
            // Search trigger
            IconButton(
              icon: const Icon(Icons.search_rounded,
                  color: Color(0xFF005014), size: 24),
              onPressed: () => DashboardSearchSheet.show(context),
            ),
            // Notification bell trigger with badge
            Obx(
              () => Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.notifications_outlined,
                        color: Color(0xFF005014), size: 24),
                    onPressed: () => NotificationCenterDrawer.show(context),
                  ),
                  if (data.unreadNotificationsCount.value > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: Text(
                          '${data.unreadNotificationsCount.value}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
