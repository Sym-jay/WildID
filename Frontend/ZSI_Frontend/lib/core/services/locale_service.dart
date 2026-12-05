import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// The language the user picked in Profile; null follows the phone.
class LocaleService {
  LocaleService._();

  static const _key = 'app_language';
  static const _storage = FlutterSecureStorage();

  /// Languages offered, in their own script so anyone can find theirs.
  static const languages = <String, String>{
    'en': 'English',
    'ml': 'മലയാളം',
    'ta': 'தமிழ்',
    'hi': 'हिन्दी',
  };

  static final ValueNotifier<Locale?> locale = ValueNotifier(null);

  static Future<void> initialize() async {
    try {
      final code = await _storage.read(key: _key);
      if (code != null && languages.containsKey(code)) {
        locale.value = Locale(code);
      }
    } catch (e) {
      debugPrint('Could not read the saved language: $e');
    }
  }

  static Future<void> set(String? code) async {
    locale.value = code == null ? null : Locale(code);
    try {
      if (code == null) {
        await _storage.delete(key: _key);
      } else {
        await _storage.write(key: _key, value: code);
      }
    } catch (e) {
      debugPrint('Could not save the language: $e');
    }
  }
}
