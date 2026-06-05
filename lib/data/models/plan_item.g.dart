// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PlanItemImpl _$$PlanItemImplFromJson(Map<String, dynamic> json) =>
    _$PlanItemImpl(
      id: json['id'] as String,
      planId: json['planId'] as String,
      placeName: json['placeName'] as String,
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      type: $enumDecode(_$PlaceTypeEnumMap, json['type']),
      orderIndex: (json['orderIndex'] as num).toInt(),
      estimatedCost: (json['estimatedCost'] as num).toInt(),
      arrivalTime: DateTime.parse(json['arrivalTime'] as String),
      durationMinutes: (json['durationMinutes'] as num).toInt(),
      placeId: json['placeId'] as String?,
      address: json['address'] as String?,
      imageUrl: json['imageUrl'] as String?,
      description: json['description'] as String?,
      isSelected: json['isSelected'] as bool? ?? true,
    );

Map<String, dynamic> _$$PlanItemImplToJson(_$PlanItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'planId': instance.planId,
      'placeName': instance.placeName,
      'lat': instance.lat,
      'lng': instance.lng,
      'type': _$PlaceTypeEnumMap[instance.type]!,
      'orderIndex': instance.orderIndex,
      'estimatedCost': instance.estimatedCost,
      'arrivalTime': instance.arrivalTime.toIso8601String(),
      'durationMinutes': instance.durationMinutes,
      'placeId': instance.placeId,
      'address': instance.address,
      'imageUrl': instance.imageUrl,
      'description': instance.description,
      'isSelected': instance.isSelected,
    };

const _$PlaceTypeEnumMap = {
  PlaceType.food: 'food',
  PlaceType.cafe: 'cafe',
  PlaceType.activity: 'activity',
  PlaceType.shopping: 'shopping',
  PlaceType.entertainment: 'entertainment',
};
