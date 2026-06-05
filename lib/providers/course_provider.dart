import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../data/models/plan.dart';
import '../data/models/plan_item.dart';
import '../data/models/course_request.dart';
import '../services/ai_course_service.dart';

/// AI 코스 서비스 Provider
final aiCourseServiceProvider = Provider<AICourseService>((ref) {
  return AICourseService();
});

/// 현재 코스 생성 요청 상태
final courseRequestProvider = StateProvider<CourseRequest?>((ref) => null);

/// 코스 생성 상태
enum CourseGenerationStatus { idle, loading, success, error }

/// 코스 생성 상태 클래스
class CourseGenerationState {
  final CourseGenerationStatus status;
  final Plan? plan;
  final String? errorMessage;

  const CourseGenerationState({
    this.status = CourseGenerationStatus.idle,
    this.plan,
    this.errorMessage,
  });

  CourseGenerationState copyWith({
    CourseGenerationStatus? status,
    Plan? plan,
    String? errorMessage,
  }) {
    return CourseGenerationState(
      status: status ?? this.status,
      plan: plan ?? this.plan,
      errorMessage: errorMessage,
    );
  }
}

/// 코스 생성 Notifier
class CourseGenerationNotifier extends StateNotifier<CourseGenerationState> {
  final AICourseService _aiService;
  final Uuid _uuid = const Uuid();

  CourseGenerationNotifier(this._aiService)
      : super(const CourseGenerationState());

  /// AI를 통해 코스 생성
  Future<void> generateCourse(CourseRequest request) async {
    state = state.copyWith(status: CourseGenerationStatus.loading);

    try {
      final response = await _aiService.generateCourse(request);
      final plan = _convertResponseToPlan(response, request);

      state = state.copyWith(
        status: CourseGenerationStatus.success,
        plan: plan,
      );
    } on AICourseException catch (e) {
      state = state.copyWith(
        status: CourseGenerationStatus.error,
        errorMessage: e.message,
      );
    } catch (e) {
      state = state.copyWith(
        status: CourseGenerationStatus.error,
        errorMessage: '코스 생성 중 오류가 발생했습니다: $e',
      );
    }
  }

  /// 특정 아이템의 선택 상태 토글
  void toggleItemSelection(String itemId) {
    if (state.plan == null) return;

    final updatedItems = state.plan!.items.map((item) {
      if (item.id == itemId) {
        return item.copyWith(isSelected: !item.isSelected);
      }
      return item;
    }).toList();

    state = state.copyWith(
      plan: state.plan!.copyWith(items: updatedItems),
    );
  }

  /// 아이템 순서 변경
  void reorderItems(int oldIndex, int newIndex) {
    if (state.plan == null) return;

    final items = List<PlanItem>.from(state.plan!.items);
    final item = items.removeAt(oldIndex);
    items.insert(newIndex, item);

    // orderIndex 재정렬
    final reorderedItems = items.asMap().entries.map((entry) {
      return entry.value.copyWith(orderIndex: entry.key);
    }).toList();

    // 경로 세그먼트 재계산 필요 (실제로는 API 호출)
    state = state.copyWith(
      plan: state.plan!.copyWith(items: reorderedItems),
    );
  }

  /// 코스 확정
  void confirmCourse() {
    if (state.plan == null) return;

    state = state.copyWith(
      plan: state.plan!.copyWith(status: PlanStatus.confirmed),
    );

    // TODO: 서버에 확정 상태 저장
    // TODO: 알림 스케줄 등록
  }

  /// 초기화
  void reset() {
    state = const CourseGenerationState();
  }

  /// CourseResponse를 Plan으로 변환
  Plan _convertResponseToPlan(CourseResponse response, CourseRequest request) {
    final planId = _uuid.v4();
    final now = DateTime.now();

    // 장소 변환
    final items = response.places.asMap().entries.map((entry) {
      final index = entry.key;
      final place = entry.value;

      return PlanItem(
        id: _uuid.v4(),
        planId: planId,
        placeName: place.name,
        lat: place.lat,
        lng: place.lng,
        type: _parseType(place.type),
        orderIndex: index,
        estimatedCost: place.estimatedCost,
        arrivalTime: _calculateArrivalTime(request.startTime, response, index),
        durationMinutes: place.durationMinutes,
        placeId: place.placeId,
        address: place.address,
        imageUrl: place.imageUrl,
        description: place.description,
        isSelected: true,
      );
    }).toList();

    // 경로 세그먼트 변환
    final routeSegments = response.routes.map((route) {
      return RouteSegment(
        fromItemId: items[route.fromIndex].id,
        toItemId: items[route.toIndex].id,
        distanceMeters: route.distanceMeters,
        durationMinutes: route.durationMinutes,
        polylinePoints: route.polyline
            .map((coords) => LatLng(latitude: coords[0], longitude: coords[1]))
            .toList(),
      );
    }).toList();

    return Plan(
      id: planId,
      title: response.title,
      region: request.region,
      date: request.startTime,
      status: PlanStatus.planning,
      createdBy: '', // 현재 사용자 ID로 설정
      items: items,
      routeSegments: routeSegments,
      createdAt: now,
      updatedAt: now,
    );
  }

  PlaceType _parseType(String type) {
    switch (type.toLowerCase()) {
      case 'food':
        return PlaceType.food;
      case 'cafe':
        return PlaceType.cafe;
      case 'activity':
        return PlaceType.activity;
      case 'shopping':
        return PlaceType.shopping;
      case 'entertainment':
        return PlaceType.entertainment;
      default:
        return PlaceType.activity;
    }
  }

  DateTime _calculateArrivalTime(
    DateTime startTime,
    CourseResponse response,
    int placeIndex,
  ) {
    var arrival = startTime;

    for (int i = 0; i < placeIndex; i++) {
      // 이전 장소 체류 시간
      arrival = arrival.add(
        Duration(minutes: response.places[i].durationMinutes),
      );

      // 이동 시간
      final route = response.routes.firstWhere(
        (r) => r.fromIndex == i && r.toIndex == i + 1,
        orElse: () => const RouteInfo(
          fromIndex: 0,
          toIndex: 0,
          distanceMeters: 0,
          durationMinutes: 0,
          polyline: [],
        ),
      );
      arrival = arrival.add(Duration(minutes: route.durationMinutes));
    }

    return arrival;
  }
}

/// 코스 생성 Provider
final courseGenerationProvider =
    StateNotifierProvider<CourseGenerationNotifier, CourseGenerationState>(
  (ref) {
    final aiService = ref.watch(aiCourseServiceProvider);
    return CourseGenerationNotifier(aiService);
  },
);

/// 선택된 아이템만 필터링하는 Provider
final selectedItemsProvider = Provider<List<PlanItem>>((ref) {
  final state = ref.watch(courseGenerationProvider);
  return state.plan?.selectedItems ?? [];
});

/// 코스 요약 정보 Provider
final courseSummaryProvider = Provider<CourseSummary>((ref) {
  final state = ref.watch(courseGenerationProvider);
  final plan = state.plan;

  if (plan == null) {
    return const CourseSummary(
      totalCost: 0,
      totalDurationMinutes: 0,
      totalDistanceKm: 0,
      selectedPlaceCount: 0,
    );
  }

  return CourseSummary(
    totalCost: plan.totalCost,
    totalDurationMinutes: plan.totalDurationMinutes,
    totalDistanceKm: plan.totalDistanceKm,
    selectedPlaceCount: plan.selectedItems.length,
  );
});

/// 코스 요약 데이터 클래스
class CourseSummary {
  final int totalCost;
  final int totalDurationMinutes;
  final double totalDistanceKm;
  final int selectedPlaceCount;

  const CourseSummary({
    required this.totalCost,
    required this.totalDurationMinutes,
    required this.totalDistanceKm,
    required this.selectedPlaceCount,
  });

  String get formattedDuration {
    final hours = totalDurationMinutes ~/ 60;
    final minutes = totalDurationMinutes % 60;
    if (hours > 0) {
      return '$hours시간 ${minutes > 0 ? '$minutes분' : ''}';
    }
    return '$minutes분';
  }

  String get formattedCost {
    return '₩${_formatNumber(totalCost)}';
  }

  String get formattedDistance {
    return '${totalDistanceKm.toStringAsFixed(1)}km';
  }

  String _formatNumber(int number) {
    return number.toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );
  }
}
