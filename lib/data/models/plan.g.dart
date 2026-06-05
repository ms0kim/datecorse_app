// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PlanImpl _$$PlanImplFromJson(Map<String, dynamic> json) => _$PlanImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      region: json['region'] as String,
      date: DateTime.parse(json['date'] as String),
      status: $enumDecode(_$PlanStatusEnumMap, json['status']),
      createdBy: json['createdBy'] as String,
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => PlanItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      routeSegments: (json['routeSegments'] as List<dynamic>?)
              ?.map((e) => RouteSegment.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$PlanImplToJson(_$PlanImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'region': instance.region,
      'date': instance.date.toIso8601String(),
      'status': _$PlanStatusEnumMap[instance.status]!,
      'createdBy': instance.createdBy,
      'items': instance.items,
      'routeSegments': instance.routeSegments,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

const _$PlanStatusEnumMap = {
  PlanStatus.planning: 'planning',
  PlanStatus.confirmed: 'confirmed',
  PlanStatus.completed: 'completed',
};

_$RouteSegmentImpl _$$RouteSegmentImplFromJson(Map<String, dynamic> json) =>
    _$RouteSegmentImpl(
      fromItemId: json['fromItemId'] as String,
      toItemId: json['toItemId'] as String,
      distanceMeters: (json['distanceMeters'] as num).toInt(),
      durationMinutes: (json['durationMinutes'] as num).toInt(),
      polylinePoints: (json['polylinePoints'] as List<dynamic>)
          .map((e) => LatLng.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$RouteSegmentImplToJson(_$RouteSegmentImpl instance) =>
    <String, dynamic>{
      'fromItemId': instance.fromItemId,
      'toItemId': instance.toItemId,
      'distanceMeters': instance.distanceMeters,
      'durationMinutes': instance.durationMinutes,
      'polylinePoints': instance.polylinePoints,
    };

_$LatLngImpl _$$LatLngImplFromJson(Map<String, dynamic> json) => _$LatLngImpl(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );

Map<String, dynamic> _$$LatLngImplToJson(_$LatLngImpl instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
    };
