import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:v2x/core/di/service_locator.dart';
import 'package:v2x/core/services/fcm/fcm_token_service.dart';
import 'package:v2x/features/auth/domain/usecases/user/get_user_api_use_case.dart';
import 'package:v2x/features/notifications/domain/usecases/register_device_use_case.dart';
import 'package:v2x/features/settings/data/notification_preference_storage.dart';
import 'package:v2x/features/settings/presentation/settings_view_model.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<SettingsViewModel>(
      create: (_) {
        final fcm = getIt<FcmTokenService>();
        final vm = SettingsViewModel(
          registerDevice: getIt<RegisterDeviceUseCase>(),
          getUser: getIt<GetUserApiUseCase>(),
          storage: getIt<NotificationPreferenceStorage>(),
          tokenProvider: () async =>
              fcm.currentToken ?? await FirebaseMessaging.instance.getToken(),
          platformProvider: () => fcm.currentPlatform,
        );
        vm.load();
        return vm;
      },
      child: const _SettingsView(),
    );
  }
}

class _SettingsView extends StatelessWidget {
  const _SettingsView();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SettingsViewModel>();

    return Scaffold(
      appBar: AppBar(title: Text('settings'.tr())),
      body: ListView(
        children: [
          SwitchListTile(
            title: Text('speed_limit_alerts'.tr()),
            subtitle: Text('speed_limit_alerts_subtitle'.tr()),
            value: vm.allowNotifications,
            onChanged: vm.busy
                ? null
                : (next) => context
                    .read<SettingsViewModel>()
                    .setAllowNotifications(next),
          ),
          if (vm.lastError != null)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              child: Text(
                'preference_update_failed'.tr(),
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
        ],
      ),
    );
  }
}
