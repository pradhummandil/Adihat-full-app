import 'package:flutter/foundation.dart';

enum LogLevel { info, warning, error, critical, network, firestore, ai, performance }

class SharedLogger {
  static void log(LogLevel level, String message, [Object? error, StackTrace? stack]) {
    final tag = level.name.toUpperCase();
    debugPrint('[$tag] $message');
    if (error != null) debugPrint('Error: $error');
    if (stack != null) debugPrint('Stack: $stack');
  }

  static void info(String message) => log(LogLevel.info, message);
  static void warn(String message) => log(LogLevel.warning, message);
  static void error(String message, [Object? err, StackTrace? st]) => log(LogLevel.error, message, err, st);
  static void critical(String message, [Object? err, StackTrace? st]) => log(LogLevel.critical, message, err, st);
}
