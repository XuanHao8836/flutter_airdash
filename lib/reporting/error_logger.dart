import 'package:flutter/foundation.dart';

import '../helpers.dart';
import 'logger.dart';

class ErrorLogger {
  static void logError(LogError error) {
    _logError(error, null).catchError(_onError);
  }

  static void logStackError(String type, dynamic error, StackTrace stack,
      [int? errorCount]) {
    _logError(LogError(type, error, stack, null), errorCount)
        .catchError(_onError);
  }

  static void logSimpleError(String type,
      [Map<String, dynamic>? data, int? errorCount]) {
    _logError(LogError(type, null, null, data), errorCount)
        .catchError(_onError);
  }

  static void _onError(dynamic error) {
    print(
        'SEVERE! Caught $error error when logging sentry error, but not posted');
  }

  static Map<String, int> loggedCount = {};

  static Future<void> _logError(LogError error, int? errorCount) async {
    print('LOG_ERROR: ${error.type} ${error.error}');
    if (errorCount != null) {
      var current = loggedCount[error.type] ?? 0;
      // Ignore all these errors for now
      if (current >= errorCount || true) {
        logger(
            'LOG: Error count reached, ignoring error of type ${error.type}');
        return;
      }
      //loggedCount[error.type] = current + 1;
    }
    if (error.error != null) {
      var details =
          FlutterErrorDetails(exception: error.error!, stack: error.stack);
      FlutterError.presentError(details);
    }
  }
}
