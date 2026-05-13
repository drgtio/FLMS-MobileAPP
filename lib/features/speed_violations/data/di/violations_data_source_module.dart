import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:v2x/features/speed_violations/data/remote/remote_violations_data_source.dart';

/// Cloud Run base URL for the Speed Limit Service.
/// Replace with the deployed Cloud Run URL before release.
const kSlsBaseUrl = 'https://speed-limit-service-placeholder.run.app';

@module
abstract class ViolationsDataSourceModule {
  @lazySingleton
  RemoteViolationsDataSource violationsApiService(Dio dio) =>
      RemoteViolationsDataSource(dio, baseUrl: kSlsBaseUrl);
}
