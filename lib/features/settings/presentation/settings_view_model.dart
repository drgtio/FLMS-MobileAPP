import 'package:flutter/foundation.dart';
import 'package:v2x/features/auth/domain/usecases/user/get_user_api_use_case.dart';
import 'package:v2x/features/notifications/domain/usecases/register_device_use_case.dart';
import 'package:v2x/features/settings/data/notification_preference_storage.dart';

typedef TokenProvider = Future<String?> Function();
typedef PlatformProvider = String Function();

class SettingsViewModel extends ChangeNotifier {
  final RegisterDeviceUseCase _registerDevice;
  final GetUserApiUseCase _getUser;
  final NotificationPreferenceStorage _storage;
  final TokenProvider _tokenProvider;
  final PlatformProvider _platformProvider;

  bool _allowNotifications = true;
  bool _busy = false;
  Object? _lastError;

  SettingsViewModel({
    required RegisterDeviceUseCase registerDevice,
    required GetUserApiUseCase getUser,
    required NotificationPreferenceStorage storage,
    required TokenProvider tokenProvider,
    required PlatformProvider platformProvider,
  })  : _registerDevice = registerDevice,
        _getUser = getUser,
        _storage = storage,
        _tokenProvider = tokenProvider,
        _platformProvider = platformProvider;

  bool get allowNotifications => _allowNotifications;
  bool get busy => _busy;
  Object? get lastError => _lastError;

  /// Loads the local preference, then reconciles with the server.
  /// On server failure, falls back to the local value and surfaces the error.
  Future<void> load() async {
    _lastError = null;
    _allowNotifications = await _storage.getAllowNotifications();
    notifyListeners();

    try {
      final user = await _getUser();
      final serverValue = user?.allowNotifications;
      if (serverValue != null && serverValue != _allowNotifications) {
        _allowNotifications = serverValue;
        await _storage.setAllowNotifications(serverValue);
        notifyListeners();
      }
    } catch (e) {
      _lastError = e;
      notifyListeners();
    }
  }

  /// Optimistically updates UI + local storage, then syncs to server.
  /// API failures surface via [lastError] without reverting the local choice —
  /// next [load] reconciles against authoritative server state.
  Future<void> setAllowNotifications(bool value) async {
    _busy = true;
    _lastError = null;
    _allowNotifications = value;
    notifyListeners();

    await _storage.setAllowNotifications(value);

    try {
      final token = await _tokenProvider();
      if (token == null || token.isEmpty) {
        _lastError = StateError('No FCM registration token available');
      } else {
        await _registerDevice(
          registrationId: token,
          platform: _platformProvider(),
          allowNotifications: value,
        );
      }
    } catch (e) {
      _lastError = e;
    } finally {
      _busy = false;
      notifyListeners();
    }
  }
}
