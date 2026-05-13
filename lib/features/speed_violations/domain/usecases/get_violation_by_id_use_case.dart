import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:v2x/core/network/error/app_exception.dart';
import 'package:v2x/features/speed_violations/data/remote/response/remote_violation_model.dart';
import 'package:v2x/features/speed_violations/domain/repository/violations_repository.dart';

@injectable
class GetViolationByIdUseCase {
  final ViolationsRepository _repository;

  GetViolationByIdUseCase(this._repository);

  /// Fetches a single violation by its [violationId].
  Future<Either<AppException, RemoteViolationModel>> call(
    String violationId,
  ) =>
      _repository.getViolationById(violationId: violationId);
}
