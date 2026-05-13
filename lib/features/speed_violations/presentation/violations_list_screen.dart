import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:v2x/core/navigation/navigation_router.dart';
import 'package:v2x/core/network/state/result_state.dart';
import 'package:v2x/core/theme/app_colors.dart';
import 'package:v2x/core/theme/app_style.dart';
import 'package:v2x/features/speed_violations/data/remote/response/remote_violation_model.dart';
import 'package:v2x/features/speed_violations/presentation/violations_list_view_model.dart';

class ViolationsListScreen extends StatefulWidget {
  /// Injected in tests to capture navigation without a real GoRouter.
  /// In production leave null — the screen uses GoRouter directly.
  final void Function(String violationId)? onTapViolation;

  const ViolationsListScreen({super.key, this.onTapViolation});

  @override
  State<ViolationsListScreen> createState() => _ViolationsListScreenState();
}

class _ViolationsListScreenState extends State<ViolationsListScreen> {
  final _scrollCtrl = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ViolationsListViewModel>().init();
    });

    _scrollCtrl.addListener(() {
      final vm = context.read<ViolationsListViewModel>();
      if (_scrollCtrl.position.pixels >=
          _scrollCtrl.position.maxScrollExtent - 200) {
        vm.loadMore();
      }
    });
  }

  @override
  void dispose() {
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _handleTap(RemoteViolationModel item) {
    if (widget.onTapViolation != null) {
      widget.onTapViolation!(item.violationId ?? '');
    } else {
      // Pass the full object so the detail screen skips a redundant API fetch.
      GoRouter.of(context).push(
        '${AppRoutes.violations}/${item.violationId}',
        extra: item,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ViolationsListViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Speed Violations')),
      body: Stack(
        children: [
          ValueListenableBuilder<ResultState<List<RemoteViolationModel>?>>(
            valueListenable: vm.requestsState,
            builder: (context, state, _) {
              if (state is Loading && vm.items.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is Error && vm.items.isEmpty) {
                return _ErrorView(
                  message: (state as Error).message,
                  onRetry: vm.refresh,
                );
              }

              if (vm.items.isEmpty) {
                return _EmptyView(onRefresh: vm.refresh);
              }

              return RefreshIndicator(
                onRefresh: vm.refresh,
                child: ListView.builder(
                  controller: _scrollCtrl,
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: vm.items.length,
                  itemBuilder: (context, index) {
                    final item = vm.items[index];
                    return _ViolationRow(
                      item: item,
                      onTap: () => _handleTap(item),
                    );
                  },
                ),
              );
            },
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: ValueListenableBuilder<bool>(
              valueListenable: vm.isLoadingMore,
              builder: (context, loading, _) {
                if (!loading) return const SizedBox.shrink();
                return const _BottomLoader();
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ViolationRow extends StatelessWidget {
  final RemoteViolationModel item;
  final VoidCallback onTap;

  const _ViolationRow({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final speed = item.speedKmh?.toStringAsFixed(0) ?? '-';
    final limit = item.limitKmh?.toStringAsFixed(0) ?? '-';
    final location = item.limitSource ?? '—';
    final dateTime = _formatDateTime(item.detectedAt);

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.speed, color: AppColors.red, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.vehicleName ?? '—',
                    style: AppStyles.textSize16.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '$speed km/h in a $limit km/h zone',
                    style: AppStyles.textSize14.copyWith(
                      color: AppColors.red,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    location,
                    style: AppStyles.textSize14
                        .copyWith(color: AppColors.neutral40),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    dateTime,
                    style: AppStyles.textSize14
                        .copyWith(color: AppColors.neutral30),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: AppColors.neutral30,
            ),
          ],
        ),
      ),
    );
  }

  String _formatDateTime(String? raw) {
    if (raw == null) return '—';
    try {
      final dt = DateTime.parse(raw).toLocal();
      return '${dt.year}-${_p(dt.month)}-${_p(dt.day)}  ${_p(dt.hour)}:${_p(dt.minute)}';
    } catch (_) {
      return raw;
    }
  }

  String _p(int n) => n.toString().padLeft(2, '0');
}

class _EmptyView extends StatelessWidget {
  final Future<void> Function() onRefresh;
  const _EmptyView({required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          const SizedBox(height: 120),
          const Icon(Icons.speed, size: 56, color: AppColors.neutral30),
          const SizedBox(height: 12),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'No speed violations recorded',
                textAlign: TextAlign.center,
                style: AppStyles.textSize16.copyWith(
                  color: AppColors.primaryDark,
                ),
              ),
            ),
          ),
          const SizedBox(height: 120),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48, color: AppColors.red),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppStyles.textSize16.copyWith(color: AppColors.neutral60),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: onRetry,
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomLoader extends StatelessWidget {
  const _BottomLoader();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface.withAlpha(200),
        border: Border(
          top: BorderSide(
              color: Theme.of(context).dividerColor.withAlpha(125)),
        ),
      ),
      child: const LinearProgressIndicator(minHeight: 3),
    );
  }
}
