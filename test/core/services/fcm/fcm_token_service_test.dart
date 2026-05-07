import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:v2x/core/services/fcm/fcm_token_service.dart';
import 'package:v2x/features/notifications/domain/usecases/register_device_use_case.dart';

class _MockRegisterDeviceUseCase extends Mock implements RegisterDeviceUseCase {}

void main() {
  group('FcmTokenService.attemptRegistration', () {
    late _MockRegisterDeviceUseCase useCase;
    late List<Duration> waitedDurations;

    Future<void> recordingWait(Duration d) async {
      waitedDurations.add(d);
    }

    setUp(() {
      useCase = _MockRegisterDeviceUseCase();
      waitedDurations = [];
    });

    test('returns true and calls use case once on first-attempt success', () async {
      when(() => useCase(
            registrationId: any(named: 'registrationId'),
            platform: any(named: 'platform'),
          )).thenAnswer((_) async {});

      final result = await FcmTokenService.attemptRegistration(
        useCase: useCase,
        token: 'tok-1',
        platform: 'Android',
        wait: recordingWait,
      );

      expect(result, isTrue);
      verify(() => useCase(registrationId: 'tok-1', platform: 'Android')).called(1);
      expect(waitedDurations, isEmpty);
    });

    test('retries up to maxAttempts times then returns false on persistent failure', () async {
      when(() => useCase(
            registrationId: any(named: 'registrationId'),
            platform: any(named: 'platform'),
          )).thenThrow(Exception('boom'));

      final result = await FcmTokenService.attemptRegistration(
        useCase: useCase,
        token: 'tok-2',
        platform: 'IOS',
        maxAttempts: 5,
        wait: recordingWait,
      );

      expect(result, isFalse);
      verify(() => useCase(registrationId: 'tok-2', platform: 'IOS')).called(5);
      // 4 waits between 5 attempts (none after the final attempt)
      expect(waitedDurations.length, 4);
    });

    test('does not loop infinitely — stops at maxAttempts', () async {
      var calls = 0;
      when(() => useCase(
            registrationId: any(named: 'registrationId'),
            platform: any(named: 'platform'),
          )).thenAnswer((_) async {
        calls++;
        throw Exception('persistent failure');
      });

      await FcmTokenService.attemptRegistration(
        useCase: useCase,
        token: 'tok-3',
        platform: 'Android',
        maxAttempts: 3,
        wait: recordingWait,
      );

      expect(calls, 3, reason: 'Must not exceed maxAttempts even on persistent errors');
    });

    test('uses exponential backoff between retries', () async {
      when(() => useCase(
            registrationId: any(named: 'registrationId'),
            platform: any(named: 'platform'),
          )).thenThrow(Exception('boom'));

      await FcmTokenService.attemptRegistration(
        useCase: useCase,
        token: 'tok-4',
        platform: 'Android',
        maxAttempts: 4,
        baseDelay: const Duration(seconds: 5),
        wait: recordingWait,
      );

      expect(
        waitedDurations,
        [
          const Duration(seconds: 5),
          const Duration(seconds: 10),
          const Duration(seconds: 20),
        ],
      );
    });

    test('succeeds on retry after a transient failure', () async {
      var callCount = 0;
      when(() => useCase(
            registrationId: any(named: 'registrationId'),
            platform: any(named: 'platform'),
          )).thenAnswer((_) async {
        callCount++;
        if (callCount < 3) throw Exception('transient');
      });

      final result = await FcmTokenService.attemptRegistration(
        useCase: useCase,
        token: 'tok-5',
        platform: 'Android',
        maxAttempts: 5,
        wait: recordingWait,
      );

      expect(result, isTrue);
      expect(callCount, 3);
      expect(waitedDurations.length, 2);
    });

    test('passes platform string through unchanged', () async {
      when(() => useCase(
            registrationId: any(named: 'registrationId'),
            platform: any(named: 'platform'),
          )).thenAnswer((_) async {});

      await FcmTokenService.attemptRegistration(
        useCase: useCase,
        token: 'tok-6',
        platform: 'IOS',
        wait: recordingWait,
      );

      verify(() => useCase(registrationId: 'tok-6', platform: 'IOS')).called(1);
    });
  });
}
