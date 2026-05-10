import 'package:flutter_test/flutter_test.dart';
import 'package:v2x/features/notifications/domain/notification_localization.dart';

void main() {
  const data = {
    'englishTitle': 'Toyota Hilux: 92 km/h in an 80 km/h zone',
    'englishBody': 'Reduce speed',
    'arabicTitle': 'تويوتا هايلوكس: 92 كم/س في منطقة 80 كم/س',
    'arabicBody': 'خفض السرعة',
  };

  test('test_localized_title_returns_english_for_en_locale', () {
    expect(
      localizedNotificationTitle(data, localeName: 'en_US'),
      'Toyota Hilux: 92 km/h in an 80 km/h zone',
    );
  });

  test('test_localized_title_returns_arabic_for_ar_locale', () {
    expect(
      localizedNotificationTitle(data, localeName: 'ar_SA'),
      'تويوتا هايلوكس: 92 كم/س في منطقة 80 كم/س',
    );
  });

  test('test_localized_body_returns_arabic_for_ar_locale', () {
    expect(
      localizedNotificationBody(data, localeName: 'ar'),
      'خفض السرعة',
    );
  });

  test('test_localized_title_falls_back_to_english_when_arabic_missing', () {
    const partial = {
      'englishTitle': 'Speed exceeded',
      'englishBody': 'Slow down',
    };
    expect(
      localizedNotificationTitle(partial, localeName: 'ar_SA'),
      'Speed exceeded',
    );
  });

  test('test_localized_title_falls_back_to_default_when_all_missing', () {
    expect(
      localizedNotificationTitle(const {}, localeName: 'en_US'),
      'Speed limit exceeded',
    );
  });
}
