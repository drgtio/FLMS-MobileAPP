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
import 'package:v2x/core/network/network_module.dart' as _i61;
import 'package:v2x/core/services/fcm/fcm_token_service.dart' as _i31;
import 'package:v2x/core/storage/secure_storage_user.dart' as _i13;
import 'package:v2x/core/storage/storage_module.dart' as _i62;
import 'package:v2x/core/utils/media_picker_helper.dart' as _i6;
import 'package:v2x/features/auth/data/di/auth_data_source_module.dart' as _i63;
import 'package:v2x/features/auth/data/remote/remote_auth_data_source.dart'
    as _i8;
import 'package:v2x/features/auth/data/repository/auth_repository_impl.dart'
    as _i24;
import 'package:v2x/features/auth/domain/repository/auth_repository.dart'
    as _i23;
import 'package:v2x/features/auth/domain/usecases/login/login_api_use_case.dart'
    as _i40;
import 'package:v2x/features/auth/domain/usecases/login/validate_login_use_case.dart'
    as _i16;
import 'package:v2x/features/auth/domain/usecases/register/register_api_use_case.dart'
    as _i45;
import 'package:v2x/features/auth/domain/usecases/register/validate_register_use_case.dart'
    as _i17;
import 'package:v2x/features/auth/domain/usecases/user/get_user_api_use_case.dart'
    as _i35;
import 'package:v2x/features/auth/presentation/login/login_view_model.dart'
    as _i41;
import 'package:v2x/features/auth/presentation/register/register_view_model.dart'
    as _i47;
import 'package:v2x/features/drivers/data/di/drivers_data_source_module.dart'
    as _i64;
import 'package:v2x/features/drivers/data/remote/remote_drivers_data_source.dart'
    as _i9;
import 'package:v2x/features/drivers/data/repository/drivers_repository_impl.dart'
    as _i29;
import 'package:v2x/features/drivers/domain/repository/drivers_repository.dart'
    as _i28;
import 'package:v2x/features/drivers/domain/usecases/add_driver_use_case.dart'
    as _i53;
import 'package:v2x/features/drivers/domain/usecases/get_drivers_use_case.dart'
    as _i34;
import 'package:v2x/features/drivers/domain/usecases/update_driver_use_case.dart'
    as _i50;
import 'package:v2x/features/drivers/domain/usecases/validate_add_driver_use_case.dart'
    as _i14;
import 'package:v2x/features/drivers/presentation/adddriver/add_driver_view_model.dart'
    as _i54;
import 'package:v2x/features/drivers/presentation/drivers_list_view_model.dart'
    as _i57;
import 'package:v2x/features/home/data/di/home_data_source_module.dart' as _i65;
import 'package:v2x/features/home/data/remote/remote_home_data_source.dart'
    as _i10;
import 'package:v2x/features/home/data/repository/home_repository_impl.dart'
    as _i39;
import 'package:v2x/features/home/domain/repository/home_repository.dart'
    as _i38;
import 'package:v2x/features/home/domain/usecases/get_area_list_use_case.dart'
    as _i58;
import 'package:v2x/features/home/domain/usecases/get_vehicles_area_use_case.dart'
    as _i59;
import 'package:v2x/features/home/presentation/home_view_model.dart' as _i60;
import 'package:v2x/features/main/presentation/main_view_model.dart' as _i5;
import 'package:v2x/features/notifications/data/di/notifications_data_source_module.dart'
    as _i66;
import 'package:v2x/features/notifications/data/remote/remote_notifications_data_source.dart'
    as _i11;
import 'package:v2x/features/notifications/data/repository/notifications_repository_impl.dart'
    as _i44;
import 'package:v2x/features/notifications/domain/repository/notifications_repository.dart'
    as _i43;
import 'package:v2x/features/notifications/domain/usecases/register_device_use_case.dart'
    as _i46;
import 'package:v2x/features/settings/data/notification_preference_storage.dart'
    as _i7;
import 'package:v2x/features/splash/splash_view_model.dart' as _i49;
import 'package:v2x/features/vehicles/data/di/vehicles_data_source_module.dart'
    as _i67;
import 'package:v2x/features/vehicles/data/remote/remote_vehicles_data_source.dart'
    as _i12;
import 'package:v2x/features/vehicles/data/repository/vehicles_repository_impl.dart'
    as _i19;
import 'package:v2x/features/vehicles/domain/repository/vehicles_repository.dart'
    as _i18;
import 'package:v2x/features/vehicles/domain/usecases/add_vehicle_use_case.dart'
    as _i20;
import 'package:v2x/features/vehicles/domain/usecases/assign_device_use_case.dart'
    as _i21;
import 'package:v2x/features/vehicles/domain/usecases/assign_vehicle_use_case.dart'
    as _i22;
import 'package:v2x/features/vehicles/domain/usecases/create_device_use_case.dart'
    as _i25;
import 'package:v2x/features/vehicles/domain/usecases/delete_device_use_case.dart'
    as _i26;
import 'package:v2x/features/vehicles/domain/usecases/delete_vehicle_use_case.dart'
    as _i27;
import 'package:v2x/features/vehicles/domain/usecases/edit_vehicle_use_case.dart'
    as _i30;
import 'package:v2x/features/vehicles/domain/usecases/get_device_by_serial_use_case.dart'
    as _i32;
import 'package:v2x/features/vehicles/domain/usecases/get_devices_use_case.dart'
    as _i33;
import 'package:v2x/features/vehicles/domain/usecases/get_vehicle_makers_use_case.dart'
    as _i36;
import 'package:v2x/features/vehicles/domain/usecases/get_vehicles_use_case.dart'
    as _i37;
import 'package:v2x/features/vehicles/domain/usecases/relay_control_use_case.dart'
    as _i48;
import 'package:v2x/features/vehicles/domain/usecases/validate_add_vehicle_use_case.dart'
    as _i15;
import 'package:v2x/features/vehicles/presentation/addeditvehicle/add_edit_vehicle_view_model.dart'
    as _i55;
import 'package:v2x/features/vehicles/presentation/assignment/assign_vehicle_view_model.dart'
    as _i56;
import 'package:v2x/features/vehicles/presentation/controller/vehicle_controller_view_model.dart'
    as _i51;
import 'package:v2x/features/vehicles/presentation/lookup/lookup_list_viewmodel.dart'
    as _i42;
import 'package:v2x/features/vehicles/presentation/vehicles_list_view_model.dart'
    as _i52;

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
    gh.lazySingleton<_i13.SecureStorageService>(
        () => _i13.SecureStorageService());
    gh.factory<_i14.ValidateAddDriverUseCase>(
        () => _i14.ValidateAddDriverUseCase());
    gh.factory<_i15.ValidateAddVehicleUseCase>(
        () => _i15.ValidateAddVehicleUseCase());
    gh.factory<_i16.ValidateLoginUseCase>(() => _i16.ValidateLoginUseCase());
    gh.factory<_i17.ValidateRegisterUseCase>(
        () => _i17.ValidateRegisterUseCase());
    gh.factory<_i18.VehiclesRepository>(
        () => _i19.VehiclesRepositoryImpl(gh<_i12.RemoteVehiclesDataSource>()));
    gh.factory<_i20.AddVehicleUseCase>(
        () => _i20.AddVehicleUseCase(gh<_i18.VehiclesRepository>()));
    gh.factory<_i21.AssignDeviceUseCase>(
        () => _i21.AssignDeviceUseCase(gh<_i18.VehiclesRepository>()));
    gh.factory<_i22.AssignVehicleUseCase>(
        () => _i22.AssignVehicleUseCase(gh<_i18.VehiclesRepository>()));
    gh.factory<_i23.AuthRepository>(
        () => _i24.AuthRepositoryImpl(gh<_i8.RemoteAuthDataSource>()));
    gh.factory<_i25.CreateDeviceUseCase>(
        () => _i25.CreateDeviceUseCase(gh<_i18.VehiclesRepository>()));
    gh.factory<_i26.DeleteDeviceUseCase>(
        () => _i26.DeleteDeviceUseCase(gh<_i18.VehiclesRepository>()));
    gh.factory<_i27.DeleteVehicleUseCase>(
        () => _i27.DeleteVehicleUseCase(gh<_i18.VehiclesRepository>()));
    gh.factory<_i28.DriversRepository>(
        () => _i29.DriversRepositoryImpl(gh<_i9.RemoteDriversDataSource>()));
    gh.factory<_i30.EditVehicleUseCase>(
        () => _i30.EditVehicleUseCase(gh<_i18.VehiclesRepository>()));
    gh.lazySingleton<_i31.FcmTokenService>(
        () => _i31.FcmTokenService(gh<_i13.SecureStorageService>()));
    gh.factory<_i32.GetDeviceBySerialUseCase>(
        () => _i32.GetDeviceBySerialUseCase(gh<_i18.VehiclesRepository>()));
    gh.factory<_i33.GetDevicesUseCase>(
        () => _i33.GetDevicesUseCase(gh<_i18.VehiclesRepository>()));
    gh.factory<_i34.GetDriversUseCase>(
        () => _i34.GetDriversUseCase(gh<_i28.DriversRepository>()));
    gh.factory<_i35.GetUserApiUseCase>(
        () => _i35.GetUserApiUseCase(gh<_i23.AuthRepository>()));
    gh.factory<_i36.GetVehicleMakersUseCase>(
        () => _i36.GetVehicleMakersUseCase(gh<_i18.VehiclesRepository>()));
    gh.factory<_i37.GetVehiclesUseCase>(
        () => _i37.GetVehiclesUseCase(gh<_i18.VehiclesRepository>()));
    gh.factory<_i38.HomeRepository>(
        () => _i39.HomeRepositoryImpl(gh<_i10.RemoteHomeDataSource>()));
    gh.factory<_i40.LoginApiUseCase>(
        () => _i40.LoginApiUseCase(gh<_i23.AuthRepository>()));
    gh.factory<_i41.LoginViewModel>(() => _i41.LoginViewModel(
          gh<_i16.ValidateLoginUseCase>(),
          gh<_i40.LoginApiUseCase>(),
        ));
    gh.factory<_i42.LookupListViewModel>(
        () => _i42.LookupListViewModel(gh<_i36.GetVehicleMakersUseCase>()));
    gh.factory<_i43.NotificationsRepository>(() =>
        _i44.NotificationsRepositoryImpl(
            gh<_i11.RemoteNotificationsDataSource>()));
    gh.factory<_i45.RegisterApiUseCase>(
        () => _i45.RegisterApiUseCase(gh<_i23.AuthRepository>()));
    gh.factory<_i46.RegisterDeviceUseCase>(
        () => _i46.RegisterDeviceUseCase(gh<_i43.NotificationsRepository>()));
    gh.factory<_i47.RegisterViewModel>(() => _i47.RegisterViewModel(
          gh<_i17.ValidateRegisterUseCase>(),
          gh<_i45.RegisterApiUseCase>(),
        ));
    gh.factory<_i48.RelayControlUseCase>(
        () => _i48.RelayControlUseCase(gh<_i18.VehiclesRepository>()));
    gh.factory<_i49.SplashViewModel>(
        () => _i49.SplashViewModel(gh<_i35.GetUserApiUseCase>()));
    gh.factory<_i50.UpdateDriverUseCase>(
        () => _i50.UpdateDriverUseCase(gh<_i28.DriversRepository>()));
    gh.factory<_i51.VehicleControllerViewModel>(
        () => _i51.VehicleControllerViewModel(
              gh<_i32.GetDeviceBySerialUseCase>(),
              gh<_i33.GetDevicesUseCase>(),
              gh<_i21.AssignDeviceUseCase>(),
              gh<_i25.CreateDeviceUseCase>(),
              gh<_i26.DeleteDeviceUseCase>(),
              gh<_i48.RelayControlUseCase>(),
            ));
    gh.factory<_i52.VehiclesListViewModel>(() => _i52.VehiclesListViewModel(
          gh<_i37.GetVehiclesUseCase>(),
          gh<_i27.DeleteVehicleUseCase>(),
        ));
    gh.factory<_i53.AddDriverUseCase>(
        () => _i53.AddDriverUseCase(gh<_i28.DriversRepository>()));
    gh.factory<_i54.AddDriverViewModel>(() => _i54.AddDriverViewModel(
          gh<_i53.AddDriverUseCase>(),
          gh<_i14.ValidateAddDriverUseCase>(),
          gh<_i50.UpdateDriverUseCase>(),
        ));
    gh.factory<_i55.AddEditVehicleViewModel>(() => _i55.AddEditVehicleViewModel(
          gh<_i20.AddVehicleUseCase>(),
          gh<_i15.ValidateAddVehicleUseCase>(),
          gh<_i30.EditVehicleUseCase>(),
        ));
    gh.factory<_i56.AssignVehicleViewModel>(() => _i56.AssignVehicleViewModel(
          gh<_i22.AssignVehicleUseCase>(),
          gh<_i34.GetDriversUseCase>(),
        ));
    gh.factory<_i57.DriversListViewModel>(
        () => _i57.DriversListViewModel(gh<_i34.GetDriversUseCase>()));
    gh.factory<_i58.GetAreaListUseCase>(
        () => _i58.GetAreaListUseCase(gh<_i38.HomeRepository>()));
    gh.factory<_i59.GetVehiclesAreaUseCase>(
        () => _i59.GetVehiclesAreaUseCase(gh<_i38.HomeRepository>()));
    gh.factory<_i60.HomeViewModel>(() => _i60.HomeViewModel(
          gh<_i58.GetAreaListUseCase>(),
          gh<_i59.GetVehiclesAreaUseCase>(),
        ));
    return this;
  }
}

class _$NetworkModule extends _i61.NetworkModule {}

class _$StorageModule extends _i62.StorageModule {}

class _$AuthDataSourceModule extends _i63.AuthDataSourceModule {}

class _$DriversDataSourceModule extends _i64.DriversDataSourceModule {}

class _$HomeDataSourceModule extends _i65.HomeDataSourceModule {}

class _$NotificationsDataSourceModule
    extends _i66.NotificationsDataSourceModule {}

class _$VehiclesDataSourceModule extends _i67.VehiclesDataSourceModule {}
