import 'package:flutter/foundation.dart';
import 'log_levels.dart';

class LogPrinter {
  static void printLog(
    LogLevel level,
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    final time = DateTime.now().toIso8601String();
    final logMessage =
        '[$time] [${level.toString().split('.').last.toUpperCase()}] $message';
    debugPrint(logMessage);
    if (kDebugMode && error != null) {
      debugPrint('Error: $error');
    }
    if (kDebugMode && stackTrace != null) {
      debugPrint('StackTrace: $stackTrace');
    }
  }
}
