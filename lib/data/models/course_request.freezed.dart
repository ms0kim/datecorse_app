// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'course_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CourseRequest _$CourseRequestFromJson(Map<String, dynamic> json) {
  return _CourseRequest.fromJson(json);
}

/// @nodoc
mixin _$CourseRequest {
  String get region => throw _privateConstructorUsedError;
  DateTime get startTime => throw _privateConstructorUsedError;
  int get durationHours => throw _privateConstructorUsedError;
  int get numberOfPeople => throw _privateConstructorUsedError;
  CompanionType get companionType => throw _privateConstructorUsedError;
  List<String> get preferences =>
      throw _privateConstructorUsedError; // e.g., ['korean_food', 'quiet_cafe']
  List<String> get excludeTypes =>
      throw _privateConstructorUsedError; // e.g., ['alcohol', 'expensive']
  int? get budgetPerPerson => throw _privateConstructorUsedError;
  String? get specialRequests => throw _privateConstructorUsedError;

  /// Serializes this CourseRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CourseRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CourseRequestCopyWith<CourseRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CourseRequestCopyWith<$Res> {
  factory $CourseRequestCopyWith(
          CourseRequest value, $Res Function(CourseRequest) then) =
      _$CourseRequestCopyWithImpl<$Res, CourseRequest>;
  @useResult
  $Res call(
      {String region,
      DateTime startTime,
      int durationHours,
      int numberOfPeople,
      CompanionType companionType,
      List<String> preferences,
      List<String> excludeTypes,
      int? budgetPerPerson,
      String? specialRequests});
}

/// @nodoc
class _$CourseRequestCopyWithImpl<$Res, $Val extends CourseRequest>
    implements $CourseRequestCopyWith<$Res> {
  _$CourseRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CourseRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? region = null,
    Object? startTime = null,
    Object? durationHours = null,
    Object? numberOfPeople = null,
    Object? companionType = null,
    Object? preferences = null,
    Object? excludeTypes = null,
    Object? budgetPerPerson = freezed,
    Object? specialRequests = freezed,
  }) {
    return _then(_value.copyWith(
      region: null == region
          ? _value.region
          : region // ignore: cast_nullable_to_non_nullable
              as String,
      startTime: null == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      durationHours: null == durationHours
          ? _value.durationHours
          : durationHours // ignore: cast_nullable_to_non_nullable
              as int,
      numberOfPeople: null == numberOfPeople
          ? _value.numberOfPeople
          : numberOfPeople // ignore: cast_nullable_to_non_nullable
              as int,
      companionType: null == companionType
          ? _value.companionType
          : companionType // ignore: cast_nullable_to_non_nullable
              as CompanionType,
      preferences: null == preferences
          ? _value.preferences
          : preferences // ignore: cast_nullable_to_non_nullable
              as List<String>,
      excludeTypes: null == excludeTypes
          ? _value.excludeTypes
          : excludeTypes // ignore: cast_nullable_to_non_nullable
              as List<String>,
      budgetPerPerson: freezed == budgetPerPerson
          ? _value.budgetPerPerson
          : budgetPerPerson // ignore: cast_nullable_to_non_nullable
              as int?,
      specialRequests: freezed == specialRequests
          ? _value.specialRequests
          : specialRequests // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CourseRequestImplCopyWith<$Res>
    implements $CourseRequestCopyWith<$Res> {
  factory _$$CourseRequestImplCopyWith(
          _$CourseRequestImpl value, $Res Function(_$CourseRequestImpl) then) =
      __$$CourseRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String region,
      DateTime startTime,
      int durationHours,
      int numberOfPeople,
      CompanionType companionType,
      List<String> preferences,
      List<String> excludeTypes,
      int? budgetPerPerson,
      String? specialRequests});
}

/// @nodoc
class __$$CourseRequestImplCopyWithImpl<$Res>
    extends _$CourseRequestCopyWithImpl<$Res, _$CourseRequestImpl>
    implements _$$CourseRequestImplCopyWith<$Res> {
  __$$CourseRequestImplCopyWithImpl(
      _$CourseRequestImpl _value, $Res Function(_$CourseRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of CourseRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? region = null,
    Object? startTime = null,
    Object? durationHours = null,
    Object? numberOfPeople = null,
    Object? companionType = null,
    Object? preferences = null,
    Object? excludeTypes = null,
    Object? budgetPerPerson = freezed,
    Object? specialRequests = freezed,
  }) {
    return _then(_$CourseRequestImpl(
      region: null == region
          ? _value.region
          : region // ignore: cast_nullable_to_non_nullable
              as String,
      startTime: null == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      durationHours: null == durationHours
          ? _value.durationHours
          : durationHours // ignore: cast_nullable_to_non_nullable
              as int,
      numberOfPeople: null == numberOfPeople
          ? _value.numberOfPeople
          : numberOfPeople // ignore: cast_nullable_to_non_nullable
              as int,
      companionType: null == companionType
          ? _value.companionType
          : companionType // ignore: cast_nullable_to_non_nullable
              as CompanionType,
      preferences: null == preferences
          ? _value._preferences
          : preferences // ignore: cast_nullable_to_non_nullable
              as List<String>,
      excludeTypes: null == excludeTypes
          ? _value._excludeTypes
          : excludeTypes // ignore: cast_nullable_to_non_nullable
              as List<String>,
      budgetPerPerson: freezed == budgetPerPerson
          ? _value.budgetPerPerson
          : budgetPerPerson // ignore: cast_nullable_to_non_nullable
              as int?,
      specialRequests: freezed == specialRequests
          ? _value.specialRequests
          : specialRequests // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CourseRequestImpl implements _CourseRequest {
  const _$CourseRequestImpl(
      {required this.region,
      required this.startTime,
      required this.durationHours,
      required this.numberOfPeople,
      required this.companionType,
      final List<String> preferences = const [],
      final List<String> excludeTypes = const [],
      this.budgetPerPerson,
      this.specialRequests})
      : _preferences = preferences,
        _excludeTypes = excludeTypes;

  factory _$CourseRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CourseRequestImplFromJson(json);

  @override
  final String region;
  @override
  final DateTime startTime;
  @override
  final int durationHours;
  @override
  final int numberOfPeople;
  @override
  final CompanionType companionType;
  final List<String> _preferences;
  @override
  @JsonKey()
  List<String> get preferences {
    if (_preferences is EqualUnmodifiableListView) return _preferences;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_preferences);
  }

// e.g., ['korean_food', 'quiet_cafe']
  final List<String> _excludeTypes;
// e.g., ['korean_food', 'quiet_cafe']
  @override
  @JsonKey()
  List<String> get excludeTypes {
    if (_excludeTypes is EqualUnmodifiableListView) return _excludeTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_excludeTypes);
  }

// e.g., ['alcohol', 'expensive']
  @override
  final int? budgetPerPerson;
  @override
  final String? specialRequests;

  @override
  String toString() {
    return 'CourseRequest(region: $region, startTime: $startTime, durationHours: $durationHours, numberOfPeople: $numberOfPeople, companionType: $companionType, preferences: $preferences, excludeTypes: $excludeTypes, budgetPerPerson: $budgetPerPerson, specialRequests: $specialRequests)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CourseRequestImpl &&
            (identical(other.region, region) || other.region == region) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.durationHours, durationHours) ||
                other.durationHours == durationHours) &&
            (identical(other.numberOfPeople, numberOfPeople) ||
                other.numberOfPeople == numberOfPeople) &&
            (identical(other.companionType, companionType) ||
                other.companionType == companionType) &&
            const DeepCollectionEquality()
                .equals(other._preferences, _preferences) &&
            const DeepCollectionEquality()
                .equals(other._excludeTypes, _excludeTypes) &&
            (identical(other.budgetPerPerson, budgetPerPerson) ||
                other.budgetPerPerson == budgetPerPerson) &&
            (identical(other.specialRequests, specialRequests) ||
                other.specialRequests == specialRequests));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      region,
      startTime,
      durationHours,
      numberOfPeople,
      companionType,
      const DeepCollectionEquality().hash(_preferences),
      const DeepCollectionEquality().hash(_excludeTypes),
      budgetPerPerson,
      specialRequests);

  /// Create a copy of CourseRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CourseRequestImplCopyWith<_$CourseRequestImpl> get copyWith =>
      __$$CourseRequestImplCopyWithImpl<_$CourseRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CourseRequestImplToJson(
      this,
    );
  }
}

abstract class _CourseRequest implements CourseRequest {
  const factory _CourseRequest(
      {required final String region,
      required final DateTime startTime,
      required final int durationHours,
      required final int numberOfPeople,
      required final CompanionType companionType,
      final List<String> preferences,
      final List<String> excludeTypes,
      final int? budgetPerPerson,
      final String? specialRequests}) = _$CourseRequestImpl;

  factory _CourseRequest.fromJson(Map<String, dynamic> json) =
      _$CourseRequestImpl.fromJson;

  @override
  String get region;
  @override
  DateTime get startTime;
  @override
  int get durationHours;
  @override
  int get numberOfPeople;
  @override
  CompanionType get companionType;
  @override
  List<String> get preferences; // e.g., ['korean_food', 'quiet_cafe']
  @override
  List<String> get excludeTypes; // e.g., ['alcohol', 'expensive']
  @override
  int? get budgetPerPerson;
  @override
  String? get specialRequests;

  /// Create a copy of CourseRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CourseRequestImplCopyWith<_$CourseRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CourseResponse _$CourseResponseFromJson(Map<String, dynamic> json) {
  return _CourseResponse.fromJson(json);
}

/// @nodoc
mixin _$CourseResponse {
  String get title => throw _privateConstructorUsedError;
  List<GeneratedPlace> get places => throw _privateConstructorUsedError;
  List<RouteInfo> get routes => throw _privateConstructorUsedError;
  String get summary => throw _privateConstructorUsedError;

  /// Serializes this CourseResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CourseResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CourseResponseCopyWith<CourseResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CourseResponseCopyWith<$Res> {
  factory $CourseResponseCopyWith(
          CourseResponse value, $Res Function(CourseResponse) then) =
      _$CourseResponseCopyWithImpl<$Res, CourseResponse>;
  @useResult
  $Res call(
      {String title,
      List<GeneratedPlace> places,
      List<RouteInfo> routes,
      String summary});
}

/// @nodoc
class _$CourseResponseCopyWithImpl<$Res, $Val extends CourseResponse>
    implements $CourseResponseCopyWith<$Res> {
  _$CourseResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CourseResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? places = null,
    Object? routes = null,
    Object? summary = null,
  }) {
    return _then(_value.copyWith(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      places: null == places
          ? _value.places
          : places // ignore: cast_nullable_to_non_nullable
              as List<GeneratedPlace>,
      routes: null == routes
          ? _value.routes
          : routes // ignore: cast_nullable_to_non_nullable
              as List<RouteInfo>,
      summary: null == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CourseResponseImplCopyWith<$Res>
    implements $CourseResponseCopyWith<$Res> {
  factory _$$CourseResponseImplCopyWith(_$CourseResponseImpl value,
          $Res Function(_$CourseResponseImpl) then) =
      __$$CourseResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String title,
      List<GeneratedPlace> places,
      List<RouteInfo> routes,
      String summary});
}

/// @nodoc
class __$$CourseResponseImplCopyWithImpl<$Res>
    extends _$CourseResponseCopyWithImpl<$Res, _$CourseResponseImpl>
    implements _$$CourseResponseImplCopyWith<$Res> {
  __$$CourseResponseImplCopyWithImpl(
      _$CourseResponseImpl _value, $Res Function(_$CourseResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of CourseResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? places = null,
    Object? routes = null,
    Object? summary = null,
  }) {
    return _then(_$CourseResponseImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      places: null == places
          ? _value._places
          : places // ignore: cast_nullable_to_non_nullable
              as List<GeneratedPlace>,
      routes: null == routes
          ? _value._routes
          : routes // ignore: cast_nullable_to_non_nullable
              as List<RouteInfo>,
      summary: null == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CourseResponseImpl implements _CourseResponse {
  const _$CourseResponseImpl(
      {required this.title,
      required final List<GeneratedPlace> places,
      required final List<RouteInfo> routes,
      required this.summary})
      : _places = places,
        _routes = routes;

  factory _$CourseResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CourseResponseImplFromJson(json);

  @override
  final String title;
  final List<GeneratedPlace> _places;
  @override
  List<GeneratedPlace> get places {
    if (_places is EqualUnmodifiableListView) return _places;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_places);
  }

  final List<RouteInfo> _routes;
  @override
  List<RouteInfo> get routes {
    if (_routes is EqualUnmodifiableListView) return _routes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_routes);
  }

  @override
  final String summary;

  @override
  String toString() {
    return 'CourseResponse(title: $title, places: $places, routes: $routes, summary: $summary)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CourseResponseImpl &&
            (identical(other.title, title) || other.title == title) &&
            const DeepCollectionEquality().equals(other._places, _places) &&
            const DeepCollectionEquality().equals(other._routes, _routes) &&
            (identical(other.summary, summary) || other.summary == summary));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      title,
      const DeepCollectionEquality().hash(_places),
      const DeepCollectionEquality().hash(_routes),
      summary);

  /// Create a copy of CourseResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CourseResponseImplCopyWith<_$CourseResponseImpl> get copyWith =>
      __$$CourseResponseImplCopyWithImpl<_$CourseResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CourseResponseImplToJson(
      this,
    );
  }
}

abstract class _CourseResponse implements CourseResponse {
  const factory _CourseResponse(
      {required final String title,
      required final List<GeneratedPlace> places,
      required final List<RouteInfo> routes,
      required final String summary}) = _$CourseResponseImpl;

  factory _CourseResponse.fromJson(Map<String, dynamic> json) =
      _$CourseResponseImpl.fromJson;

  @override
  String get title;
  @override
  List<GeneratedPlace> get places;
  @override
  List<RouteInfo> get routes;
  @override
  String get summary;

  /// Create a copy of CourseResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CourseResponseImplCopyWith<_$CourseResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

GeneratedPlace _$GeneratedPlaceFromJson(Map<String, dynamic> json) {
  return _GeneratedPlace.fromJson(json);
}

/// @nodoc
mixin _$GeneratedPlace {
  String get name => throw _privateConstructorUsedError;
  double get lat => throw _privateConstructorUsedError;
  double get lng => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  int get estimatedCost => throw _privateConstructorUsedError;
  int get durationMinutes => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String? get placeId => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;

  /// Serializes this GeneratedPlace to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GeneratedPlace
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GeneratedPlaceCopyWith<GeneratedPlace> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GeneratedPlaceCopyWith<$Res> {
  factory $GeneratedPlaceCopyWith(
          GeneratedPlace value, $Res Function(GeneratedPlace) then) =
      _$GeneratedPlaceCopyWithImpl<$Res, GeneratedPlace>;
  @useResult
  $Res call(
      {String name,
      double lat,
      double lng,
      String type,
      int estimatedCost,
      int durationMinutes,
      String description,
      String? placeId,
      String? address,
      String? imageUrl});
}

/// @nodoc
class _$GeneratedPlaceCopyWithImpl<$Res, $Val extends GeneratedPlace>
    implements $GeneratedPlaceCopyWith<$Res> {
  _$GeneratedPlaceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GeneratedPlace
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? lat = null,
    Object? lng = null,
    Object? type = null,
    Object? estimatedCost = null,
    Object? durationMinutes = null,
    Object? description = null,
    Object? placeId = freezed,
    Object? address = freezed,
    Object? imageUrl = freezed,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      lat: null == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double,
      lng: null == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      estimatedCost: null == estimatedCost
          ? _value.estimatedCost
          : estimatedCost // ignore: cast_nullable_to_non_nullable
              as int,
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      placeId: freezed == placeId
          ? _value.placeId
          : placeId // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GeneratedPlaceImplCopyWith<$Res>
    implements $GeneratedPlaceCopyWith<$Res> {
  factory _$$GeneratedPlaceImplCopyWith(_$GeneratedPlaceImpl value,
          $Res Function(_$GeneratedPlaceImpl) then) =
      __$$GeneratedPlaceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String name,
      double lat,
      double lng,
      String type,
      int estimatedCost,
      int durationMinutes,
      String description,
      String? placeId,
      String? address,
      String? imageUrl});
}

/// @nodoc
class __$$GeneratedPlaceImplCopyWithImpl<$Res>
    extends _$GeneratedPlaceCopyWithImpl<$Res, _$GeneratedPlaceImpl>
    implements _$$GeneratedPlaceImplCopyWith<$Res> {
  __$$GeneratedPlaceImplCopyWithImpl(
      _$GeneratedPlaceImpl _value, $Res Function(_$GeneratedPlaceImpl) _then)
      : super(_value, _then);

  /// Create a copy of GeneratedPlace
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? lat = null,
    Object? lng = null,
    Object? type = null,
    Object? estimatedCost = null,
    Object? durationMinutes = null,
    Object? description = null,
    Object? placeId = freezed,
    Object? address = freezed,
    Object? imageUrl = freezed,
  }) {
    return _then(_$GeneratedPlaceImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      lat: null == lat
          ? _value.lat
          : lat // ignore: cast_nullable_to_non_nullable
              as double,
      lng: null == lng
          ? _value.lng
          : lng // ignore: cast_nullable_to_non_nullable
              as double,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      estimatedCost: null == estimatedCost
          ? _value.estimatedCost
          : estimatedCost // ignore: cast_nullable_to_non_nullable
              as int,
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      placeId: freezed == placeId
          ? _value.placeId
          : placeId // ignore: cast_nullable_to_non_nullable
              as String?,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GeneratedPlaceImpl implements _GeneratedPlace {
  const _$GeneratedPlaceImpl(
      {required this.name,
      required this.lat,
      required this.lng,
      required this.type,
      required this.estimatedCost,
      required this.durationMinutes,
      required this.description,
      this.placeId,
      this.address,
      this.imageUrl});

  factory _$GeneratedPlaceImpl.fromJson(Map<String, dynamic> json) =>
      _$$GeneratedPlaceImplFromJson(json);

  @override
  final String name;
  @override
  final double lat;
  @override
  final double lng;
  @override
  final String type;
  @override
  final int estimatedCost;
  @override
  final int durationMinutes;
  @override
  final String description;
  @override
  final String? placeId;
  @override
  final String? address;
  @override
  final String? imageUrl;

  @override
  String toString() {
    return 'GeneratedPlace(name: $name, lat: $lat, lng: $lng, type: $type, estimatedCost: $estimatedCost, durationMinutes: $durationMinutes, description: $description, placeId: $placeId, address: $address, imageUrl: $imageUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GeneratedPlaceImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.lng, lng) || other.lng == lng) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.estimatedCost, estimatedCost) ||
                other.estimatedCost == estimatedCost) &&
            (identical(other.durationMinutes, durationMinutes) ||
                other.durationMinutes == durationMinutes) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.placeId, placeId) || other.placeId == placeId) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, lat, lng, type,
      estimatedCost, durationMinutes, description, placeId, address, imageUrl);

  /// Create a copy of GeneratedPlace
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GeneratedPlaceImplCopyWith<_$GeneratedPlaceImpl> get copyWith =>
      __$$GeneratedPlaceImplCopyWithImpl<_$GeneratedPlaceImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GeneratedPlaceImplToJson(
      this,
    );
  }
}

abstract class _GeneratedPlace implements GeneratedPlace {
  const factory _GeneratedPlace(
      {required final String name,
      required final double lat,
      required final double lng,
      required final String type,
      required final int estimatedCost,
      required final int durationMinutes,
      required final String description,
      final String? placeId,
      final String? address,
      final String? imageUrl}) = _$GeneratedPlaceImpl;

  factory _GeneratedPlace.fromJson(Map<String, dynamic> json) =
      _$GeneratedPlaceImpl.fromJson;

  @override
  String get name;
  @override
  double get lat;
  @override
  double get lng;
  @override
  String get type;
  @override
  int get estimatedCost;
  @override
  int get durationMinutes;
  @override
  String get description;
  @override
  String? get placeId;
  @override
  String? get address;
  @override
  String? get imageUrl;

  /// Create a copy of GeneratedPlace
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GeneratedPlaceImplCopyWith<_$GeneratedPlaceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RouteInfo _$RouteInfoFromJson(Map<String, dynamic> json) {
  return _RouteInfo.fromJson(json);
}

/// @nodoc
mixin _$RouteInfo {
  int get fromIndex => throw _privateConstructorUsedError;
  int get toIndex => throw _privateConstructorUsedError;
  int get distanceMeters => throw _privateConstructorUsedError;
  int get durationMinutes => throw _privateConstructorUsedError;
  List<List<double>> get polyline => throw _privateConstructorUsedError;

  /// Serializes this RouteInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RouteInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RouteInfoCopyWith<RouteInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RouteInfoCopyWith<$Res> {
  factory $RouteInfoCopyWith(RouteInfo value, $Res Function(RouteInfo) then) =
      _$RouteInfoCopyWithImpl<$Res, RouteInfo>;
  @useResult
  $Res call(
      {int fromIndex,
      int toIndex,
      int distanceMeters,
      int durationMinutes,
      List<List<double>> polyline});
}

/// @nodoc
class _$RouteInfoCopyWithImpl<$Res, $Val extends RouteInfo>
    implements $RouteInfoCopyWith<$Res> {
  _$RouteInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RouteInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromIndex = null,
    Object? toIndex = null,
    Object? distanceMeters = null,
    Object? durationMinutes = null,
    Object? polyline = null,
  }) {
    return _then(_value.copyWith(
      fromIndex: null == fromIndex
          ? _value.fromIndex
          : fromIndex // ignore: cast_nullable_to_non_nullable
              as int,
      toIndex: null == toIndex
          ? _value.toIndex
          : toIndex // ignore: cast_nullable_to_non_nullable
              as int,
      distanceMeters: null == distanceMeters
          ? _value.distanceMeters
          : distanceMeters // ignore: cast_nullable_to_non_nullable
              as int,
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      polyline: null == polyline
          ? _value.polyline
          : polyline // ignore: cast_nullable_to_non_nullable
              as List<List<double>>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RouteInfoImplCopyWith<$Res>
    implements $RouteInfoCopyWith<$Res> {
  factory _$$RouteInfoImplCopyWith(
          _$RouteInfoImpl value, $Res Function(_$RouteInfoImpl) then) =
      __$$RouteInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int fromIndex,
      int toIndex,
      int distanceMeters,
      int durationMinutes,
      List<List<double>> polyline});
}

/// @nodoc
class __$$RouteInfoImplCopyWithImpl<$Res>
    extends _$RouteInfoCopyWithImpl<$Res, _$RouteInfoImpl>
    implements _$$RouteInfoImplCopyWith<$Res> {
  __$$RouteInfoImplCopyWithImpl(
      _$RouteInfoImpl _value, $Res Function(_$RouteInfoImpl) _then)
      : super(_value, _then);

  /// Create a copy of RouteInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromIndex = null,
    Object? toIndex = null,
    Object? distanceMeters = null,
    Object? durationMinutes = null,
    Object? polyline = null,
  }) {
    return _then(_$RouteInfoImpl(
      fromIndex: null == fromIndex
          ? _value.fromIndex
          : fromIndex // ignore: cast_nullable_to_non_nullable
              as int,
      toIndex: null == toIndex
          ? _value.toIndex
          : toIndex // ignore: cast_nullable_to_non_nullable
              as int,
      distanceMeters: null == distanceMeters
          ? _value.distanceMeters
          : distanceMeters // ignore: cast_nullable_to_non_nullable
              as int,
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      polyline: null == polyline
          ? _value._polyline
          : polyline // ignore: cast_nullable_to_non_nullable
              as List<List<double>>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RouteInfoImpl implements _RouteInfo {
  const _$RouteInfoImpl(
      {required this.fromIndex,
      required this.toIndex,
      required this.distanceMeters,
      required this.durationMinutes,
      required final List<List<double>> polyline})
      : _polyline = polyline;

  factory _$RouteInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$RouteInfoImplFromJson(json);

  @override
  final int fromIndex;
  @override
  final int toIndex;
  @override
  final int distanceMeters;
  @override
  final int durationMinutes;
  final List<List<double>> _polyline;
  @override
  List<List<double>> get polyline {
    if (_polyline is EqualUnmodifiableListView) return _polyline;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_polyline);
  }

  @override
  String toString() {
    return 'RouteInfo(fromIndex: $fromIndex, toIndex: $toIndex, distanceMeters: $distanceMeters, durationMinutes: $durationMinutes, polyline: $polyline)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RouteInfoImpl &&
            (identical(other.fromIndex, fromIndex) ||
                other.fromIndex == fromIndex) &&
            (identical(other.toIndex, toIndex) || other.toIndex == toIndex) &&
            (identical(other.distanceMeters, distanceMeters) ||
                other.distanceMeters == distanceMeters) &&
            (identical(other.durationMinutes, durationMinutes) ||
                other.durationMinutes == durationMinutes) &&
            const DeepCollectionEquality().equals(other._polyline, _polyline));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      fromIndex,
      toIndex,
      distanceMeters,
      durationMinutes,
      const DeepCollectionEquality().hash(_polyline));

  /// Create a copy of RouteInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RouteInfoImplCopyWith<_$RouteInfoImpl> get copyWith =>
      __$$RouteInfoImplCopyWithImpl<_$RouteInfoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RouteInfoImplToJson(
      this,
    );
  }
}

abstract class _RouteInfo implements RouteInfo {
  const factory _RouteInfo(
      {required final int fromIndex,
      required final int toIndex,
      required final int distanceMeters,
      required final int durationMinutes,
      required final List<List<double>> polyline}) = _$RouteInfoImpl;

  factory _RouteInfo.fromJson(Map<String, dynamic> json) =
      _$RouteInfoImpl.fromJson;

  @override
  int get fromIndex;
  @override
  int get toIndex;
  @override
  int get distanceMeters;
  @override
  int get durationMinutes;
  @override
  List<List<double>> get polyline;

  /// Create a copy of RouteInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RouteInfoImplCopyWith<_$RouteInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
