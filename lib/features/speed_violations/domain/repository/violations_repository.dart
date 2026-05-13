import 'package:dartz/dartz.dart';
import 'package:v2x/core/network/error/app_exception.dart';
import 'package:v2x/features/speed_violations/data/remote/response/remote_violation_model.dart';

abstract class ViolationsRepository {
  /// Returns a page of violations for [accountId], optionally filtered by
  /// [deviceId]. Returns fewer than [pageSize] items when the last page is
  /// reached.
  Future<Either<AppException, List<RemoteViolationModel>>> getViolations({
    required String accountId,
    String? deviceId,
    required int page,
    int pageSize,
  });

  /// Returns a single violation by its unique [violationId].
  Future<Either<AppException, RemoteViolationModel>> getViolationById({
    required String violationId,
  });
}
