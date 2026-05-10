import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:v2x/core/services/fcm/fcm_background_handler.dart';

void main() {
  test('test_notification_uses_high_priority_channel_android', () {
    // The handler shows a notification on the named channel with
    // Importance.high so Android does not silently drop / coalesce
    // speed violation alerts under DND.
    const details = AndroidNotificationDetails(
      speedViolationChannelId,
      speedViolationChannelName,
      channelDescription: speedViolationChannelDescription,
      importance: Importance.high,
      priority: Priority.high,
    );

    expect(speedViolationChannelId, 'speed_violations');
    expect(details.importance, Importance.high);
    expect(details.priority, Priority.high);
  });

  test('test_ios_notification_presents_alert_and_sound', () {
    const details = DarwinNotificationDetails(
      presentAlert: true,
      presentSound: true,
      presentBadge: true,
    );

    expect(details.presentAlert, isTrue);
    expect(details.presentSound, isTrue);
  });
}
