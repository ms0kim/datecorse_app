import 'package:freezed_annotation/freezed_annotation.dart';
import 'plan_item.dart';

part 'plan.freezed.dart';
part 'plan.g.dart';

enum PlanStatus {
  @JsonValue('planning')
  planning,
  @JsonValue('confirmed')
  confirmed,
  @JsonValue('completed')
  completed,
}

@freezed
class Plan with _$Plan {
  const Plan._();

  const factory Plan({
    required String id,
    required String title,
    required String region,
    required DateTime date,
    required PlanStatus status,
    required String createdBy,
    @Default([]) List<PlanItem> items,
    @Default([]) List<RouteSegment> routeSegments,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _Plan;

  factory Plan.fromJson(Map<String, dynamic> json) => _$PlanFromJson(json);

  /// 시작 시간 (date와 동일, 가독성을 위한 alias)
  DateTime get startTime => date;

  /// 선택된 아이템만 반환
  List<PlanItem> get selectedItems =>
      items.where((item) => item.isSelected).toList()
        ..sort((a, b) => a.orderIndex.compareTo(b.orderIndex));

  /// 총 예상 비용 (선택된 항목만)
  int get totalCost =>
      selectedItems.fold(0, (sum, item) => sum + item.estimatedCost);

  /// 총 소요 시간 (선택된 항목의 체류 시간 + 이동 시간)
  int get totalDurationMinutes {
    if (selectedItems.isEmpty) return 0;

    int duration = selectedItems.fold(
      0,
      (sum, item) => sum + item.durationMinutes,
    );

    // 이동 시간 추가
    for (final segment in routeSegments) {
      if (_isSegmentBetweenSelectedItems(segment)) {
        duration += segment.durationMinutes;
      }
    }

    return duration;
  }

  /// 총 이동 거리 (km)
  double get totalDistanceKm {
    double distance = 0;
    for (final segment in routeSegments) {
      if (_isSegmentBetweenSelectedItems(segment)) {
        distance += segment.distanceMeters / 1000;
      }
    }
    return distance;
  }

  bool _isSegmentBetweenSelectedItems(RouteSegment segment) {
    final selectedIds = selectedItems.map((e) => e.id).toSet();
    return selectedIds.contains(segment.fromItemId) &&
        selectedIds.contains(segment.toItemId);
  }

  /// 예상 종료 시간
  DateTime get estimatedEndTime =>
      date.add(Duration(minutes: totalDurationMinutes));
}

/// 경로 세그먼트 (두 장소 간의 이동 정보)
@freezed
class RouteSegment with _$RouteSegment {
  const factory RouteSegment({
    required String fromItemId,
    required String toItemId,
    required int distanceMeters,
    required int durationMinutes,
    required List<LatLng> polylinePoints,
  }) = _RouteSegment;

  factory RouteSegment.fromJson(Map<String, dynamic> json) =>
      _$RouteSegmentFromJson(json);
}

/// 위경도 좌표
@freezed
class LatLng with _$LatLng {
  const factory LatLng({
    required double latitude,
    required double longitude,
  }) = _LatLng;

  factory LatLng.fromJson(Map<String, dynamic> json) => _$LatLngFromJson(json);
}
