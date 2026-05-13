import 'package:dio/dio.dart';
import 'package:retrofit/http.dart';
import 'package:v2x/features/speed_violations/data/remote/response/remote_violation_model.dart';

part 'remote_violations_data_source.g.dart';

@RestApi()
abstract class RemoteViolationsDataSource {
  factory RemoteViolationsDataSource(Dio dio, {String baseUrl}) =
      _RemoteViolationsDataSource;

  @GET('/violations')
  Future<List<RemoteViolationModel>> getViolations(
    @Query('accountId') String accountId,
    @Query('deviceId') String? deviceId,
    @Query('page') int page,
    @Query('pageSize') int pageSize,
  );

  @GET('/violations/{violationId}')
  Future<RemoteViolationModel> getViolationById(
    @Path('violationId') String violationId,
  );
}
