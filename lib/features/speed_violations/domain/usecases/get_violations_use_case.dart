import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:v2x/core/network/error/app_exception.dart';
import 'package:v2x/features/speed_violations/data/remote/response/remote_violation_model.dart';
import 'package:v2x/features/speed_violations/domain/repository/violations_repository.dart';

@injectable
class GetViolationsUseCase {
  final ViolationsRepository _repository;

  GetViolationsUseCase(this._repository);

  /// Fetches one [page] of violations for [accountId] / [deviceId].
  Future<Either<AppException, List<RemoteViolationModel>>> call(
    String accountId,
    String? deviceId,
    int page,
  ) =>
      _repository.getViolations(
        accountId: accountId,
        deviceId: deviceId,
        page: page,
      );
}
