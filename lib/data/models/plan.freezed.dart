// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Plan _$PlanFromJson(Map<String, dynamic> json) {
  return _Plan.fromJson(json);
}

/// @nodoc
mixin _$Plan {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get region => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  PlanStatus get status => throw _privateConstructorUsedError;
  String get createdBy => throw _privateConstructorUsedError;
  List<PlanItem> get items => throw _privateConstructorUsedError;
  List<RouteSegment> get routeSegments => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this Plan to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Plan
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PlanCopyWith<Plan> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlanCopyWith<$Res> {
  factory $PlanCopyWith(Plan value, $Res Function(Plan) then) =
      _$PlanCopyWithImpl<$Res, Plan>;
  @useResult
  $Res call(
      {String id,
      String title,
      String region,
      DateTime date,
      PlanStatus status,
      String createdBy,
      List<PlanItem> items,
      List<RouteSegment> routeSegments,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$PlanCopyWithImpl<$Res, $Val extends Plan>
    implements $PlanCopyWith<$Res> {
  _$PlanCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Plan
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? region = null,
    Object? date = null,
    Object? status = null,
    Object? createdBy = null,
    Object? items = null,
    Object? routeSegments = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      region: null == region
          ? _value.region
          : region // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as PlanStatus,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String,
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PlanItem>,
      routeSegments: null == routeSegments
          ? _value.routeSegments
          : routeSegments // ignore: cast_nullable_to_non_nullable
              as List<RouteSegment>,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PlanImplCopyWith<$Res> implements $PlanCopyWith<$Res> {
  factory _$$PlanImplCopyWith(
          _$PlanImpl value, $Res Function(_$PlanImpl) then) =
      __$$PlanImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String region,
      DateTime date,
      PlanStatus status,
      String createdBy,
      List<PlanItem> items,
      List<RouteSegment> routeSegments,
      DateTime? createdAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$PlanImplCopyWithImpl<$Res>
    extends _$PlanCopyWithImpl<$Res, _$PlanImpl>
    implements _$$PlanImplCopyWith<$Res> {
  __$$PlanImplCopyWithImpl(_$PlanImpl _value, $Res Function(_$PlanImpl) _then)
      : super(_value, _then);

  /// Create a copy of Plan
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? region = null,
    Object? date = null,
    Object? status = null,
    Object? createdBy = null,
    Object? items = null,
    Object? routeSegments = null,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$PlanImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      region: null == region
          ? _value.region
          : region // ignore: cast_nullable_to_non_nullable
              as String,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as PlanStatus,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String,
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PlanItem>,
      routeSegments: null == routeSegments
          ? _value._routeSegments
          : routeSegments // ignore: cast_nullable_to_non_nullable
              as List<RouteSegment>,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PlanImpl extends _Plan {
  const _$PlanImpl(
      {required this.id,
      required this.title,
      required this.region,
      required this.date,
      required this.status,
      required this.createdBy,
      final List<PlanItem> items = const [],
      final List<RouteSegment> routeSegments = const [],
      this.createdAt,
      this.updatedAt})
      : _items = items,
        _routeSegments = routeSegments,
        super._();

  factory _$PlanImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlanImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String region;
  @override
  final DateTime date;
  @override
  final PlanStatus status;
  @override
  final String createdBy;
  final List<PlanItem> _items;
  @override
  @JsonKey()
  List<PlanItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  final List<RouteSegment> _routeSegments;
  @override
  @JsonKey()
  List<RouteSegment> get routeSegments {
    if (_routeSegments is EqualUnmodifiableListView) return _routeSegments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_routeSegments);
  }

  @override
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'Plan(id: $id, title: $title, region: $region, date: $date, status: $status, createdBy: $createdBy, items: $items, routeSegments: $routeSegments, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlanImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.region, region) || other.region == region) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            const DeepCollectionEquality()
                .equals(other._routeSegments, _routeSegments) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      region,
      date,
      status,
      createdBy,
      const DeepCollectionEquality().hash(_items),
      const DeepCollectionEquality().hash(_routeSegments),
      createdAt,
      updatedAt);

  /// Create a copy of Plan
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlanImplCopyWith<_$PlanImpl> get copyWith =>
      __$$PlanImplCopyWithImpl<_$PlanImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlanImplToJson(
      this,
    );
  }
}

abstract class _Plan extends Plan {
  const factory _Plan(
      {required final String id,
      required final String title,
      required final String region,
      required final DateTime date,
      required final PlanStatus status,
      required final String createdBy,
      final List<PlanItem> items,
      final List<RouteSegment> routeSegments,
      final DateTime? createdAt,
      final DateTime? updatedAt}) = _$PlanImpl;
  const _Plan._() : super._();

  factory _Plan.fromJson(Map<String, dynamic> json) = _$PlanImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get region;
  @override
  DateTime get date;
  @override
  PlanStatus get status;
  @override
  String get createdBy;
  @override
  List<PlanItem> get items;
  @override
  List<RouteSegment> get routeSegments;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;

  /// Create a copy of Plan
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlanImplCopyWith<_$PlanImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RouteSegment _$RouteSegmentFromJson(Map<String, dynamic> json) {
  return _RouteSegment.fromJson(json);
}

/// @nodoc
mixin _$RouteSegment {
  String get fromItemId => throw _privateConstructorUsedError;
  String get toItemId => throw _privateConstructorUsedError;
  int get distanceMeters => throw _privateConstructorUsedError;
  int get durationMinutes => throw _privateConstructorUsedError;
  List<LatLng> get polylinePoints => throw _privateConstructorUsedError;

  /// Serializes this RouteSegment to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RouteSegment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RouteSegmentCopyWith<RouteSegment> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RouteSegmentCopyWith<$Res> {
  factory $RouteSegmentCopyWith(
          RouteSegment value, $Res Function(RouteSegment) then) =
      _$RouteSegmentCopyWithImpl<$Res, RouteSegment>;
  @useResult
  $Res call(
      {String fromItemId,
      String toItemId,
      int distanceMeters,
      int durationMinutes,
      List<LatLng> polylinePoints});
}

/// @nodoc
class _$RouteSegmentCopyWithImpl<$Res, $Val extends RouteSegment>
    implements $RouteSegmentCopyWith<$Res> {
  _$RouteSegmentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RouteSegment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromItemId = null,
    Object? toItemId = null,
    Object? distanceMeters = null,
    Object? durationMinutes = null,
    Object? polylinePoints = null,
  }) {
    return _then(_value.copyWith(
      fromItemId: null == fromItemId
          ? _value.fromItemId
          : fromItemId // ignore: cast_nullable_to_non_nullable
              as String,
      toItemId: null == toItemId
          ? _value.toItemId
          : toItemId // ignore: cast_nullable_to_non_nullable
              as String,
      distanceMeters: null == distanceMeters
          ? _value.distanceMeters
          : distanceMeters // ignore: cast_nullable_to_non_nullable
              as int,
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      polylinePoints: null == polylinePoints
          ? _value.polylinePoints
          : polylinePoints // ignore: cast_nullable_to_non_nullable
              as List<LatLng>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RouteSegmentImplCopyWith<$Res>
    implements $RouteSegmentCopyWith<$Res> {
  factory _$$RouteSegmentImplCopyWith(
          _$RouteSegmentImpl value, $Res Function(_$RouteSegmentImpl) then) =
      __$$RouteSegmentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String fromItemId,
      String toItemId,
      int distanceMeters,
      int durationMinutes,
      List<LatLng> polylinePoints});
}

/// @nodoc
class __$$RouteSegmentImplCopyWithImpl<$Res>
    extends _$RouteSegmentCopyWithImpl<$Res, _$RouteSegmentImpl>
    implements _$$RouteSegmentImplCopyWith<$Res> {
  __$$RouteSegmentImplCopyWithImpl(
      _$RouteSegmentImpl _value, $Res Function(_$RouteSegmentImpl) _then)
      : super(_value, _then);

  /// Create a copy of RouteSegment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fromItemId = null,
    Object? toItemId = null,
    Object? distanceMeters = null,
    Object? durationMinutes = null,
    Object? polylinePoints = null,
  }) {
    return _then(_$RouteSegmentImpl(
      fromItemId: null == fromItemId
          ? _value.fromItemId
          : fromItemId // ignore: cast_nullable_to_non_nullable
              as String,
      toItemId: null == toItemId
          ? _value.toItemId
          : toItemId // ignore: cast_nullable_to_non_nullable
              as String,
      distanceMeters: null == distanceMeters
          ? _value.distanceMeters
          : distanceMeters // ignore: cast_nullable_to_non_nullable
              as int,
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      polylinePoints: null == polylinePoints
          ? _value._polylinePoints
          : polylinePoints // ignore: cast_nullable_to_non_nullable
              as List<LatLng>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RouteSegmentImpl implements _RouteSegment {
  const _$RouteSegmentImpl(
      {required this.fromItemId,
      required this.toItemId,
      required this.distanceMeters,
      required this.durationMinutes,
      required final List<LatLng> polylinePoints})
      : _polylinePoints = polylinePoints;

  factory _$RouteSegmentImpl.fromJson(Map<String, dynamic> json) =>
      _$$RouteSegmentImplFromJson(json);

  @override
  final String fromItemId;
  @override
  final String toItemId;
  @override
  final int distanceMeters;
  @override
  final int durationMinutes;
  final List<LatLng> _polylinePoints;
  @override
  List<LatLng> get polylinePoints {
    if (_polylinePoints is EqualUnmodifiableListView) return _polylinePoints;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_polylinePoints);
  }

  @override
  String toString() {
    return 'RouteSegment(fromItemId: $fromItemId, toItemId: $toItemId, distanceMeters: $distanceMeters, durationMinutes: $durationMinutes, polylinePoints: $polylinePoints)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RouteSegmentImpl &&
            (identical(other.fromItemId, fromItemId) ||
                other.fromItemId == fromItemId) &&
            (identical(other.toItemId, toItemId) ||
                other.toItemId == toItemId) &&
            (identical(other.distanceMeters, distanceMeters) ||
                other.distanceMeters == distanceMeters) &&
            (identical(other.durationMinutes, durationMinutes) ||
                other.durationMinutes == durationMinutes) &&
            const DeepCollectionEquality()
                .equals(other._polylinePoints, _polylinePoints));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      fromItemId,
      toItemId,
      distanceMeters,
      durationMinutes,
      const DeepCollectionEquality().hash(_polylinePoints));

  /// Create a copy of RouteSegment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RouteSegmentImplCopyWith<_$RouteSegmentImpl> get copyWith =>
      __$$RouteSegmentImplCopyWithImpl<_$RouteSegmentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RouteSegmentImplToJson(
      this,
    );
  }
}

abstract class _RouteSegment implements RouteSegment {
  const factory _RouteSegment(
      {required final String fromItemId,
      required final String toItemId,
      required final int distanceMeters,
      required final int durationMinutes,
      required final List<LatLng> polylinePoints}) = _$RouteSegmentImpl;

  factory _RouteSegment.fromJson(Map<String, dynamic> json) =
      _$RouteSegmentImpl.fromJson;

  @override
  String get fromItemId;
  @override
  String get toItemId;
  @override
  int get distanceMeters;
  @override
  int get durationMinutes;
  @override
  List<LatLng> get polylinePoints;

  /// Create a copy of RouteSegment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RouteSegmentImplCopyWith<_$RouteSegmentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LatLng _$LatLngFromJson(Map<String, dynamic> json) {
  return _LatLng.fromJson(json);
}

/// @nodoc
mixin _$LatLng {
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;

  /// Serializes this LatLng to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LatLng
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LatLngCopyWith<LatLng> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LatLngCopyWith<$Res> {
  factory $LatLngCopyWith(LatLng value, $Res Function(LatLng) then) =
      _$LatLngCopyWithImpl<$Res, LatLng>;
  @useResult
  $Res call({double latitude, double longitude});
}

/// @nodoc
class _$LatLngCopyWithImpl<$Res, $Val extends LatLng>
    implements $LatLngCopyWith<$Res> {
  _$LatLngCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LatLng
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
  }) {
    return _then(_value.copyWith(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LatLngImplCopyWith<$Res> implements $LatLngCopyWith<$Res> {
  factory _$$LatLngImplCopyWith(
          _$LatLngImpl value, $Res Function(_$LatLngImpl) then) =
      __$$LatLngImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double latitude, double longitude});
}

/// @nodoc
class __$$LatLngImplCopyWithImpl<$Res>
    extends _$LatLngCopyWithImpl<$Res, _$LatLngImpl>
    implements _$$LatLngImplCopyWith<$Res> {
  __$$LatLngImplCopyWithImpl(
      _$LatLngImpl _value, $Res Function(_$LatLngImpl) _then)
      : super(_value, _then);

  /// Create a copy of LatLng
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
  }) {
    return _then(_$LatLngImpl(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LatLngImpl implements _LatLng {
  const _$LatLngImpl({required this.latitude, required this.longitude});

  factory _$LatLngImpl.fromJson(Map<String, dynamic> json) =>
      _$$LatLngImplFromJson(json);

  @override
  final double latitude;
  @override
  final double longitude;

  @override
  String toString() {
    return 'LatLng(latitude: $latitude, longitude: $longitude)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LatLngImpl &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, latitude, longitude);

  /// Create a copy of LatLng
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LatLngImplCopyWith<_$LatLngImpl> get copyWith =>
      __$$LatLngImplCopyWithImpl<_$LatLngImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LatLngImplToJson(
      this,
    );
  }
}

abstract class _LatLng implements LatLng {
  const factory _LatLng(
      {required final double latitude,
      required final double longitude}) = _$LatLngImpl;

  factory _LatLng.fromJson(Map<String, dynamic> json) = _$LatLngImpl.fromJson;

  @override
  double get latitude;
  @override
  double get longitude;

  /// Create a copy of LatLng
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LatLngImplCopyWith<_$LatLngImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
