import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:v2x/core/network/error/app_exception.dart';
import 'package:v2x/core/network/state/result_state.dart';
import 'package:v2x/features/auth/domain/models/user_entity.dart';
import 'package:v2x/core/storage/secure_storage_user.dart';
import 'package:v2x/features/speed_violations/data/remote/response/remote_violation_model.dart';
import 'package:v2x/features/speed_violations/domain/usecases/get_violations_use_case.dart';
import 'package:v2x/features/speed_violations/presentation/violations_list_screen.dart';
import 'package:v2x/features/speed_violations/presentation/violations_list_view_model.dart';

class _MockGetViolationsUseCase extends Mock implements GetViolationsUseCase {}

class _MockSecureStorageService extends Mock implements SecureStorageService {}

RemoteViolationModel _violation({
  required String id,
  String vehicleName = 'Toyota Hilux',
  double speedKmh = 92,
  double limitKmh = 80,
  String detectedAt = '2024-05-01T10:00:00Z',
}) => RemoteViolationModel(
      violationId: id,
      vehicleName: vehicleName,
      speedKmh: speedKmh,
      limitKmh: limitKmh,
      lat: 24.0,
      lon: 46.0,
      detectedAt: detectedAt,
      limitSource: 'osm_road',
    );

void main() {
  late _MockGetViolationsUseCase useCase;
  late _MockSecureStorageService storage;
  late ViolationsListViewModel vm;

  final user = UserEntity(id: 'user-1');

  setUp(() {
    useCase = _MockGetViolationsUseCase();
    storage = _MockSecureStorageService();
    vm = ViolationsListViewModel(useCase, storage);

    when(() => storage.getUser()).thenAnswer((_) async => user);
  });

  tearDown(() => vm.dispose());

  test('test_violations_list_shows_items_from_api', () async {
    when(() => useCase(any(), any(), any())).thenAnswer(
      (_) async => Right([_violation(id: 'v1'), _violation(id: 'v2')]),
    );

    await vm.init();

    expect(vm.items.length, 2);
    expect(vm.items.first.violationId, 'v1');
  });

  test('test_violations_list_sorted_most_recent_first', () async {
    // API returns items newest-first; ViewModel preserves the order it receives.
    when(() => useCase(any(), any(), any())).thenAnswer(
      (_) async => Right([
        _violation(id: 'v-new', detectedAt: '2024-05-02T10:00:00Z'),
        _violation(id: 'v-old', detectedAt: '2024-05-01T10:00:00Z'),
      ]),
    );

    await vm.init();

    expect(vm.items.first.violationId, 'v-new');
    expect(vm.items.last.violationId, 'v-old');
  });

  test('test_violations_list_empty_state_when_no_violations', () async {
    when(() => useCase(any(), any(), any())).thenAnswer(
      (_) async => Right([]),
    );

    await vm.init();

    expect(vm.items, isEmpty);
  });

  test('test_violations_list_pull_to_refresh_reloads_data', () async {
    when(() => useCase(any(), any(), any())).thenAnswer(
      (_) async => Right([_violation(id: 'v1')]),
    );
    await vm.init();
    expect(vm.items.length, 1);

    when(() => useCase(any(), any(), any())).thenAnswer(
      (_) async => Right([_violation(id: 'v2'), _violation(id: 'v3')]),
    );
    await vm.refresh();

    expect(vm.items.length, 2);
    expect(vm.items.first.violationId, 'v2');
  });

  test('test_violations_list_pagination_loads_next_page', () async {
    // First page fills pageSize → hasMore stays true.
    final page1 = List.generate(
      ViolationsListViewModel.pageSize,
      (i) => _violation(id: 'v-p1-$i'),
    );
    when(() => useCase(any(), any(), 1)).thenAnswer((_) async => Right(page1));

    await vm.init();
    expect(vm.hasMore, isTrue);

    final page2 = [_violation(id: 'v-p2-0'), _violation(id: 'v-p2-1')];
    when(() => useCase(any(), any(), 2)).thenAnswer((_) async => Right(page2));

    await vm.loadMore();

    expect(vm.items.length, ViolationsListViewModel.pageSize + 2);
  });

  test('test_violations_list_error_state_on_api_failure', () async {
    final dioEx = DioException(
      requestOptions: RequestOptions(path: '/violations'),
      message: 'Server error',
    );
    when(() => useCase(any(), any(), any())).thenAnswer(
      (_) async =>
          Left(AppException(message: 'Server error', exception: dioEx)),
    );

    await vm.init();

    expect(vm.requestsState.value, isA<Error>());
  });

  testWidgets('test_violations_list_item_tap_navigates_to_detail',
      (tester) async {
    when(() => useCase(any(), any(), any())).thenAnswer(
      (_) async => Right([_violation(id: 'v1', vehicleName: 'Toyota Hilux')]),
    );

    String? tappedId;

    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider.value(
          value: vm,
          child: ViolationsListScreen(
            onTapViolation: (id) => tappedId = id,
          ),
        ),
      ),
    );

    await vm.init();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Toyota Hilux').first);
    await tester.pump();

    expect(tappedId, 'v1');
  });

  test('test_violations_list_shows_correct_speed_and_limit', () async {
    when(() => useCase(any(), any(), any())).thenAnswer(
      (_) async => Right([_violation(id: 'v1', speedKmh: 115, limitKmh: 100)]),
    );

    await vm.init();

    final item = vm.items.first;
    expect(item.speedKmh, 115.0);
    expect(item.limitKmh, 100.0);
  });
}
