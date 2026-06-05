import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_naver_map/flutter_naver_map.dart';
import '../services/map_service.dart';
import 'course_provider.dart';
// EdgeInsets import
import 'package:flutter/material.dart' show EdgeInsets;


/// Map 서비스 Provider
final mapServiceProvider = Provider<MapService>((ref) {
  return MapService();
});

/// 지도 컨트롤러 Provider
final mapControllerProvider = StateProvider<NaverMapController?>((ref) => null);

/// 마커 리스트 Provider
final markersProvider = Provider<List<NMarker>>((ref) {
  final state = ref.watch(courseGenerationProvider);
  final mapService = ref.watch(mapServiceProvider);

  if (state.plan == null) return [];

  return mapService.createMarkers(state.plan!.items);
});

/// Polyline 리스트 Provider
final polylinesProvider = Provider<List<NPolylineOverlay>>((ref) {
  final state = ref.watch(courseGenerationProvider);
  final mapService = ref.watch(mapServiceProvider);

  if (state.plan == null) return [];

  return mapService.createPolylines(
    state.plan!.routeSegments,
    state.plan!.selectedItems,
  );
});

/// 카메라 바운드 Provider
final cameraBoundsProvider = Provider<NLatLngBounds>((ref) {
  final state = ref.watch(courseGenerationProvider);
  final mapService = ref.watch(mapServiceProvider);

  if (state.plan == null || state.plan!.selectedItems.isEmpty) {
    // 서울 기본 위치
    return NLatLngBounds(
      southWest: const NLatLng(37.4, 126.8),
      northEast: const NLatLng(37.7, 127.2),
    );
  }

  return mapService.calculateBounds(state.plan!.selectedItems);
});

/// 선택된 마커 ID Provider
final selectedMarkerIdProvider = StateProvider<String?>((ref) => null);

/// 지도 카메라 이동 함수
Future<void> moveCameraToItem(WidgetRef ref, String itemId) async {
  final controller = ref.read(mapControllerProvider);
  final state = ref.read(courseGenerationProvider);

  if (controller == null || state.plan == null) return;

  final item = state.plan!.items.firstWhere(
    (item) => item.id == itemId,
    orElse: () => throw Exception('Item not found'),
  );

  await controller.updateCamera(
    NCameraUpdate.withParams(
      target: NLatLng(item.lat, item.lng),
      zoom: 16,
    ),
  );

  ref.read(selectedMarkerIdProvider.notifier).state = itemId;
}

/// 전체 경로가 보이도록 카메라 이동
Future<void> fitCameraToAllItems(WidgetRef ref) async {
  final controller = ref.read(mapControllerProvider);
  final bounds = ref.read(cameraBoundsProvider);

  if (controller == null) return;

  await controller.updateCamera(
    NCameraUpdate.fitBounds(
      bounds,
      padding: const EdgeInsets.all(50),
    ),
  );
}