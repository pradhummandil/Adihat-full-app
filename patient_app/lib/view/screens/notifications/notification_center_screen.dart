import 'package:flutter/material.dart';
import 'package:adihat_shared_package/shared_package.dart';

class NotificationCenterScreen extends StatefulWidget {
  final String userId;

  const NotificationCenterScreen({
    super.key,
    this.userId = 'PADHE35100',
  });

  @override
  State<NotificationCenterScreen> createState() => _NotificationCenterScreenState();
}

class _NotificationCenterScreenState extends State<NotificationCenterScreen> {
  NotificationCategory? _selectedCategory;

  IconData _getCategoryIcon(NotificationCategory cat) {
    switch (cat) {
      case NotificationCategory.medical:
        return Icons.medical_services;
      case NotificationCategory.emergency:
        return Icons.emergency;
      case NotificationCategory.lab:
        return Icons.biotech;
      case NotificationCategory.hospital:
        return Icons.local_hospital;
      case NotificationCategory.appointments:
        return Icons.calendar_today;
      case NotificationCategory.pharmacy:
        return Icons.medication;
      case NotificationCategory.ai:
        return Icons.smart_toy;
    }
  }

  Color _getCategoryColor(NotificationCategory cat) {
    switch (cat) {
      case NotificationCategory.medical:
        return const Color(0xFF0284C7);
      case NotificationCategory.emergency:
        return const Color(0xFFDC2626);
      case NotificationCategory.lab:
        return const Color(0xFFD97706);
      case NotificationCategory.hospital:
        return const Color(0xFF7C3AED);
      case NotificationCategory.appointments:
        return const Color(0xFF2563EB);
      case NotificationCategory.pharmacy:
        return const Color(0xFF0D9488);
      case NotificationCategory.ai:
        return const Color(0xFF16A34A);
    }
  }

  @override
  Widget build(BuildContext context) {
    final inbox = UnifiedNotificationCenter.getInbox(
      widget.userId,
      category: _selectedCategory,
    );
    final unreadCount = UnifiedNotificationCenter.getUnreadCount(widget.userId);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Row(
          children: [
            const Text('Notification Center', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
            if (unreadCount > 0) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text('$unreadCount NEW', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ],
          ],
        ),
        backgroundColor: const Color(0xFF16833D),
        actions: [
          IconButton(
            icon: const Icon(Icons.done_all, color: Colors.white),
            tooltip: 'Mark All Read',
            onPressed: () {
              setState(() {
                UnifiedNotificationCenter.markAllAsRead(widget.userId);
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Category filter bar
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            color: Colors.white,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildCategoryFilterChip('All', null),
                  ...NotificationCategory.values.map(
                    (cat) => _buildCategoryFilterChip(cat.name.toUpperCase(), cat),
                  ),
                ],
              ),
            ),
          ),
          const Divider(height: 1),

          // Notifications List
          Expanded(
            child: inbox.isEmpty
                ? const Center(child: Text('No notifications in this view'))
                : ListView.separated(
                    itemCount: inbox.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final item = inbox[index];
                      final catColor = _getCategoryColor(item.category);

                      return Dismissible(
                        key: Key(item.notificationId),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          color: Colors.amber.shade800,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          child: const Icon(Icons.archive, color: Colors.white),
                        ),
                        onDismissed: (_) {
                          UnifiedNotificationCenter.archiveNotification(item.notificationId);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Notification archived')),
                          );
                        },
                        child: Container(
                          color: item.isRead ? Colors.white : const Color(0xFF16833D).withValues(alpha: 0.04),
                          child: ListTile(
                            onTap: () {
                              setState(() {
                                UnifiedNotificationCenter.markAsRead(item.notificationId);
                              });
                            },
                            leading: CircleAvatar(
                              backgroundColor: catColor.withValues(alpha: 0.15),
                              child: Icon(_getCategoryIcon(item.category), color: catColor),
                            ),
                            title: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    item.title,
                                    style: TextStyle(
                                      fontWeight: item.isRead ? FontWeight.normal : FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                if (item.priority == NotificationPriority.critical)
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(color: Colors.red.shade100, borderRadius: BorderRadius.circular(4)),
                                    child: const Text('CRITICAL', style: TextStyle(color: Colors.red, fontSize: 9, fontWeight: FontWeight.bold)),
                                  ),
                              ],
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 4),
                                Text(item.body, style: const TextStyle(fontSize: 12)),
                                const SizedBox(height: 4),
                                Text(
                                  '${item.category.name.toUpperCase()} • ${_formatTimestamp(item.createdAt)}',
                                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                                ),
                              ],
                            ),
                            trailing: PopupMenuButton<String>(
                              onSelected: (val) {
                                if (val == 'read') {
                                  setState(() => UnifiedNotificationCenter.markAsRead(item.notificationId));
                                } else if (val == 'archive') {
                                  setState(() => UnifiedNotificationCenter.archiveNotification(item.notificationId));
                                } else if (val == 'mute') {
                                  setState(() => UnifiedNotificationCenter.toggleMute(item.notificationId));
                                }
                              },
                              itemBuilder: (ctx) => [
                                PopupMenuItem(value: 'read', child: Text(item.isRead ? 'Mark Unread' : 'Mark Read')),
                                const PopupMenuItem(value: 'archive', child: Text('Archive')),
                                PopupMenuItem(value: 'mute', child: Text(item.isMuted ? 'Unmute' : 'Mute')),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilterChip(String label, NotificationCategory? cat) {
    final isSelected = _selectedCategory == cat;
    return GestureDetector(
      onTap: () => setState(() => _selectedCategory = cat),
      child: Container(
        margin: const EdgeInsets.only(right: 6),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF16833D) : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }

  String _formatTimestamp(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${dt.day}/${dt.month}/${dt.year}';
  }
}
