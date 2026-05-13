import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:v2x/core/network/error/app_exception.dart';
import 'package:v2x/core/network/error/error_handler.dart';
import 'package:v2x/features/speed_violations/data/remote/remote_violations_data_source.dart';
import 'package:v2x/features/speed_violations/data/remote/response/remote_violation_model.dart';
import 'package:v2x/features/speed_violations/domain/repository/violations_repository.dart';

@Injectable(as: ViolationsRepository)
class ViolationsRepositoryImpl implements ViolationsRepository {
  final RemoteViolationsDataSource _remote;

  ViolationsRepositoryImpl(this._remote);

  @override
  Future<Either<AppException, List<RemoteViolationModel>>> getViolations({
    required String accountId,
    String? deviceId,
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final items = await _remote.getViolations(
        accountId,
        deviceId,
        page,
        pageSize,
      );
      return Right(items);
    } catch (e) {
      final ex = ErrorHandler.handle(e);
      return Left(AppException(message: ex.message, exception: ex.exception));
    }
  }

  @override
  Future<Either<AppException, RemoteViolationModel>> getViolationById({
    required String violationId,
  }) async {
    try {
      final item = await _remote.getViolationById(violationId);
      return Right(item);
    } catch (e) {
      final ex = ErrorHandler.handle(e);
      return Left(AppException(message: ex.message, exception: ex.exception));
    }
  }
}
