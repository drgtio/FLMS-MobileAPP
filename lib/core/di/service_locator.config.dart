// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i3;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i4;
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i2;
import 'package:v2x/core/network/network_module.dart' as _i66;
import 'package:v2x/core/services/fcm/fcm_token_service.dart' as _i34;
import 'package:v2x/core/storage/secure_storage_user.dart' as _i14;
import 'package:v2x/core/storage/storage_module.dart' as _i67;
import 'package:v2x/core/utils/media_picker_helper.dart' as _i6;
import 'package:v2x/features/auth/data/di/auth_data_source_module.dart' as _i68;
import 'package:v2x/features/auth/data/remote/remote_auth_data_source.dart'
    as _i8;
import 'package:v2x/features/auth/data/repository/auth_repository_impl.dart'
    as _i27;
import 'package:v2x/features/auth/domain/repository/auth_repository.dart'
    as _i26;
import 'package:v2x/features/auth/domain/usecases/login/login_api_use_case.dart'
    as _i44;
import 'package:v2x/features/auth/domain/usecases/login/validate_login_use_case.dart'
    as _i17;
import 'package:v2x/features/auth/domain/usecases/register/register_api_use_case.dart'
    as _i49;
import 'package:v2x/features/auth/domain/usecases/register/validate_register_use_case.dart'
    as _i18;
import 'package:v2x/features/auth/domain/usecases/user/get_user_api_use_case.dart'
    as _i38;
import 'package:v2x/features/auth/presentation/login/login_view_model.dart'
    as _i45;
import 'package:v2x/features/auth/presentation/register/register_view_model.dart'
    as _i51;
import 'package:v2x/features/drivers/data/di/drivers_data_source_module.dart'
    as _i69;
import 'package:v2x/features/drivers/data/remote/remote_drivers_data_source.dart'
    as _i9;
import 'package:v2x/features/drivers/data/repository/drivers_repository_impl.dart'
    as _i32;
import 'package:v2x/features/drivers/domain/repository/drivers_repository.dart'
    as _i31;
import 'package:v2x/features/drivers/domain/usecases/add_driver_use_case.dart'
    as _i58;
import 'package:v2x/features/drivers/domain/usecases/get_drivers_use_case.dart'
    as _i37;
import 'package:v2x/features/drivers/domain/usecases/update_driver_use_case.dart'
    as _i54;
import 'package:v2x/features/drivers/domain/usecases/validate_add_driver_use_case.dart'
    as _i15;
import 'package:v2x/features/drivers/presentation/adddriver/add_driver_view_model.dart'
    as _i59;
import 'package:v2x/features/drivers/presentation/drivers_list_view_model.dart'
    as _i62;
import 'package:v2x/features/home/data/di/home_data_source_module.dart' as _i70;
import 'package:v2x/features/home/data/remote/remote_home_data_source.dart'
    as _i10;
import 'package:v2x/features/home/data/repository/home_repository_impl.dart'
    as _i43;
import 'package:v2x/features/home/domain/repository/home_repository.dart'
    as _i42;
import 'package:v2x/features/home/domain/usecases/get_area_list_use_case.dart'
    as _i63;
import 'package:v2x/features/home/domain/usecases/get_vehicles_area_use_case.dart'
    as _i64;
import 'package:v2x/features/home/presentation/home_view_model.dart' as _i65;
import 'package:v2x/features/main/presentation/main_view_model.dart' as _i5;
import 'package:v2x/features/notifications/data/di/notifications_data_source_module.dart'
    as _i71;
import 'package:v2x/features/notifications/data/remote/remote_notifications_data_source.dart'
    as _i11;
import 'package:v2x/features/notifications/data/repository/notifications_repository_impl.dart'
    as _i48;
import 'package:v2x/features/notifications/domain/repository/notifications_repository.dart'
    as _i47;
import 'package:v2x/features/notifications/domain/usecases/register_device_use_case.dart'
    as _i50;
import 'package:v2x/features/settings/data/notification_preference_storage.dart'
    as _i7;
import 'package:v2x/features/speed_violations/data/di/violations_data_source_module.dart'
    as _i73;
import 'package:v2x/features/speed_violations/data/remote/remote_violations_data_source.dart'
    as _i13;
import 'package:v2x/features/speed_violations/data/repository/violations_repository_impl.dart'
    as _i22;
import 'package:v2x/features/speed_violations/domain/repository/violations_repository.dart'
    as _i21;
import 'package:v2x/features/speed_violations/domain/usecases/get_violations_use_case.dart'
    as _i41;
import 'package:v2x/features/speed_violations/presentation/violations_list_view_model.dart'
    as _i57;
import 'package:v2x/features/splash/splash_view_model.dart' as _i53;
import 'package:v2x/features/vehicles/data/di/vehicles_data_source_module.dart'
    as _i72;
import 'package:v2x/features/vehicles/data/remote/remote_vehicles_data_source.dart'
    as _i12;
import 'package:v2x/features/vehicles/data/repository/vehicles_repository_impl.dart'
    as _i20;
import 'package:v2x/features/vehicles/domain/repository/vehicles_repository.dart'
    as _i19;
import 'package:v2x/features/vehicles/domain/usecases/add_vehicle_use_case.dart'
    as _i23;
import 'package:v2x/features/vehicles/domain/usecases/assign_device_use_case.dart'
    as _i24;
import 'package:v2x/features/vehicles/domain/usecases/assign_vehicle_use_case.dart'
    as _i25;
import 'package:v2x/features/vehicles/domain/usecases/create_device_use_case.dart'
    as _i28;
import 'package:v2x/features/vehicles/domain/usecases/delete_device_use_case.dart'
    as _i29;
import 'package:v2x/features/vehicles/domain/usecases/delete_vehicle_use_case.dart'
    as _i30;
import 'package:v2x/features/vehicles/domain/usecases/edit_vehicle_use_case.dart'
    as _i33;
import 'package:v2x/features/vehicles/domain/usecases/get_device_by_serial_use_case.dart'
    as _i35;
import 'package:v2x/features/vehicles/domain/usecases/get_devices_use_case.dart'
    as _i36;
import 'package:v2x/features/vehicles/domain/usecases/get_vehicle_makers_use_case.dart'
    as _i39;
import 'package:v2x/features/vehicles/domain/usecases/get_vehicles_use_case.dart'
    as _i40;
import 'package:v2x/features/vehicles/domain/usecases/relay_control_use_case.dart'
    as _i52;
import 'package:v2x/features/vehicles/domain/usecases/validate_add_vehicle_use_case.dart'
    as _i16;
import 'package:v2x/features/vehicles/presentation/addeditvehicle/add_edit_vehicle_view_model.dart'
    as _i60;
import 'package:v2x/features/vehicles/presentation/assignment/assign_vehicle_view_model.dart'
    as _i61;
import 'package:v2x/features/vehicles/presentation/controller/vehicle_controller_view_model.dart'
    as _i55;
import 'package:v2x/features/vehicles/presentation/lookup/lookup_list_viewmodel.dart'
    as _i46;
import 'package:v2x/features/vehicles/presentation/vehicles_list_view_model.dart'
    as _i56;

extension GetItInjectableX on _i1.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i1.GetIt init({
    String? environment,
    _i2.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i2.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final networkModule = _$NetworkModule();
    final storageModule = _$StorageModule();
    final authDataSourceModule = _$AuthDataSourceModule();
    final driversDataSourceModule = _$DriversDataSourceModule();
    final homeDataSourceModule = _$HomeDataSourceModule();
    final notificationsDataSourceModule = _$NotificationsDataSourceModule();
    final vehiclesDataSourceModule = _$VehiclesDataSourceModule();
    final violationsDataSourceModule = _$ViolationsDataSourceModule();
    gh.lazySingleton<_i3.Dio>(() => networkModule.dio());
    gh.lazySingleton<_i4.FlutterSecureStorage>(
        () => storageModule.secureStorage());
    gh.factory<_i5.MainViewModel>(() => _i5.MainViewModel());
    gh.lazySingleton<_i6.MediaPickerHelper>(() => _i6.MediaPickerHelper());
    gh.lazySingleton<_i7.NotificationPreferenceStorage>(
        () => _i7.NotificationPreferenceStorage());
    gh.lazySingleton<_i8.RemoteAuthDataSource>(
        () => authDataSourceModule.apiService(gh<_i3.Dio>()));
    gh.lazySingleton<_i9.RemoteDriversDataSource>(
        () => driversDataSourceModule.apiService(gh<_i3.Dio>()));
    gh.lazySingleton<_i10.RemoteHomeDataSource>(
        () => homeDataSourceModule.apiService(gh<_i3.Dio>()));
    gh.lazySingleton<_i11.RemoteNotificationsDataSource>(() =>
        notificationsDataSourceModule.notificationsDataSource(gh<_i3.Dio>()));
    gh.lazySingleton<_i12.RemoteVehiclesDataSource>(
        () => vehiclesDataSourceModule.apiService(gh<_i3.Dio>()));
    gh.lazySingleton<_i13.RemoteViolationsDataSource>(
        () => violationsDataSourceModule.violationsApiService(gh<_i3.Dio>()));
    gh.lazySingleton<_i14.SecureStorageService>(
        () => _i14.SecureStorageService());
    gh.factory<_i15.ValidateAddDriverUseCase>(
        () => _i15.ValidateAddDriverUseCase());
    gh.factory<_i16.ValidateAddVehicleUseCase>(
        () => _i16.ValidateAddVehicleUseCase());
    gh.factory<_i17.ValidateLoginUseCase>(() => _i17.ValidateLoginUseCase());
    gh.factory<_i18.ValidateRegisterUseCase>(
        () => _i18.ValidateRegisterUseCase());
    gh.factory<_i19.VehiclesRepository>(
        () => _i20.VehiclesRepositoryImpl(gh<_i12.RemoteVehiclesDataSource>()));
    gh.factory<_i21.ViolationsRepository>(() =>
        _i22.ViolationsRepositoryImpl(gh<_i13.RemoteViolationsDataSource>()));
    gh.factory<_i23.AddVehicleUseCase>(
        () => _i23.AddVehicleUseCase(gh<_i19.VehiclesRepository>()));
    gh.factory<_i24.AssignDeviceUseCase>(
        () => _i24.AssignDeviceUseCase(gh<_i19.VehiclesRepository>()));
    gh.factory<_i25.AssignVehicleUseCase>(
        () => _i25.AssignVehicleUseCase(gh<_i19.VehiclesRepository>()));
    gh.factory<_i26.AuthRepository>(
        () => _i27.AuthRepositoryImpl(gh<_i8.RemoteAuthDataSource>()));
    gh.factory<_i28.CreateDeviceUseCase>(
        () => _i28.CreateDeviceUseCase(gh<_i19.VehiclesRepository>()));
    gh.factory<_i29.DeleteDeviceUseCase>(
        () => _i29.DeleteDeviceUseCase(gh<_i19.VehiclesRepository>()));
    gh.factory<_i30.DeleteVehicleUseCase>(
        () => _i30.DeleteVehicleUseCase(gh<_i19.VehiclesRepository>()));
    gh.factory<_i31.DriversRepository>(
        () => _i32.DriversRepositoryImpl(gh<_i9.RemoteDriversDataSource>()));
    gh.factory<_i33.EditVehicleUseCase>(
        () => _i33.EditVehicleUseCase(gh<_i19.VehiclesRepository>()));
    gh.lazySingleton<_i34.FcmTokenService>(
        () => _i34.FcmTokenService(gh<_i14.SecureStorageService>()));
    gh.factory<_i35.GetDeviceBySerialUseCase>(
        () => _i35.GetDeviceBySerialUseCase(gh<_i19.VehiclesRepository>()));
    gh.factory<_i36.GetDevicesUseCase>(
        () => _i36.GetDevicesUseCase(gh<_i19.VehiclesRepository>()));
    gh.factory<_i37.GetDriversUseCase>(
        () => _i37.GetDriversUseCase(gh<_i31.DriversRepository>()));
    gh.factory<_i38.GetUserApiUseCase>(
        () => _i38.GetUserApiUseCase(gh<_i26.AuthRepository>()));
    gh.factory<_i39.GetVehicleMakersUseCase>(
        () => _i39.GetVehicleMakersUseCase(gh<_i19.VehiclesRepository>()));
    gh.factory<_i40.GetVehiclesUseCase>(
        () => _i40.GetVehiclesUseCase(gh<_i19.VehiclesRepository>()));
    gh.factory<_i41.GetViolationsUseCase>(
        () => _i41.GetViolationsUseCase(gh<_i21.ViolationsRepository>()));
    gh.factory<_i42.HomeRepository>(
        () => _i43.HomeRepositoryImpl(gh<_i10.RemoteHomeDataSource>()));
    gh.factory<_i44.LoginApiUseCase>(
        () => _i44.LoginApiUseCase(gh<_i26.AuthRepository>()));
    gh.factory<_i45.LoginViewModel>(() => _i45.LoginViewModel(
          gh<_i17.ValidateLoginUseCase>(),
          gh<_i44.LoginApiUseCase>(),
        ));
    gh.factory<_i46.LookupListViewModel>(
        () => _i46.LookupListViewModel(gh<_i39.GetVehicleMakersUseCase>()));
    gh.factory<_i47.NotificationsRepository>(() =>
        _i48.NotificationsRepositoryImpl(
            gh<_i11.RemoteNotificationsDataSource>()));
    gh.factory<_i49.RegisterApiUseCase>(
        () => _i49.RegisterApiUseCase(gh<_i26.AuthRepository>()));
    gh.factory<_i50.RegisterDeviceUseCase>(
        () => _i50.RegisterDeviceUseCase(gh<_i47.NotificationsRepository>()));
    gh.factory<_i51.RegisterViewModel>(() => _i51.RegisterViewModel(
          gh<_i18.ValidateRegisterUseCase>(),
          gh<_i49.RegisterApiUseCase>(),
        ));
    gh.factory<_i52.RelayControlUseCase>(
        () => _i52.RelayControlUseCase(gh<_i19.VehiclesRepository>()));
    gh.factory<_i53.SplashViewModel>(
        () => _i53.SplashViewModel(gh<_i38.GetUserApiUseCase>()));
    gh.factory<_i54.UpdateDriverUseCase>(
        () => _i54.UpdateDriverUseCase(gh<_i31.DriversRepository>()));
    gh.factory<_i55.VehicleControllerViewModel>(
        () => _i55.VehicleControllerViewModel(
              gh<_i35.GetDeviceBySerialUseCase>(),
              gh<_i36.GetDevicesUseCase>(),
              gh<_i24.AssignDeviceUseCase>(),
              gh<_i28.CreateDeviceUseCase>(),
              gh<_i29.DeleteDeviceUseCase>(),
              gh<_i52.RelayControlUseCase>(),
            ));
    gh.factory<_i56.VehiclesListViewModel>(() => _i56.VehiclesListViewModel(
          gh<_i40.GetVehiclesUseCase>(),
          gh<_i30.DeleteVehicleUseCase>(),
        ));
    gh.factory<_i57.ViolationsListViewModel>(() => _i57.ViolationsListViewModel(
          gh<_i41.GetViolationsUseCase>(),
          gh<_i14.SecureStorageService>(),
        ));
    gh.factory<_i58.AddDriverUseCase>(
        () => _i58.AddDriverUseCase(gh<_i31.DriversRepository>()));
    gh.factory<_i59.AddDriverViewModel>(() => _i59.AddDriverViewModel(
          gh<_i58.AddDriverUseCase>(),
          gh<_i15.ValidateAddDriverUseCase>(),
          gh<_i54.UpdateDriverUseCase>(),
        ));
    gh.factory<_i60.AddEditVehicleViewModel>(() => _i60.AddEditVehicleViewModel(
          gh<_i23.AddVehicleUseCase>(),
          gh<_i16.ValidateAddVehicleUseCase>(),
          gh<_i33.EditVehicleUseCase>(),
        ));
    gh.factory<_i61.AssignVehicleViewModel>(() => _i61.AssignVehicleViewModel(
          gh<_i25.AssignVehicleUseCase>(),
          gh<_i37.GetDriversUseCase>(),
        ));
    gh.factory<_i62.DriversListViewModel>(
        () => _i62.DriversListViewModel(gh<_i37.GetDriversUseCase>()));
    gh.factory<_i63.GetAreaListUseCase>(
        () => _i63.GetAreaListUseCase(gh<_i42.HomeRepository>()));
    gh.factory<_i64.GetVehiclesAreaUseCase>(
        () => _i64.GetVehiclesAreaUseCase(gh<_i42.HomeRepository>()));
    gh.factory<_i65.HomeViewModel>(() => _i65.HomeViewModel(
          gh<_i63.GetAreaListUseCase>(),
          gh<_i64.GetVehiclesAreaUseCase>(),
        ));
    return this;
  }
}

class _$NetworkModule extends _i66.NetworkModule {}

class _$StorageModule extends _i67.StorageModule {}

class _$AuthDataSourceModule extends _i68.AuthDataSourceModule {}

class _$DriversDataSourceModule extends _i69.DriversDataSourceModule {}

class _$HomeDataSourceModule extends _i70.HomeDataSourceModule {}

class _$NotificationsDataSourceModule
    extends _i71.NotificationsDataSourceModule {}

class _$VehiclesDataSourceModule extends _i72.VehiclesDataSourceModule {}

class _$ViolationsDataSourceModule extends _i73.ViolationsDataSourceModule {}
