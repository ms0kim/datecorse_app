import 'package:freezed_annotation/freezed_annotation.dart';

part 'course_request.freezed.dart';
part 'course_request.g.dart';

enum CompanionType {
  @JsonValue('lover')
  lover,
  @JsonValue('friend')
  friend,
  @JsonValue('family')
  family,
  @JsonValue('colleague')
  colleague,
  @JsonValue('solo')
  solo,
}

@freezed
class CourseRequest with _$CourseRequest {
  const factory CourseRequest({
    required String region,
    required DateTime startTime,
    required int durationHours,
    required int numberOfPeople,
    required CompanionType companionType,
    @Default([]) List<String> preferences, // e.g., ['korean_food', 'quiet_cafe']
    @Default([]) List<String> excludeTypes, // e.g., ['alcohol', 'expensive']
    int? budgetPerPerson,
    String? specialRequests,
  }) = _CourseRequest;

  factory CourseRequest.fromJson(Map<String, dynamic> json) =>
      _$CourseRequestFromJson(json);
}

/// AI가 반환하는 코스 응답
@freezed
class CourseResponse with _$CourseResponse {
  const factory CourseResponse({
    required String title,
    required List<GeneratedPlace> places,
    required List<RouteInfo> routes,
    required String summary,
  }) = _CourseResponse;

  factory CourseResponse.fromJson(Map<String, dynamic> json) =>
      _$CourseResponseFromJson(json);
}

@freezed
class GeneratedPlace with _$GeneratedPlace {
  const factory GeneratedPlace({
    required String name,
    required double lat,
    required double lng,
    required String type,
    required int estimatedCost,
    required int durationMinutes,
    required String description,
    String? placeId,
    String? address,
    String? imageUrl,
  }) = _GeneratedPlace;

  factory GeneratedPlace.fromJson(Map<String, dynamic> json) =>
      _$GeneratedPlaceFromJson(json);
}

@freezed
class RouteInfo with _$RouteInfo {
  const factory RouteInfo({
    required int fromIndex,
    required int toIndex,
    required int distanceMeters,
    required int durationMinutes,
    required List<List<double>> polyline, // [[lat, lng], ...]
  }) = _RouteInfo;

  factory RouteInfo.fromJson(Map<String, dynamic> json) =>
      _$RouteInfoFromJson(json);
}
