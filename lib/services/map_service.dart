import 'package:flutter_naver_map/flutter_naver_map.dart';
import '../data/models/plan.dart';
import '../data/models/plan_item.dart';
// dart:math 함수들
import 'dart:math';
// Flutter Color 클래스
import 'package:flutter/material.dart' show Color;


/// 네이버 지도 관련 서비스
class MapService {
  /// PlanItem 리스트를 마커로 변환
  List<NMarker> createMarkers(List<PlanItem> items) {
    return items.asMap().entries.map((entry) {
      final index = entry.key;
      final item = entry.value;

      return NMarker(
        id: item.id,
        position: NLatLng(item.lat, item.lng),
        caption: NOverlayCaption(
          text: '${index + 1}. ${item.placeName}',
          textSize: 14,
        ),
        icon: _getMarkerIcon(item.type, item.isSelected),
      );
    }).toList();
  }

  /// RouteSegment 리스트를 Polyline으로 변환
  List<NPolylineOverlay> createPolylines(
    List<RouteSegment> segments,
    List<PlanItem> selectedItems,
  ) {
    final selectedIds = selectedItems.map((e) => e.id).toSet();
    final polylines = <NPolylineOverlay>[];

    for (int i = 0; i < segments.length; i++) {
      final segment = segments[i];

      // 선택된 아이템 간의 경로만 표시
      if (!selectedIds.contains(segment.fromItemId) ||
          !selectedIds.contains(segment.toItemId)) {
        continue;
      }

      final coords = segment.polylinePoints
          .map((point) => NLatLng(point.latitude, point.longitude))
          .toList();

      if (coords.length >= 2) {
        polylines.add(
          NPolylineOverlay(
            id: 'route_$i',
            coords: coords,
            color: const Color(0xFF4A90E2),
            width: 4,
          ),
        );
      }
    }

    return polylines;
  }

  /// 모든 마커가 보이도록 카메라 바운드 계산
  NLatLngBounds calculateBounds(List<PlanItem> items) {
    if (items.isEmpty) {
      // 서울 기본 위치
      return NLatLngBounds(
        southWest: const NLatLng(37.4, 126.8),
        northEast: const NLatLng(37.7, 127.2),
      );
    }

    double minLat = items.first.lat;
    double maxLat = items.first.lat;
    double minLng = items.first.lng;
    double maxLng = items.first.lng;

    for (final item in items) {
      if (item.lat < minLat) minLat = item.lat;
      if (item.lat > maxLat) maxLat = item.lat;
      if (item.lng < minLng) minLng = item.lng;
      if (item.lng > maxLng) maxLng = item.lng;
    }

    // 약간의 패딩 추가
    const padding = 0.01;
    return NLatLngBounds(
      southWest: NLatLng(minLat - padding, minLng - padding),
      northEast: NLatLng(maxLat + padding, maxLng + padding),
    );
  }

  /// 장소 유형에 따른 마커 아이콘
  NOverlayImage _getMarkerIcon(PlaceType type, bool isSelected) {
    // 실제 구현에서는 커스텀 마커 이미지 사용
    // 여기서는 기본 마커 사용
    return const NOverlayImage.fromAssetImage('assets/markers/default.png');
  }

  /// 두 좌표 간의 거리 계산 (Haversine formula, km)
  double calculateDistance(double lat1, double lng1, double lat2, double lng2) {
    const double earthRadius = 6371; // km

    final dLat = _toRadians(lat2 - lat1);
    final dLng = _toRadians(lng2 - lng1);

    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_toRadians(lat1)) *
            cos(_toRadians(lat2)) *
            sin(dLng / 2) *
            sin(dLng / 2);

    final c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return earthRadius * c;
  }

  double _toRadians(double degree) => degree * pi / 180;
}