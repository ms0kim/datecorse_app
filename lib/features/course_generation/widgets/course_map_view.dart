import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_naver_map/flutter_naver_map.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/plan_item.dart';
import '../../../providers/course_provider.dart';
import '../../../providers/map_provider.dart';

/// 코스 지도 뷰 위젯 - 모던 UI
class CourseMapView extends ConsumerStatefulWidget {
  const CourseMapView({super.key});

  @override
  ConsumerState<CourseMapView> createState() => _CourseMapViewState();
}

class _CourseMapViewState extends ConsumerState<CourseMapView> {
  @override
  Widget build(BuildContext context) {
    final markers = ref.watch(markersProvider);
    final polylines = ref.watch(polylinesProvider);

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
      child: NaverMap(
        options: const NaverMapViewOptions(
          initialCameraPosition: NCameraPosition(
            target: NLatLng(37.5666, 126.9784),
            zoom: 12,
          ),
          mapType: NMapType.basic,
          activeLayerGroups: [NLayerGroup.building, NLayerGroup.transit],
          rotationGesturesEnable: true,
          scrollGesturesEnable: true,
          tiltGesturesEnable: false,
          zoomGesturesEnable: true,
          logoClickEnable: false,
        ),
        onMapReady: (controller) {
          ref.read(mapControllerProvider.notifier).state = controller;
          _addOverlays(controller, markers, polylines);
          _fitBounds(controller);
        },
        onMapTapped: (point, latLng) {
          ref.read(selectedMarkerIdProvider.notifier).state = null;
        },
      ),
    );
  }

  void _addOverlays(
    NaverMapController controller,
    List<NMarker> markers,
    List<NPolylineOverlay> polylines,
  ) {
    controller.clearOverlays();

    for (final polyline in polylines) {
      controller.addOverlay(polyline);
    }

    for (final marker in markers) {
      marker.setOnTapListener((overlay) {
        _onMarkerTapped(marker.info.id);
      });
      controller.addOverlay(marker);
    }
  }

  Future<void> _fitBounds(NaverMapController controller) async {
    final bounds = ref.read(cameraBoundsProvider);

    await Future.delayed(const Duration(milliseconds: 500));
    await controller.updateCamera(
      NCameraUpdate.fitBounds(
        bounds,
        padding: const EdgeInsets.all(60),
      ),
    );
  }

  void _onMarkerTapped(String markerId) {
    ref.read(selectedMarkerIdProvider.notifier).state = markerId;

    final state = ref.read(courseGenerationProvider);
    final item = state.plan?.items.firstWhere(
      (item) => item.id == markerId,
      orElse: () => throw Exception('Item not found'),
    );

    if (item != null) {
      _showItemDetailBottomSheet(context, item);
    }
  }

  void _showItemDetailBottomSheet(BuildContext context, PlanItem item) {
    final color = _getTypeColor(item.type);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: EdgeInsets.only(
          left: 24,
          right: 24,
          top: 16,
          bottom: MediaQuery.of(context).padding.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 핸들
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.textTertiary.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            // 타입 배지
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(_getTypeIcon(item.type), size: 16, color: color),
                      const SizedBox(width: 6),
                      Text(
                        _getTypeLabel(item.type),
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () => Navigator.pop(context),
                  color: AppColors.textTertiary,
                ),
              ],
            ),
            const SizedBox(height: 16),
            // 장소명
            Text(
              item.placeName,
              style: AppTypography.headlineMedium,
            ),
            if (item.address != null) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 16,
                    color: AppColors.textTertiary,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      item.address!,
                      style: AppTypography.bodyMedium,
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 20),
            // 정보 카드
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  _DetailInfo(
                    icon: Icons.attach_money_rounded,
                    label: '예상 비용',
                    value: '₩${_formatNumber(item.estimatedCost)}',
                  ),
                  const SizedBox(width: 24),
                  _DetailInfo(
                    icon: Icons.hourglass_bottom_rounded,
                    label: '체류 시간',
                    value: '${item.durationMinutes}분',
                  ),
                ],
              ),
            ),
            if (item.description != null) ...[
              const SizedBox(height: 20),
              Text(
                item.description!,
                style: AppTypography.bodyMedium,
              ),
            ],
            const SizedBox(height: 24),
            // 네이버 지도 버튼
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _openNaverMap(item),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF03C75A),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.map_rounded, color: Colors.white),
                    SizedBox(width: 8),
                    Text(
                      '네이버 지도에서 보기',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openNaverMap(PlanItem item) {
    // Deep link to Naver Map
    // final url = 'nmap://place?lat=${item.lat}&lng=${item.lng}&name=${Uri.encodeComponent(item.placeName)}&appname=com.example.datecourse';
    // launchUrl(Uri.parse(url));
  }

  Color _getTypeColor(PlaceType type) {
    switch (type) {
      case PlaceType.food:
        return AppColors.food;
      case PlaceType.cafe:
        return AppColors.cafe;
      case PlaceType.activity:
        return AppColors.activity;
      case PlaceType.shopping:
        return AppColors.shopping;
      case PlaceType.entertainment:
        return AppColors.entertainment;
    }
  }

  IconData _getTypeIcon(PlaceType type) {
    switch (type) {
      case PlaceType.food:
        return Icons.restaurant_rounded;
      case PlaceType.cafe:
        return Icons.local_cafe_rounded;
      case PlaceType.activity:
        return Icons.directions_run_rounded;
      case PlaceType.shopping:
        return Icons.shopping_bag_rounded;
      case PlaceType.entertainment:
        return Icons.celebration_rounded;
    }
  }

  String _getTypeLabel(PlaceType type) {
    switch (type) {
      case PlaceType.food:
        return '맛집';
      case PlaceType.cafe:
        return '카페';
      case PlaceType.activity:
        return '액티비티';
      case PlaceType.shopping:
        return '쇼핑';
      case PlaceType.entertainment:
        return '엔터테인먼트';
    }
  }

  String _formatNumber(int number) {
    return number.toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );
  }
}

class _DetailInfo extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailInfo({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.textTertiary),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTypography.bodySmall.copyWith(
                color: AppColors.textTertiary,
                fontSize: 11,
              ),
            ),
            Text(
              value,
              style: AppTypography.labelLarge,
            ),
          ],
        ),
      ],
    );
  }
}
