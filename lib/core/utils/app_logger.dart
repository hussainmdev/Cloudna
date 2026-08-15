import 'package:logger/logger.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

abstract class AppLogger {
  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2,
      errorMethodCount: 8,
      lineLength: 80,
      colors: true,
      printEmojis: true,
    ),
  );

  static void info(String message) {
    _logger.i(message);
    // Sentry.addBreadcrumb(Breadcrumb(message: message, category: 'info'));
  }

  static void warning(String message) {
    _logger.w(message);
    // Sentry.addBreadcrumb(Breadcrumb(message: message, level: SentryLevel.warning));
  }

  static void error(String message, {dynamic error, StackTrace? stackTrace}) {
    _logger.e(message, error: error, stackTrace: stackTrace);

    // Sentry.captureException(
    //   error ?? message,
    //   stackTrace: stackTrace,
    // );
  }
}