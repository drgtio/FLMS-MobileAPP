import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:v2x/core/services/fcm/fcm_token_service.dart';
import 'package:v2x/core/storage/secure_storage_user.dart';
import 'package:v2x/features/notifications/domain/models/speed_violation_payload.dart';
import 'package:v2x/features/notifications/presentation/notification_overlay/speed_violation_banner.dart';

class _MockSecureStorage extends Mock implements SecureStorageService {}

const _payload = SpeedViolationPayload(
  eventId: 'e1',
  violationId: 'v1',
  vehicleId: 7,
  vehicleName: 'Toyota Hilux',
  latitude: 24.0,
  longitude: 46.0,
  speedKmH: 92,
  limitKmH: 80,
  provider: 'cloud_run',
  roadRef: null,
  englishTitle: 'Toyota Hilux: 92 km/h in an 80 km/h zone',
  englishBody: 'Reduce speed',
  arabicTitle: 'تويوتا هايلوكس: 92 كم/س في منطقة 80 كم/س',
  arabicBody: 'خفض السرعة',
);

Widget _wrap(Widget child, {Locale locale = const Locale('en')}) {
  return MaterialApp(
    locale: locale,
    supportedLocales: const [Locale('en'), Locale('ar')],
    localizationsDelegates: const [
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    home: Stack(children: [const SizedBox.expand(), child]),
  );
}

void main() {
  late FcmTokenService service;

  setUp(() async {
    await GetIt.instance.reset();
    service = FcmTokenService(_MockSecureStorage());
    GetIt.instance.registerSingleton<FcmTokenService>(service);
  });

  testWidgets('test_banner_hidden_when_no_payload', (tester) async {
    await tester.pumpWidget(_wrap(const SpeedViolationBanner()));
    expect(find.byIcon(Icons.speed), findsNothing);
  });

  testWidgets('test_banner_shows_english_text_when_locale_english',
      (tester) async {
    service.incomingNotification.value = _payload;
    await tester.pumpWidget(_wrap(const SpeedViolationBanner()));
    expect(find.text('Toyota Hilux: 92 km/h in an 80 km/h zone'),
        findsOneWidget);
    expect(find.text('Reduce speed'), findsOneWidget);
  });

  testWidgets('test_banner_shows_arabic_text_when_locale_arabic',
      (tester) async {
    service.incomingNotification.value = _payload;
    await tester
        .pumpWidget(_wrap(const SpeedViolationBanner(), locale: const Locale('ar')));
    expect(find.text('تويوتا هايلوكس: 92 كم/س في منطقة 80 كم/س'),
        findsOneWidget);
    expect(find.text('خفض السرعة'), findsOneWidget);
  });

  testWidgets('test_banner_close_button_clears_payload', (tester) async {
    service.incomingNotification.value = _payload;
    await tester.pumpWidget(_wrap(const SpeedViolationBanner()));
    await tester.tap(find.byIcon(Icons.close));
    await tester.pump();
    expect(service.incomingNotification.value, isNull);
    expect(find.byIcon(Icons.speed), findsNothing);
  });
}
