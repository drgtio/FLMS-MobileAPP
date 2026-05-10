import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class NotificationPreferenceStorage {
  static const _key = 'allow_speed_limit_notifications';

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  /// Reads the persisted "allow speed limit notifications" preference.
  /// Returns true when the key is unset — speed limit alerts are opt-out.
  Future<bool> getAllowNotifications() async {
    final raw = await _storage.read(key: _key);
    if (raw == null) return true;
    return raw == 'true';
  }

  Future<void> setAllowNotifications(bool value) {
    return _storage.write(key: _key, value: value.toString());
  }
}
