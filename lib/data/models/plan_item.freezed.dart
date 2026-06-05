// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plan_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PlanItem _$PlanItemFromJson(Map<String, dynamic> json) {
  return _PlanItem.fromJson(json);
}

/// @nodoc
mixin _$PlanItem {
  String get id => throw _privateConstructorUsedError;
  String get planId => throw _privateConstructorUsedError;
  String get placeName => throw _privateConstructorUsedError;
  double get lat => throw _privateConstructorUsedError;
  double get lng => throw _privateConstructorUsedError;
  PlaceType get type => throw _privateConstructorUsedError;
  int get orderIndex => throw _privateConstructorUsedError;
  int get estimatedCost => throw _privateConstructorUsedError;
  DateTime get arrivalTime => throw _privateConstructorUsedError;
  int get durationMinutes => throw _privateConstructorUsedError;
  String? get placeId =>
      throw _privateConstructorUsedError; // Naver Place ID for deep linking
  String? get address => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  bool get isSelected => throw _privateConstructorUsedError;

  /// Serializes this PlanItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PlanItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PlanItemCopyWith<PlanItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PlanItemCopyWith<$Res> {
  factory $PlanItemCopyWith(PlanItem value, $Res Function(PlanItem) then) =
      _$PlanItemCopyWithImpl<$Res, PlanItem>;
  @useResult
  $Res call(
      {String id,
      String planId,
      String placeName,
      double lat,
      double lng,
      PlaceType type,
      int orderIndex,
      int estimatedCost,
      DateTime arrivalTime,
      int durationMinutes,
      String? placeId,
      String? address,
      String? imageUrl,
      String? description,
      bool isSelected});
}

/// @nodoc
class _$PlanItemCopyWithImpl<$Res, $Val extends PlanItem>
    implements $PlanItemCopyWith<$Res> {
  _$PlanItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PlanItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? planId = null,
    Object? placeName = null,
    Object? lat = null,
    Object? lng = null,
    Object? type = null,
    Object? orderIndex = null,
    Object? estimatedCost = null,
    Object? arrivalTime = null,
    Object? durationMinutes = null,
    Object? placeId = freezed,
    Object? address = freezed,
    Object? imageUrl = freezed,
    Object? description = freezed,
    Object? isSelected = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      planId: null == planId
          ? _value.planId
          : planId // ignore: cast_nullable_to_non_nullable
              as String,
      placeName: null == placeName
          ? _value.placeName
          : placeName // ignore: cast_nullable_to_non_nullable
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
              as PlaceType,
      orderIndex: null == orderIndex
          ? _value.orderIndex
          : orderIndex // ignore: cast_nullable_to_non_nullable
              as int,
      estimatedCost: null == estimatedCost
          ? _value.estimatedCost
          : estimatedCost // ignore: cast_nullable_to_non_nullable
              as int,
      arrivalTime: null == arrivalTime
          ? _value.arrivalTime
          : arrivalTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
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
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      isSelected: null == isSelected
          ? _value.isSelected
          : isSelected // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PlanItemImplCopyWith<$Res>
    implements $PlanItemCopyWith<$Res> {
  factory _$$PlanItemImplCopyWith(
          _$PlanItemImpl value, $Res Function(_$PlanItemImpl) then) =
      __$$PlanItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String planId,
      String placeName,
      double lat,
      double lng,
      PlaceType type,
      int orderIndex,
      int estimatedCost,
      DateTime arrivalTime,
      int durationMinutes,
      String? placeId,
      String? address,
      String? imageUrl,
      String? description,
      bool isSelected});
}

/// @nodoc
class __$$PlanItemImplCopyWithImpl<$Res>
    extends _$PlanItemCopyWithImpl<$Res, _$PlanItemImpl>
    implements _$$PlanItemImplCopyWith<$Res> {
  __$$PlanItemImplCopyWithImpl(
      _$PlanItemImpl _value, $Res Function(_$PlanItemImpl) _then)
      : super(_value, _then);

  /// Create a copy of PlanItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? planId = null,
    Object? placeName = null,
    Object? lat = null,
    Object? lng = null,
    Object? type = null,
    Object? orderIndex = null,
    Object? estimatedCost = null,
    Object? arrivalTime = null,
    Object? durationMinutes = null,
    Object? placeId = freezed,
    Object? address = freezed,
    Object? imageUrl = freezed,
    Object? description = freezed,
    Object? isSelected = null,
  }) {
    return _then(_$PlanItemImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      planId: null == planId
          ? _value.planId
          : planId // ignore: cast_nullable_to_non_nullable
              as String,
      placeName: null == placeName
          ? _value.placeName
          : placeName // ignore: cast_nullable_to_non_nullable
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
              as PlaceType,
      orderIndex: null == orderIndex
          ? _value.orderIndex
          : orderIndex // ignore: cast_nullable_to_non_nullable
              as int,
      estimatedCost: null == estimatedCost
          ? _value.estimatedCost
          : estimatedCost // ignore: cast_nullable_to_non_nullable
              as int,
      arrivalTime: null == arrivalTime
          ? _value.arrivalTime
          : arrivalTime // ignore: cast_nullable_to_non_nullable
              as DateTime,
      durationMinutes: null == durationMinutes
          ? _value.durationMinutes
          : durationMinutes // ignore: cast_nullable_to_non_nullable
              as int,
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
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      isSelected: null == isSelected
          ? _value.isSelected
          : isSelected // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PlanItemImpl extends _PlanItem {
  const _$PlanItemImpl(
      {required this.id,
      required this.planId,
      required this.placeName,
      required this.lat,
      required this.lng,
      required this.type,
      required this.orderIndex,
      required this.estimatedCost,
      required this.arrivalTime,
      required this.durationMinutes,
      this.placeId,
      this.address,
      this.imageUrl,
      this.description,
      this.isSelected = true})
      : super._();

  factory _$PlanItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$PlanItemImplFromJson(json);

  @override
  final String id;
  @override
  final String planId;
  @override
  final String placeName;
  @override
  final double lat;
  @override
  final double lng;
  @override
  final PlaceType type;
  @override
  final int orderIndex;
  @override
  final int estimatedCost;
  @override
  final DateTime arrivalTime;
  @override
  final int durationMinutes;
  @override
  final String? placeId;
// Naver Place ID for deep linking
  @override
  final String? address;
  @override
  final String? imageUrl;
  @override
  final String? description;
  @override
  @JsonKey()
  final bool isSelected;

  @override
  String toString() {
    return 'PlanItem(id: $id, planId: $planId, placeName: $placeName, lat: $lat, lng: $lng, type: $type, orderIndex: $orderIndex, estimatedCost: $estimatedCost, arrivalTime: $arrivalTime, durationMinutes: $durationMinutes, placeId: $placeId, address: $address, imageUrl: $imageUrl, description: $description, isSelected: $isSelected)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PlanItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.planId, planId) || other.planId == planId) &&
            (identical(other.placeName, placeName) ||
                other.placeName == placeName) &&
            (identical(other.lat, lat) || other.lat == lat) &&
            (identical(other.lng, lng) || other.lng == lng) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.orderIndex, orderIndex) ||
                other.orderIndex == orderIndex) &&
            (identical(other.estimatedCost, estimatedCost) ||
                other.estimatedCost == estimatedCost) &&
            (identical(other.arrivalTime, arrivalTime) ||
                other.arrivalTime == arrivalTime) &&
            (identical(other.durationMinutes, durationMinutes) ||
                other.durationMinutes == durationMinutes) &&
            (identical(other.placeId, placeId) || other.placeId == placeId) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.isSelected, isSelected) ||
                other.isSelected == isSelected));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      planId,
      placeName,
      lat,
      lng,
      type,
      orderIndex,
      estimatedCost,
      arrivalTime,
      durationMinutes,
      placeId,
      address,
      imageUrl,
      description,
      isSelected);

  /// Create a copy of PlanItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PlanItemImplCopyWith<_$PlanItemImpl> get copyWith =>
      __$$PlanItemImplCopyWithImpl<_$PlanItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PlanItemImplToJson(
      this,
    );
  }
}

abstract class _PlanItem extends PlanItem {
  const factory _PlanItem(
      {required final String id,
      required final String planId,
      required final String placeName,
      required final double lat,
      required final double lng,
      required final PlaceType type,
      required final int orderIndex,
      required final int estimatedCost,
      required final DateTime arrivalTime,
      required final int durationMinutes,
      final String? placeId,
      final String? address,
      final String? imageUrl,
      final String? description,
      final bool isSelected}) = _$PlanItemImpl;
  const _PlanItem._() : super._();

  factory _PlanItem.fromJson(Map<String, dynamic> json) =
      _$PlanItemImpl.fromJson;

  @override
  String get id;
  @override
  String get planId;
  @override
  String get placeName;
  @override
  double get lat;
  @override
  double get lng;
  @override
  PlaceType get type;
  @override
  int get orderIndex;
  @override
  int get estimatedCost;
  @override
  DateTime get arrivalTime;
  @override
  int get durationMinutes;
  @override
  String? get placeId; // Naver Place ID for deep linking
  @override
  String? get address;
  @override
  String? get imageUrl;
  @override
  String? get description;
  @override
  bool get isSelected;

  /// Create a copy of PlanItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PlanItemImplCopyWith<_$PlanItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
