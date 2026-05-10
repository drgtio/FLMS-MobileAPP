import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:v2x/core/services/notifications/notification_navigation_service.dart';

void main() {
  group('NotificationNavigationService', () {
    test('test_violation_detail_path_helper_builds_correct_route', () {
      expect(
        NotificationNavigationService.violationDetailPath('abc-123'),
        '/violations/abc-123',
      );
    });

    test('test_go_to_violation_navigates_to_violation_detail_path', () {
      String? captured;
      final service = NotificationNavigationService(
        (path) => captured = path,
        scheduleFrame: (cb) => cb(),
      );

      service.goToViolation('v-77');

      expect(captured, '/violations/v-77');
    });

    test('test_go_to_violation_noop_when_id_empty', () {
      var called = false;
      final service = NotificationNavigationService(
        (_) => called = true,
        scheduleFrame: (cb) => cb(),
      );

      service.goToViolation('');

      expect(called, isFalse);
    });

    test('test_go_to_violation_defers_navigation_to_post_frame', () {
      final calls = <String>[];
      VoidCallback? scheduled;
      final service = NotificationNavigationService(
        (path) => calls.add(path),
        scheduleFrame: (cb) => scheduled = cb,
      );

      service.goToViolation('v-1');
      expect(calls, isEmpty,
          reason: 'navigation should be deferred until frame callback fires');

      scheduled!();
      expect(calls, ['/violations/v-1']);
    });
  });
}
