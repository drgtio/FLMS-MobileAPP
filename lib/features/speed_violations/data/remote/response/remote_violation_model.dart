import 'package:json_annotation/json_annotation.dart';

part 'remote_violation_model.g.dart';

@JsonSerializable()
class RemoteViolationModel {
  final String? violationId;
  final String? vehicleName;
  final double? speedKmh;
  final double? limitKmh;
  final double? lat;
  final double? lon;
  /// ISO-8601 datetime string from the API.
  final String? detectedAt;
  final String? limitSource;

  const RemoteViolationModel({
    this.violationId,
    this.vehicleName,
    this.speedKmh,
    this.limitKmh,
    this.lat,
    this.lon,
    this.detectedAt,
    this.limitSource,
  });

  factory RemoteViolationModel.fromJson(Map<String, dynamic> json) =>
      _$RemoteViolationModelFromJson(json);

  Map<String, dynamic> toJson() => _$RemoteViolationModelToJson(this);
}
