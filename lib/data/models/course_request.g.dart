// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CourseRequestImpl _$$CourseRequestImplFromJson(Map<String, dynamic> json) =>
    _$CourseRequestImpl(
      region: json['region'] as String,
      startTime: DateTime.parse(json['startTime'] as String),
      durationHours: (json['durationHours'] as num).toInt(),
      numberOfPeople: (json['numberOfPeople'] as num).toInt(),
      companionType: $enumDecode(_$CompanionTypeEnumMap, json['companionType']),
      preferences: (json['preferences'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      excludeTypes: (json['excludeTypes'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      budgetPerPerson: (json['budgetPerPerson'] as num?)?.toInt(),
      specialRequests: json['specialRequests'] as String?,
    );

Map<String, dynamic> _$$CourseRequestImplToJson(_$CourseRequestImpl instance) =>
    <String, dynamic>{
      'region': instance.region,
      'startTime': instance.startTime.toIso8601String(),
      'durationHours': instance.durationHours,
      'numberOfPeople': instance.numberOfPeople,
      'companionType': _$CompanionTypeEnumMap[instance.companionType]!,
      'preferences': instance.preferences,
      'excludeTypes': instance.excludeTypes,
      'budgetPerPerson': instance.budgetPerPerson,
      'specialRequests': instance.specialRequests,
    };

const _$CompanionTypeEnumMap = {
  CompanionType.lover: 'lover',
  CompanionType.friend: 'friend',
  CompanionType.family: 'family',
  CompanionType.colleague: 'colleague',
  CompanionType.solo: 'solo',
};

_$CourseResponseImpl _$$CourseResponseImplFromJson(Map<String, dynamic> json) =>
    _$CourseResponseImpl(
      title: json['title'] as String,
      places: (json['places'] as List<dynamic>)
          .map((e) => GeneratedPlace.fromJson(e as Map<String, dynamic>))
          .toList(),
      routes: (json['routes'] as List<dynamic>)
          .map((e) => RouteInfo.fromJson(e as Map<String, dynamic>))
          .toList(),
      summary: json['summary'] as String,
    );

Map<String, dynamic> _$$CourseResponseImplToJson(
        _$CourseResponseImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'places': instance.places,
      'routes': instance.routes,
      'summary': instance.summary,
    };

_$GeneratedPlaceImpl _$$GeneratedPlaceImplFromJson(Map<String, dynamic> json) =>
    _$GeneratedPlaceImpl(
      name: json['name'] as String,
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      type: json['type'] as String,
      estimatedCost: (json['estimatedCost'] as num).toInt(),
      durationMinutes: (json['durationMinutes'] as num).toInt(),
      description: json['description'] as String,
      placeId: json['placeId'] as String?,
      address: json['address'] as String?,
      imageUrl: json['imageUrl'] as String?,
    );

Map<String, dynamic> _$$GeneratedPlaceImplToJson(
        _$GeneratedPlaceImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'lat': instance.lat,
      'lng': instance.lng,
      'type': instance.type,
      'estimatedCost': instance.estimatedCost,
      'durationMinutes': instance.durationMinutes,
      'description': instance.description,
      'placeId': instance.placeId,
      'address': instance.address,
      'imageUrl': instance.imageUrl,
    };

_$RouteInfoImpl _$$RouteInfoImplFromJson(Map<String, dynamic> json) =>
    _$RouteInfoImpl(
      fromIndex: (json['fromIndex'] as num).toInt(),
      toIndex: (json['toIndex'] as num).toInt(),
      distanceMeters: (json['distanceMeters'] as num).toInt(),
      durationMinutes: (json['durationMinutes'] as num).toInt(),
      polyline: (json['polyline'] as List<dynamic>)
          .map((e) =>
              (e as List<dynamic>).map((e) => (e as num).toDouble()).toList())
          .toList(),
    );

Map<String, dynamic> _$$RouteInfoImplToJson(_$RouteInfoImpl instance) =>
    <String, dynamic>{
      'fromIndex': instance.fromIndex,
      'toIndex': instance.toIndex,
      'distanceMeters': instance.distanceMeters,
      'durationMinutes': instance.durationMinutes,
      'polyline': instance.polyline,
    };
