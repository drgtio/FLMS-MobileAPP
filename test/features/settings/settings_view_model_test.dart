import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:v2x/features/auth/domain/models/user_entity.dart';
import 'package:v2x/features/auth/domain/usecases/user/get_user_api_use_case.dart';
import 'package:v2x/features/notifications/domain/usecases/register_device_use_case.dart';
import 'package:v2x/features/settings/data/notification_preference_storage.dart';
import 'package:v2x/features/settings/presentation/settings_view_model.dart';

class _MockRegisterDeviceUseCase extends Mock implements RegisterDeviceUseCase {}

class _MockGetUserApiUseCase extends Mock implements GetUserApiUseCase {}

class _MockPrefStorage extends Mock implements NotificationPreferenceStorage {}

void main() {
  late _MockRegisterDeviceUseCase registerDevice;
  late _MockGetUserApiUseCase getUser;
  late _MockPrefStorage storage;
  late SettingsViewModel viewModel;

  setUp(() {
    registerDevice = _MockRegisterDeviceUseCase();
    getUser = _MockGetUserApiUseCase();
    storage = _MockPrefStorage();
    viewModel = SettingsViewModel(
      registerDevice: registerDevice,
      getUser: getUser,
      storage: storage,
      tokenProvider: () async => 'fcm-token-1',
      platformProvider: () => 'Android',
    );

    when(() => registerDevice(
          registrationId: any(named: 'registrationId'),
          platform: any(named: 'platform'),
          allowNotifications: any(named: 'allowNotifications'),
        )).thenAnswer((_) async {});
    when(() => storage.setAllowNotifications(any())).thenAnswer((_) async {});
    when(() => storage.getAllowNotifications()).thenAnswer((_) async => true);
  });

  test('toggle_off_calls_api_with_allow_notifications_false', () async {
    await viewModel.setAllowNotifications(false);

    verify(() => registerDevice(
          registrationId: 'fcm-token-1',
          platform: 'Android',
          allowNotifications: false,
        )).called(1);
    expect(viewModel.allowNotifications, isFalse);
  });

  test('toggle_on_calls_api_with_allow_notifications_true', () async {
    await viewModel.setAllowNotifications(true);

    verify(() => registerDevice(
          registrationId: 'fcm-token-1',
          platform: 'Android',
          allowNotifications: true,
        )).called(1);
    expect(viewModel.allowNotifications, isTrue);
  });

  test('setting_persists_after_app_restart', () async {
    await viewModel.setAllowNotifications(false);
    verify(() => storage.setAllowNotifications(false)).called(1);

    when(() => storage.getAllowNotifications()).thenAnswer((_) async => false);
    when(() => getUser()).thenAnswer((_) async => null);

    final restarted = SettingsViewModel(
      registerDevice: registerDevice,
      getUser: getUser,
      storage: storage,
      tokenProvider: () async => 'fcm-token-1',
      platformProvider: () => 'Android',
    );
    await restarted.load();

    expect(restarted.allowNotifications, isFalse);
  });

  test('settings_screen_reflects_current_server_state', () async {
    when(() => storage.getAllowNotifications()).thenAnswer((_) async => true);
    when(() => getUser()).thenAnswer(
      (_) async => UserEntity(allowNotifications: false),
    );

    await viewModel.load();

    expect(viewModel.allowNotifications, isFalse,
        reason: 'Server state must take precedence over stale local value');
    verify(() => storage.setAllowNotifications(false)).called(1);
  });

  test('api_failure_does_not_crash_toggle_ui', () async {
    when(() => registerDevice(
          registrationId: any(named: 'registrationId'),
          platform: any(named: 'platform'),
          allowNotifications: any(named: 'allowNotifications'),
        )).thenThrow(Exception('network down'));

    await viewModel.setAllowNotifications(false);

    expect(viewModel.allowNotifications, isFalse,
        reason: 'UI keeps user choice on local optimistic update');
    expect(viewModel.lastError, isNotNull);
  });

  test('load_falls_back_to_local_when_server_fetch_fails', () async {
    when(() => storage.getAllowNotifications()).thenAnswer((_) async => false);
    when(() => getUser()).thenThrow(Exception('network down'));

    await viewModel.load();

    expect(viewModel.allowNotifications, isFalse);
    expect(viewModel.lastError, isNotNull);
  });

  test('default_is_true_when_storage_unset_and_server_silent', () async {
    when(() => storage.getAllowNotifications()).thenAnswer((_) async => true);
    when(() => getUser()).thenAnswer((_) async => UserEntity());

    await viewModel.load();

    expect(viewModel.allowNotifications, isTrue);
  });
}
