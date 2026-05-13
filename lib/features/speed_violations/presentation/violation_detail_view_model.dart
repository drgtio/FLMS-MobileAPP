import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:v2x/features/speed_violations/data/remote/response/remote_violation_model.dart';
import 'package:v2x/features/speed_violations/domain/usecases/get_violation_by_id_use_case.dart';

@injectable
class ViolationDetailViewModel extends ChangeNotifier {
  final GetViolationByIdUseCase _useCase;

  ViolationDetailViewModel(this._useCase);

  RemoteViolationModel? _violation;
  RemoteViolationModel? get violation => _violation;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  /// Populates the screen state.
  ///
  /// If [violation] is non-null (list → detail flow), it is used directly with
  /// no network call. If null (notification deep-link / cold start), the
  /// violation is fetched by [violationId].
  Future<void> init(String violationId, RemoteViolationModel? violation) async {
    if (violation != null) {
      _violation = violation;
      notifyListeners();
      return;
    }

    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await _useCase(violationId);
    result.fold(
      (failure) => _error = failure.message,
      (v) => _violation = v,
    );

    _isLoading = false;
    notifyListeners();
  }
}
