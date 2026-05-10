import 'package:flutter/widgets.dart';

/// Navigates to notification-related destinations.
///
/// SOLID-D: takes the navigation callback by constructor injection so
/// FCM handlers do not hard-depend on the GoRouter singleton. The
/// production wiring (`main.dart`) passes `(path) => router.go(path)`.
class NotificationNavigationService {
  final void Function(String location) _navigate;
  final void Function(VoidCallback) _scheduleFrame;

  NotificationNavigationService(
    this._navigate, {
    void Function(VoidCallback)? scheduleFrame,
  }) : _scheduleFrame =
            scheduleFrame ?? _defaultScheduleFrame;

  static void _defaultScheduleFrame(VoidCallback cb) {
    WidgetsBinding.instance.addPostFrameCallback((_) => cb());
  }

  /// Build the deep-link path for a violation detail screen.
  static String violationDetailPath(String violationId) =>
      '/violations/$violationId';

  /// Deep-link to the speed violation detail screen.
  ///
  /// Falls back to no-op when [violationId] is empty so a malformed
  /// payload never crashes a tap-handler running mid-isolate-handoff.
  void goToViolation(String violationId) {
    if (violationId.isEmpty) return;
    _scheduleFrame(() => _navigate(violationDetailPath(violationId)));
  }
}
