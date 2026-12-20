import 'dart:io';
import 'package:flutter/foundation.dart';

class ApiConfig {

  static const String _customUrl = String.fromEnvironment('API_BASE_URL');

  static String get baseUrl {
    if (_customUrl.isNotEmpty) return _customUrl;

    if (kIsWeb) {
      return 'http://127.0.0.1:8000/api/v1';
    }

    if (Platform.isIOS || Platform.isMacOS || Platform.isWindows) {
      return 'http://127.0.0.1:8000/api/v1';
    }

    // Android:
    // USB Debugging (adb reverse)
    // Standard Android Emulator
    return 'http://127.0.0.1:8000/api/v1';
  }
}