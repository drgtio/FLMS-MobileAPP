import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:v2x/core/theme/app_colors.dart';
import 'package:v2x/core/theme/app_style.dart';
import 'package:v2x/features/speed_violations/data/remote/response/remote_violation_model.dart';
import 'package:v2x/features/speed_violations/presentation/violation_detail_view_model.dart';

class ViolationDetailScreen extends StatefulWidget {
  final String violationId;

  /// Non-null when navigating from the history list (no fetch needed).
  /// Null when arriving via a notification deep-link (fetch by id).
  final RemoteViolationModel? violation;

  /// Overrides map rendering in tests to avoid native GoogleMaps initialisation.
  final Widget Function(double lat, double lon)? mapWidgetBuilder;

  const ViolationDetailScreen({
    super.key,
    required this.violationId,
    this.violation,
    this.mapWidgetBuilder,
  });

  @override
  State<ViolationDetailScreen> createState() => _ViolationDetailScreenState();
}

class _ViolationDetailScreenState extends State<ViolationDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<ViolationDetailViewModel>()
          .init(widget.violationId, widget.violation);
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ViolationDetailViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Violation Detail')),
      body: _buildBody(vm),
    );
  }

  Widget _buildBody(ViolationDetailViewModel vm) {
    if (vm.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (vm.error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48, color: AppColors.red),
              const SizedBox(height: 12),
              Text(
                vm.error!,
                textAlign: TextAlign.center,
                style: AppStyles.textSize16.copyWith(color: AppColors.neutral60),
              ),
            ],
          ),
        ),
      );
    }

    final v = vm.violation;
    if (v == null) return const SizedBox.shrink();

    return Column(
      children: [
        _buildMap(v),
        Expanded(child: _buildInfoCard(v)),
      ],
    );
  }

  Widget _buildMap(RemoteViolationModel v) {
    final lat = v.lat ?? 0.0;
    final lon = v.lon ?? 0.0;

    if (widget.mapWidgetBuilder != null) {
      return SizedBox(
        height: 260,
        child: widget.mapWidgetBuilder!(lat, lon),
      );
    }

    final position = LatLng(lat, lon);
    return SizedBox(
      height: 260,
      child: GoogleMap(
        initialCameraPosition: CameraPosition(target: position, zoom: 15),
        markers: {
          Marker(markerId: const MarkerId('violation'), position: position),
        },
        myLocationButtonEnabled: false,
        zoomControlsEnabled: false,
      ),
    );
  }

  Widget _buildInfoCard(RemoteViolationModel v) {
    final speed = v.speedKmh?.toStringAsFixed(0) ?? '—';
    final limit = v.limitKmh?.toStringAsFixed(0) ?? '—';
    final sourceLabel = _limitSourceLabel(v.limitSource);
    final dateTime = _formatDateTime(v.detectedAt);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            v.vehicleName ?? '—',
            style: AppStyles.textSize16.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.primaryDark,
            ),
          ),
          const SizedBox(height: 16),
          _InfoRow(label: 'Speed recorded', value: '$speed km/h'),
          _InfoRow(label: 'Speed limit', value: '$limit km/h'),
          _InfoRow(label: 'Limit source', value: sourceLabel),
          _InfoRow(label: 'Date & time', value: dateTime),
        ],
      ),
    );
  }

  String _limitSourceLabel(String? source) => switch (source) {
        'area' => 'Custom area',
        'here' => 'HERE Maps',
        'default' => 'Default',
        _ => source ?? '—',
      };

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

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppStyles.textSize14.copyWith(color: AppColors.neutral40),
          ),
          Text(
            value,
            style: AppStyles.textSize14.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.primaryDark,
            ),
          ),
        ],
      ),
    );
  }
}
