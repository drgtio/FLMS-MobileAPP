import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:injectable/injectable.dart';
import 'package:v2x/core/di/service_locator.dart';
import 'package:v2x/core/services/notifications/notification_navigation_service.dart';
import 'package:v2x/core/storage/secure_storage_user.dart';
import 'package:v2x/features/notifications/data/local/notification_local_repository.dart';
import 'package:v2x/features/notifications/domain/models/speed_violation_payload.dart';
import 'package:v2x/features/notifications/domain/usecases/register_device_use_case.dart';

@lazySingleton
class FcmTokenService {
  final SecureStorageService _storage;
  final NotificationLocalRepository _localRepo = NotificationLocalRepository();
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  String? _pendingToken;

  final ValueNotifier<SpeedViolationPayload?> incomingNotification =
      ValueNotifier(null);
  final ValueNotifier<int> unreadCount = ValueNotifier(0);

  FcmTokenService(this._storage);

  String? get currentToken => _pendingToken;
  String get currentPlatform => Platform.isAndroid ? 'Android' : 'IOS';

  Future<void> init() async {
    await _createAndroidChannel();
    await _localNotifications.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
      ),
      onDidReceiveNotificationResponse: (response) =>
          _navigateToViolation(response.payload),
    );

    await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    // iOS: show notifications even when the app is in the foreground.
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    FirebaseMessaging.instance.onTokenRefresh.listen((newToken) {
      _pendingToken = newToken;
      _tryRegisterToken(newToken);
    });

    if (Platform.isIOS) {
      // APNs token arrives asynchronously; only request FCM token once it's set.
      // onTokenRefresh will fire automatically when APNs becomes available.
      String? apns;
      for (var i = 0; i < 10 && apns == null; i++) {
        apns = await FirebaseMessaging.instance.getAPNSToken();
        if (apns == null) await Future.delayed(const Duration(seconds: 1));
      }
      if (apns == null) return;
    }

    _pendingToken = await FirebaseMessaging.instance.getToken();

    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationTap);

    _handleInitialMessage();
    _refreshUnreadCount();
  }

  Future<void> registerAfterLogin() async {
    final token = _pendingToken;
    if (token == null || token.isEmpty) return;
    await _tryRegisterToken(token);
  }

  Future<void> _tryRegisterToken(String token) async {
    final user = await _storage.getUser();
    if (user?.token == null) return;

    await attemptRegistration(
      useCase: getIt<RegisterDeviceUseCase>(),
      token: token,
      platform: Platform.isAndroid ? 'Android' : 'IOS',
    );
  }

  // Bounded retry with exponential backoff. Public for tests.
  // Returns true on success, false after exhausting maxAttempts.
  @visibleForTesting
  static Future<bool> attemptRegistration({
    required RegisterDeviceUseCase useCase,
    required String token,
    required String platform,
    int maxAttempts = 5,
    Duration baseDelay = const Duration(seconds: 5),
    Future<void> Function(Duration) wait = _defaultWait,
  }) async {
    for (var attempt = 1; attempt <= maxAttempts; attempt++) {
      try {
        await useCase(registrationId: token, platform: platform);
        debugPrint('[FCM] Token registered successfully');
        return true;
      } catch (e) {
        if (attempt == maxAttempts) {
          debugPrint('[FCM] Token registration failed after $maxAttempts attempts: $e');
          return false;
        }
        // Exponential backoff: 5s, 10s, 20s, 40s
        final delay = baseDelay * (1 << (attempt - 1));
        debugPrint('[FCM] Attempt $attempt failed: $e — retrying in ${delay.inSeconds}s');
        await wait(delay);
      }
    }
    return false;
  }

  static Future<void> _defaultWait(Duration d) => Future.delayed(d);

  void _handleForegroundMessage(RemoteMessage message) {
    if (message.data['type'] != 'speed_limit_exceeded') return;
    final payload = SpeedViolationPayload.tryParse(message.data);
    if (payload == null) return;
    incomingNotification.value = payload;
    _localRepo.save(payload).then((_) => _refreshUnreadCount());
    Future.delayed(const Duration(seconds: 5), () {
      if (incomingNotification.value == payload) {
        incomingNotification.value = null;
      }
    });
  }

  Future<void> _refreshUnreadCount() async {
    unreadCount.value = await _localRepo.unreadCount();
  }

  Future<void> refreshUnreadCount() => _refreshUnreadCount();

  void _handleNotificationTap(RemoteMessage message) {
    if (message.data['type'] != 'speed_limit_exceeded') return;
    _navigateToViolation(message.data['violationId'] as String?);
  }

  void _navigateToViolation(String? violationId) {
    if (violationId == null || violationId.isEmpty) return;
    getIt<NotificationNavigationService>().goToViolation(violationId);
  }

  Future<void> _handleInitialMessage() async {
    final message = await FirebaseMessaging.instance.getInitialMessage();
    if (message == null) return;
    if (message.data['type'] != 'speed_limit_exceeded') return;
    _navigateToViolation(message.data['violationId'] as String?);
  }

  Future<void> _createAndroidChannel() async {
    if (!Platform.isAndroid) return;
    const channel = AndroidNotificationChannel(
      'speed_violations',
      'Speed Violations',
      description: 'Speed limit violation alerts',
      importance: Importance.high,
    );
    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);
  }
}
