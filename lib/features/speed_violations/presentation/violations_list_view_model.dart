import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:v2x/core/network/state/request_state_handler.dart';
import 'package:v2x/core/network/state/result_state.dart';
import 'package:v2x/core/storage/secure_storage_user.dart';
import 'package:v2x/features/speed_violations/data/remote/response/remote_violation_model.dart';
import 'package:v2x/features/speed_violations/domain/usecases/get_violations_use_case.dart';

@injectable
class ViolationsListViewModel extends ChangeNotifier {
  static const int pageSize = 20;

  final GetViolationsUseCase _useCase;
  final SecureStorageService _storage;

  ViolationsListViewModel(this._useCase, this._storage);

  final ValueNotifier<ResultState<List<RemoteViolationModel>?>> requestsState =
      ValueNotifier<ResultState<List<RemoteViolationModel>?>>(Idle());

  final ValueNotifier<bool> isLoadingMore = ValueNotifier<bool>(false);

  final List<RemoteViolationModel> _items = [];
  List<RemoteViolationModel> get items => List.unmodifiable(_items);

  int _currentPage = 1;
  bool _hasMore = true;
  bool get hasMore => _hasMore;

  bool _isInitializing = false;

  String? _accountId;
  String? _deviceId;

  Future<void> init() async {
    if (_isInitializing) return;
    _isInitializing = true;

    final user = await _storage.getUser();
    if (user == null) {
      _isInitializing = false;
      return;
    }
    _accountId = user.id;
    _deviceId = null;

    _currentPage = 1;
    _hasMore = true;
    _items.clear();

    requestsState.value = Loading();
    notifyListeners();

    await _loadPage();

    _isInitializing = false;
  }

  Future<void> refresh() async {
    _isInitializing = false;
    return init();
  }

  Future<void> loadMore() async {
    if (!_hasMore || isLoadingMore.value || _accountId == null) return;

    isLoadingMore.value = true;
    _currentPage++;

    try {
      final res = await _useCase(_accountId!, _deviceId, _currentPage);
      res.fold(
        (failure) => throw Exception(failure.message),
        (newItems) {
          _items.addAll(newItems);
          // Fewer items than a full page means we've reached the last page.
          if (newItems.length < pageSize) _hasMore = false;
        },
      );
      notifyListeners();
    } catch (_) {
      _currentPage = (_currentPage > 1) ? _currentPage - 1 : 1;
    } finally {
      isLoadingMore.value = false;
    }
  }

  Future<void> _loadPage() async {
    await RequestStateHandler.run<List<RemoteViolationModel>>(
      action: () async {
        final res = await _useCase(_accountId!, _deviceId, _currentPage);
        return res.fold(
          (failure) => throw Exception(failure.message),
          (newItems) {
            _items.addAll(newItems);
            if (newItems.length < pageSize) _hasMore = false;
            return _items;
          },
        );
      },
      stateNotifier: requestsState,
      showPopup: false,
    );
    notifyListeners();
  }

  @override
  void dispose() {
    requestsState.dispose();
    isLoadingMore.dispose();
    super.dispose();
  }
}
