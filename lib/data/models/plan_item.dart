import 'package:freezed_annotation/freezed_annotation.dart';

part 'plan_item.freezed.dart';
part 'plan_item.g.dart';

enum PlaceType {
  @JsonValue('food')
  food,
  @JsonValue('cafe')
  cafe,
  @JsonValue('activity')
  activity,
  @JsonValue('shopping')
  shopping,
  @JsonValue('entertainment')
  entertainment,
}

@freezed
class PlanItem with _$PlanItem {
  const PlanItem._();

  const factory PlanItem({
    required String id,
    required String planId,
    required String placeName,
    required double lat,
    required double lng,
    required PlaceType type,
    required int orderIndex,
    required int estimatedCost,
    required DateTime arrivalTime,
    required int durationMinutes,
    String? placeId, // Naver Place ID for deep linking
    String? address,
    String? imageUrl,
    String? description,
    @Default(true) bool isSelected,
  }) = _PlanItem;

  factory PlanItem.fromJson(Map<String, dynamic> json) =>
      _$PlanItemFromJson(json);

  /// 다음 장소까지의 이동 시간 (분) - 외부에서 계산하여 설정
  int get travelTimeToNext => 0; // Will be calculated separately

  /// PlaceType에 따른 아이콘 이름
  String get iconName {
    switch (type) {
      case PlaceType.food:
        return 'restaurant';
      case PlaceType.cafe:
        return 'local_cafe';
      case PlaceType.activity:
        return 'directions_run';
      case PlaceType.shopping:
        return 'shopping_bag';
      case PlaceType.entertainment:
        return 'celebration';
    }
  }
}
