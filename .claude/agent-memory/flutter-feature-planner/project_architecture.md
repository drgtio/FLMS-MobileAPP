---
name: Project Architecture
description: Core architectural patterns established in the FLMS mobile app
type: project
---

State management: Provider + ValueNotifier<ResultState<T>> with RequestStateHandler.run().
**Why:** Already in use across all features; all ViewModels extend ChangeNotifier.
**How to apply:** New features must use the same pattern. Never introduce Riverpod/Bloc/GetX.

DI: GetIt + injectable. All services use @lazySingleton, @injectable, or @Injectable(as:). Modules use @module abstract class. Run build_runner after adding @injectable annotations.

API layer: Dio + Retrofit. Each feature has:
  - Remote{Feature}DataSource (abstract Retrofit class with @RestApi())
  - {Feature}DataSourceModule (@module, @lazySingleton, returns data source)
  - {Feature}RepositoryImpl (@Injectable(as: {Feature}Repository))
  - Domain use cases injected into ViewModels

Navigation: GoRouter with AppRoutes string constants. All routes in navigation_router.dart.

Localization: EasyLocalization, feature-based JSON files under lib/core/assets/localizations/{en|ar}/{feature}.json. Use .tr() on snake_case keys. FeatureBasedAssetLoader merges all JSONs for current locale.

Secure storage: SecureStorageService (@lazySingleton) wraps FlutterSecureStorage. Stores UserEntity as JSON under key 'user_entity'. Methods: saveUser, getUser, clearUser.

Auth: JWT (token) + refreshToken stored in UserEntity in secure storage. HeaderInterceptor adds Authorization: Bearer {token}. RefreshTokenInterceptor handles 401s and token rotation.

Base URL: https://v2x-backend-app-yumyj.ondigitalocean.app/app/api/

Error handling: ErrorHandler.handle(e) returns AppException with message and showErrorDialog. RequestStateHandler.run() centralizes error state + dialog display.

BaseResponse<T>: generic envelope with fields: errorCode, data, success, errorMessage.

Network layer: NetworkConnectivityService (singleton, not GetIt-managed) monitors connectivity via connectivity_plus + internet_connection_checker_plus.

Navigator key: global `navigatorKey` defined in main.dart, used by RequestStateHandler for context-free dialogs.
