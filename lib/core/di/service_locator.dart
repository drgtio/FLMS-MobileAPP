import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:v2x/core/navigation/navigation_router.dart';
import 'package:v2x/core/services/notifications/notification_navigation_service.dart';
import 'service_locator.config.dart';

final getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async {
  getIt.init();
  if (!getIt.isRegistered<NotificationNavigationService>()) {
    getIt.registerLazySingleton<NotificationNavigationService>(
      () => NotificationNavigationService((path) => router.go(path)),
    );
  }
}
