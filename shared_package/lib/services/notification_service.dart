import 'package:flutter/foundation.dart';

class SharedNotificationService {
  static Future<void> initialize() async {
    debugPrint('SharedNotificationService: Push and local notification infrastructure initialized.');
  }

  static Future<void> showNotification({
    required String title,
    required String body,
    String? topic,
  }) async {
    debugPrint('🔔 [NOTIFICATION] [$topic] $title: $body');
  }

  static Future<void> subscribeToTopic(String topic) async {
    debugPrint('SharedNotificationService: Subscribed to topic $topic');
  }
}
