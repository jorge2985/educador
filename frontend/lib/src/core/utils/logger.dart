import 'package:flutter/foundation.dart';

class Logger {
  static const bool _isDebug = kDebugMode;

  static void init() {
    if (_isDebug) {
      debugPrint('Logger inicializado - Modo Debug');
    }
  }

  static void debug(String message, [dynamic data]) {
    if (_isDebug) {
      final timestamp = DateTime.now().toIso8601String();
      final dataStr = data != null ? ' | Data: $data' : '';
      debugPrint('[$timestamp] DEBUG: $message$dataStr');
    }
  }

  static void info(String message) {
    final timestamp = DateTime.now().toIso8601String();
    debugPrint('[$timestamp] INFO: $message');
  }

  static void warning(String message, [dynamic error]) {
    final timestamp = DateTime.now().toIso8601String();
    final errorStr = error != null ? ' | Error: $error' : '';
    debugPrint('[$timestamp] WARNING: $message$errorStr');
  }

  static void error(String message, [dynamic error, StackTrace? stackTrace]) {
    final timestamp = DateTime.now().toIso8601String();
    final errorStr = error != null ? ' | Error: $error' : '';
    final stackStr = stackTrace != null ? ' | Stack: $stackTrace' : '';
    
    debugPrint('[$timestamp] ERROR: $message$errorStr$stackStr');
    
    // Aquí podrías enviar el error a un servicio de monitoreo
    // Ej: Sentry, Crashlytics, etc.
  }

  static void apiCall(String method, String url, [int? statusCode, dynamic data]) {
    if (_isDebug) {
      final timestamp = DateTime.now().toIso8601String();
      final statusStr = statusCode != null ? ' ($statusCode)' : '';
      final dataStr = data != null ? ' | Response: $data' : '';
      debugPrint('[$timestamp] API: $method $url$statusStr$dataStr');
    }
  }

  static void performance(String operation, Duration duration) {
    if (_isDebug) {
      final timestamp = DateTime.now().toIso8601String();
      debugPrint('[$timestamp] PERF: $operation - ${duration.inMilliseconds}ms');
    }
  }
}