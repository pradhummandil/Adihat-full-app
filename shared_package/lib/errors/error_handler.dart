import 'package:flutter/foundation.dart';

class SharedErrorHandler {
  static void logError(String tag, Object error, [StackTrace? stackTrace]) {
    debugPrint('🚨 [SHARED_ERROR] [$tag]: $error');
    if (stackTrace != null) {
      debugPrint(stackTrace.toString());
    }
  }

  static String parseUserFriendlyMessage(Object error) {
    final str = error.toString().toLowerCase();
    if (str.contains('network') || str.contains('socket')) {
      return 'Network connection issue. Please check your internet.';
    }
    if (str.contains('permission-denied')) {
      return 'Access denied. Insufficient permissions for this action.';
    }
    return 'An unexpected error occurred. Please try again.';
  }
}
