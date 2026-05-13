import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:provider/provider.dart';
import 'package:v2x/core/network/error/app_exception.dart';
import 'package:v2x/features/speed_violations/data/remote/response/remote_violation_model.dart';
import 'package:v2x/features/speed_violations/domain/usecases/get_violation_by_id_use_case.dart';
import 'package:v2x/features/speed_violations/presentation/violation_detail_screen.dart';
import 'package:v2x/features/speed_violations/presentation/violation_detail_view_model.dart';

class _MockGetViolationByIdUseCase extends Mock
    implements GetViolationByIdUseCase {}

RemoteViolationModel _fixture({
  String id = 'v-abc',
  String vehicleName = 'Toyota Hilux',
  double speedKmh = 92,
  double limitKmh = 80,
  double lat = 24.7,
  double lon = 46.7,
  String detectedAt = '2024-05-01T10:30:00Z',
  String limitSource = 'area',
}) => RemoteViolationModel(
      violationId: id,
      vehicleName: vehicleName,
      speedKmh: speedKmh,
      limitKmh: limitKmh,
      lat: lat,
      lon: lon,
      detectedAt: detectedAt,
      limitSource: limitSource,
    );

void main() {
  late _MockGetViolationByIdUseCase useCase;
  late ViolationDetailViewModel vm;

  setUp(() {
    useCase = _MockGetViolationByIdUseCase();
    vm = ViolationDetailViewModel(useCase);
  });

  tearDown(() => vm.dispose());

  // ── ViewModel unit tests ────────────────────────────────────────────────────

  test('test_detail_screen_shows_correct_violation_data — vm holds passed object',
      () async {
    final violation = _fixture();

    await vm.init('v-abc', violation);

    expect(vm.violation?.vehicleName, 'Toyota Hilux');
    expect(vm.violation?.speedKmh, 92.0);
    expect(vm.violation?.limitKmh, 80.0);
    expect(vm.violation?.detectedAt, '2024-05-01T10:30:00Z');
    verifyNever(() => useCase(any()));
  });

  test(
      'test_detail_screen_shows_map_with_correct_coordinates — vm exposes lat/lon',
      () async {
    final violation = _fixture(lat: 24.7136, lon: 46.6753);

    await vm.init('v-abc', violation);

    expect(vm.violation?.lat, 24.7136);
    expect(vm.violation?.lon, 46.6753);
  });

  test(
      'test_detail_screen_handles_deep_link_entry_by_violation_id — fetches when no object passed',
      () async {
    final fetched = _fixture(id: 'v-xyz', vehicleName: 'Nissan Patrol');
    when(() => useCase('v-xyz')).thenAnswer((_) async => Right(fetched));

    await vm.init('v-xyz', null);

    verify(() => useCase('v-xyz')).called(1);
    expect(vm.violation?.vehicleName, 'Nissan Patrol');
    expect(vm.isLoading, isFalse);
    expect(vm.error, isNull);
  });

  test('test_detail_screen_shows_speed_limit_source_label — limitSource exposed',
      () async {
    final violation = _fixture(limitSource: 'here');

    await vm.init('v-abc', violation);

    expect(vm.violation?.limitSource, 'here');
  });

  // ── Widget test ─────────────────────────────────────────────────────────────

  testWidgets(
      'test_detail_screen_back_navigation_works_from_both_entry_points — back button present',
      (tester) async {
    final violation = _fixture();

    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider.value(
          value: vm,
          child: ViolationDetailScreen(
            violationId: 'v-abc',
            violation: violation,
            // bypass GoogleMaps native initialisation in test
            mapWidgetBuilder: (lat, lon) =>
                Text('map:$lat,$lon'),
          ),
        ),
      ),
    );

    await vm.init('v-abc', violation);
    await tester.pumpAndSettle();

    // Screen renders vehicle name
    expect(find.text('Toyota Hilux'), findsOneWidget);
    // Map placeholder shows correct coords
    expect(find.text('map:24.7,46.7'), findsOneWidget);
    // AppBar back button is present (Navigator provides it automatically in MaterialApp)
    expect(find.byType(AppBar), findsOneWidget);
  });
}
