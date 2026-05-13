import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:v2x/core/di/service_locator.dart';
import 'package:v2x/features/auth/presentation/login/login_screen.dart';
import 'package:v2x/features/auth/presentation/login/login_view_model.dart';
import 'package:v2x/features/auth/presentation/register/register_screen.dart';
import 'package:v2x/features/auth/presentation/register/register_view_model.dart';
import 'package:v2x/features/home/presentation/home_screen.dart';
import 'package:v2x/features/home/presentation/home_view_model.dart';
import 'package:v2x/features/main/presentation/main_screen.dart';
import 'package:v2x/features/main/presentation/main_view_model.dart';
import 'package:v2x/features/splash/splash_screen.dart';
import 'package:v2x/features/drivers/domain/utils/constant_drivers.dart';
import 'package:v2x/features/drivers/data/remote/response/remote_driver_model.dart';
import 'package:v2x/features/drivers/presentation/adddriver/add_driver_screen.dart';
import 'package:v2x/features/drivers/presentation/adddriver/add_driver_view_model.dart';
import 'package:v2x/features/drivers/presentation/drivers_list_screen.dart';
import 'package:v2x/features/drivers/presentation/drivers_list_view_model.dart';
import 'package:v2x/features/vehicles/data/remote/response/remote_vehicle_model.dart';
import 'package:v2x/features/vehicles/domain/utils/constant_vehicles.dart';
import 'package:v2x/features/vehicles/presentation/addeditvehicle/add_edit_vehicle_screen.dart';
import 'package:v2x/features/vehicles/presentation/addeditvehicle/add_edit_vehicle_view_model.dart';
import 'package:v2x/features/vehicles/presentation/assignment/assign_vehicle_screen.dart';
import 'package:v2x/features/vehicles/presentation/assignment/assign_vehicle_view_model.dart';
import 'package:v2x/features/vehicles/presentation/lookup/lookup_list_screen.dart';
import 'package:v2x/features/vehicles/presentation/lookup/lookup_list_viewmodel.dart';
import 'package:v2x/features/vehicles/presentation/controller/vehicle_controller_screen.dart';
import 'package:v2x/features/vehicles/presentation/controller/vehicle_controller_view_model.dart';
import 'package:v2x/features/notifications/presentation/notifications_screen.dart';
import 'package:v2x/features/settings/presentation/settings_screen.dart';
import 'package:v2x/features/vehicles/presentation/vehicles_list_screen.dart';
import 'package:v2x/features/vehicles/presentation/vehicles_list_view_model.dart';
import 'package:v2x/features/speed_violations/data/remote/response/remote_violation_model.dart';
import 'package:v2x/features/speed_violations/presentation/violation_detail_screen.dart';
import 'package:v2x/features/speed_violations/presentation/violation_detail_view_model.dart';
import 'package:v2x/features/speed_violations/presentation/violations_list_screen.dart';
import 'package:v2x/features/speed_violations/presentation/violations_list_view_model.dart';
import 'package:v2x/main.dart';

final GoRouter router = GoRouter(
  initialLocation: AppRoutes.splash,
  navigatorKey: navigatorKey,
  routes: [
    ShellRoute(
      navigatorKey: GlobalKey<NavigatorState>(),
      builder:
          (context, state, child) => ChangeNotifierProvider<MainViewModel>(
            create: (_) => getIt<MainViewModel>(),
            child: MainScreen(child: child),
          ),
      routes: [
        GoRoute(
          path: AppRoutes.home,
          name: 'home',
          builder: (context, state) {
            return ChangeNotifierProvider<HomeViewModel>(
              create: (_) => getIt<HomeViewModel>(),
              child: const HomeScreen(),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.vehicles,
          name: 'vehicles',
          builder: (context, state) {
            return ChangeNotifierProvider<VehiclesListViewModel>(
              create: (_) => getIt<VehiclesListViewModel>(),
              child: const VehiclesListScreen(),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.drivers,
          name: 'drivers',
          builder: (context, state) {
            return ChangeNotifierProvider<DriversListViewModel>(
              create: (_) => getIt<DriversListViewModel>(),
              child: const DriversListScreen(),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.more,
          name: 'more',
          builder:
              (context, state) => ChangeNotifierProvider<HomeViewModel>(
                create: (_) => getIt<HomeViewModel>(),
                child: const HomeScreen(),
              ),
        ),
        GoRoute(
          path: AppRoutes.violationsList,
          name: 'violationsList',
          builder: (context, state) {
            return ChangeNotifierProvider<ViolationsListViewModel>(
              create: (_) => getIt<ViolationsListViewModel>(),
              child: const ViolationsListScreen(),
            );
          },
        ),
      ],
    ),
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppRoutes.login,
      builder:
          (context, state) => ChangeNotifierProvider<LoginViewModel>(
            create: (_) => getIt<LoginViewModel>(),
            child: const LoginScreen(),
          ),
    ),
    GoRoute(
      path: AppRoutes.register,
      builder: (context, state) {
        return ChangeNotifierProvider<RegisterViewModel>(
          create: (_) => getIt<RegisterViewModel>(),
          child: RegisterScreen(),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.lookupList,
      builder: (context, state) {
        final data = state.extra as Map<String, dynamic>?;
        final selectedValue = data?[ConstantVehicles.selectedValue] as int?;
        final onItemSelected =
            data?[ConstantVehicles.onItemSelected] as Function(Maker)?;

        return ChangeNotifierProvider<LookupListViewModel>(
          create: (_) => getIt<LookupListViewModel>(),
          child: LookupListScreen(
            title: 'select_vehicle_maker'.tr(),
            selectedValue: selectedValue,
            onItemSelected: onItemSelected ?? (_) {},
          ),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.addDriver,
      builder: (context, state) {
        final data = state.extra as Map<String, dynamic>?;
        final onRefresh = data?[ConstantDrivers.onRefresh] as Function();
        final selectedDriver =
            data?[ConstantDrivers.selectedDriver] as RemoteDriverModel?;

        return ChangeNotifierProvider<AddDriverViewModel>(
          create: (_) => getIt<AddDriverViewModel>(),
          child: AddDriverScreen(
            onRefresh: onRefresh,
            selectedDriver: selectedDriver,
          ),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.addVehicle,
      builder: (context, state) {
        final data = state.extra as Map<String, dynamic>?;
        final selectedVehicle =
            data?[ConstantVehicles.selectedVehicle] as RemoteVehicleModel?;
        final onRefresh = data?[ConstantVehicles.onRefresh] as Function();
        return ChangeNotifierProvider<AddEditVehicleViewModel>(
          create: (_) => getIt<AddEditVehicleViewModel>(),
          child: AddEditVehicleScreen(
            selectedVehicle: selectedVehicle,
            onRefresh: onRefresh,
          ),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.assignVehicle,
      builder: (context, state) {
        final data = state.extra as Map<String, dynamic>?;
        final selectedVehicle =
            data?[ConstantVehicles.selectedVehicle] as RemoteVehicleModel?;
        final onRefresh = data?[ConstantVehicles.onRefresh] as Function()?;

        if (selectedVehicle == null || onRefresh == null) {
          return const SizedBox.shrink();
        }

        return ChangeNotifierProvider<AssignVehicleViewModel>(
          create: (_) => getIt<AssignVehicleViewModel>(),
          child: AssignVehicleScreen(
            selectedVehicle: selectedVehicle,
            onRefresh: onRefresh,
          ),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.notifications,
      builder: (context, state) => const NotificationsScreen(),
    ),
    GoRoute(
      path: AppRoutes.settings,
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      path: '${AppRoutes.violations}/:violationId',
      name: 'violationDetail',
      builder: (context, state) {
        final id = state.pathParameters['violationId'] ?? '';
        // extras are present when navigating from the history list; null on cold deep-link
        final violation = state.extra as RemoteViolationModel?;
        return ChangeNotifierProvider<ViolationDetailViewModel>(
          create: (_) => getIt<ViolationDetailViewModel>(),
          child: ViolationDetailScreen(
            violationId: id,
            violation: violation,
          ),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.vehicleController,
      builder: (context, state) {
        final data = state.extra as Map<String, dynamic>?;
        final selectedVehicle =
            data?[ConstantVehicles.selectedVehicle] as RemoteVehicleModel?;
        final onRefresh = data?[ConstantVehicles.onRefresh] as Function()?;

        if (selectedVehicle == null) {
          return const SizedBox.shrink();
        }

        return ChangeNotifierProvider<VehicleControllerViewModel>(
          create: (_) => getIt<VehicleControllerViewModel>(),
          child: VehicleControllerScreen(
            selectedVehicle: selectedVehicle,
            onRefresh: onRefresh,
          ),
        );
      },
    ),
  ],
);

class AppRoutes {
  static const splash = '/lib/features/splash/presentation';
  static const login = '/lib/features/auth/presentation/login';
  static const register = '/lib/features/auth/presentation/register';
  static const home = '/lib/features/home/presentation';
  static const more = '/lib/features/more/presentation';
  static const vehicles = '/lib/features/vehicles/presentation';
  static const addVehicle = '/lib/features/vehicles/presentation/addeditvehicle';
  static const assignVehicle = '/lib/features/vehicles/presentation/assignment';
  static const drivers = '/lib/features/drivers/presentation';
  static const addDriver = '/lib/features/drivers/presentation/adddriver';
  static const static = '/lib/features/more/presentation/static';
  static const lookupList = '/lib/features/vehicles/presentation/lookup';
  static const vehicleController =
      '/lib/features/vehicles/presentation/controller';
  static const contactUs = '/lib/features/more/presentation/contactus';
  static const notifications = '/notifications';
  static const settings = '/settings';
  static const violations = '/violations';
  static const violationsList = '/violations-list';
}

