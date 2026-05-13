// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'remote_violation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RemoteViolationModel _$RemoteViolationModelFromJson(
        Map<String, dynamic> json) =>
    RemoteViolationModel(
      violationId: json['violationId'] as String?,
      vehicleName: json['vehicleName'] as String?,
      speedKmh: (json['speedKmh'] as num?)?.toDouble(),
      limitKmh: (json['limitKmh'] as num?)?.toDouble(),
      lat: (json['lat'] as num?)?.toDouble(),
      lon: (json['lon'] as num?)?.toDouble(),
      detectedAt: json['detectedAt'] as String?,
      limitSource: json['limitSource'] as String?,
    );

Map<String, dynamic> _$RemoteViolationModelToJson(
        RemoteViolationModel instance) =>
    <String, dynamic>{
      'violationId': instance.violationId,
      'vehicleName': instance.vehicleName,
      'speedKmh': instance.speedKmh,
      'limitKmh': instance.limitKmh,
      'lat': instance.lat,
      'lon': instance.lon,
      'detectedAt': instance.detectedAt,
      'limitSource': instance.limitSource,
    };
