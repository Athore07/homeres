import 'log_levels.dart';
import 'log_printer.dart';

class AppLogger {
  static void verbose(String message, {Object? error, StackTrace? stackTrace}) {
    LogPrinter.printLog(
      LogLevel.verbose,
      message,
      error: error,
      stackTrace: stackTrace,
    );
  }

  static void debug(String message, {Object? error, StackTrace? stackTrace}) {
    LogPrinter.printLog(
      LogLevel.debug,
      message,
      error: error,
      stackTrace: stackTrace,
    );
  }

  static void info(String message, {Object? error, StackTrace? stackTrace}) {
    LogPrinter.printLog(
      LogLevel.info,
      message,
      error: error,
      stackTrace: stackTrace,
    );
  }

  static void warning(String message, {Object? error, StackTrace? stackTrace}) {
    LogPrinter.printLog(
      LogLevel.warning,
      message,
      error: error,
      stackTrace: stackTrace,
    );
  }

  static void error(String message, {Object? error, StackTrace? stackTrace}) {
    LogPrinter.printLog(
      LogLevel.error,
      message,
      error: error,
      stackTrace: stackTrace,
    );
  }
}
