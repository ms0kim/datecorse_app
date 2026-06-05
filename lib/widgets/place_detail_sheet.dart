import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/theme/app_theme.dart';
import '../data/models/plan_item.dart';

/// 장소 상세 정보 바텀시트 - 예약/검색 연결
class PlaceDetailSheet extends StatelessWidget {
  final PlanItem item;

  const PlaceDetailSheet({super.key, required this.item});

  static void show(BuildContext context, PlanItem item) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => PlaceDetailSheet(item: item),
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = _getTypeColor(item.type);

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              // 핸들
              Padding(
                padding: const EdgeInsets.only(top: 12, bottom: 8),
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.textTertiary.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              // 내용
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 헤더
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // 타입 배지
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: color.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        _getTypeIcon(item.type),
                                        size: 14,
                                        color: color,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        _getTypeLabel(item.type),
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: color,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 12),
                                // 장소명
                                Text(
                                  item.placeName,
                                  style: AppTypography.headlineLarge,
                                ),
                              ],
                            ),
                          ),
                          // 닫기 버튼
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close_rounded),
                            color: AppColors.textTertiary,
                          ),
                        ],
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
                                style: AppTypography.bodyMedium.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 24),
                      // 정보 카드
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceVariant,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: _InfoColumn(
                                icon: Icons.attach_money_rounded,
                                label: '예상 비용',
                                value: '₩${_formatNumber(item.estimatedCost)}',
                              ),
                            ),
                            Container(
                              width: 1,
                              height: 40,
                              color: AppColors.textTertiary.withValues(alpha: 0.2),
                            ),
                            Expanded(
                              child: _InfoColumn(
                                icon: Icons.hourglass_bottom_rounded,
                                label: '체류 시간',
                                value: '${item.durationMinutes}분',
                              ),
                            ),
                            Container(
                              width: 1,
                              height: 40,
                              color: AppColors.textTertiary.withValues(alpha: 0.2),
                            ),
                            Expanded(
                              child: _InfoColumn(
                                icon: Icons.access_time_rounded,
                                label: '도착 예정',
                                value: _formatTime(item.arrivalTime),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (item.description != null) ...[
                        const SizedBox(height: 24),
                        Text('소개', style: AppTypography.titleMedium),
                        const SizedBox(height: 8),
                        Text(
                          item.description!,
                          style: AppTypography.bodyLarge.copyWith(
                            color: AppColors.textSecondary,
                            height: 1.6,
                          ),
                        ),
                      ],
                      const SizedBox(height: 32),
                      // 상세정보 / 예약 버튼들
                      Text('상세 정보 보기', style: AppTypography.titleMedium),
                      const SizedBox(height: 8),
                      Text(
                        '외부 서비스에서 더 자세한 정보를 확인하고 예약하세요',
                        style: AppTypography.bodySmall.copyWith(
                          color: AppColors.textTertiary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      // 네이버 지도
                      _ExternalLinkButton(
                        icon: Icons.map_rounded,
                        iconColor: const Color(0xFF03C75A),
                        title: '네이버 지도',
                        subtitle: '상세정보, 리뷰, 길찾기',
                        onTap: () => _openNaverMap(item),
                      ),
                      const SizedBox(height: 12),
                      // 네이버 검색
                      _ExternalLinkButton(
                        icon: Icons.search_rounded,
                        iconColor: const Color(0xFF03C75A),
                        title: '네이버 검색',
                        subtitle: '블로그 리뷰, 영업정보',
                        onTap: () => _openNaverSearch(item.placeName),
                      ),
                      const SizedBox(height: 12),
                      // 구글 검색
                      _ExternalLinkButton(
                        icon: Icons.g_mobiledata_rounded,
                        iconColor: const Color(0xFF4285F4),
                        title: '구글 검색',
                        subtitle: '사진, 리뷰, 웹사이트',
                        onTap: () => _openGoogleSearch(item.placeName),
                      ),
                      const SizedBox(height: 12),
                      // 카카오맵
                      _ExternalLinkButton(
                        icon: Icons.place_rounded,
                        iconColor: const Color(0xFFFFE812),
                        iconBgColor: const Color(0xFF3C1E1E),
                        title: '카카오맵',
                        subtitle: '길찾기, 로드뷰',
                        onTap: () => _openKakaoMap(item),
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _openNaverMap(PlanItem item) async {
    // 네이버 지도 앱 딥링크
    final appUrl = Uri.parse(
      'nmap://place?lat=${item.lat}&lng=${item.lng}&name=${Uri.encodeComponent(item.placeName)}&appname=com.datecourse.app',
    );
    // 웹 URL (앱이 없을 경우)
    final webUrl = Uri.parse(
      'https://map.naver.com/v5/search/${Uri.encodeComponent(item.placeName)}',
    );

    if (await canLaunchUrl(appUrl)) {
      await launchUrl(appUrl);
    } else {
      await launchUrl(webUrl, mode: LaunchMode.externalApplication);
    }
  }

  void _openNaverSearch(String placeName) async {
    final url = Uri.parse(
      'https://search.naver.com/search.naver?query=${Uri.encodeComponent(placeName)}',
    );
    await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  void _openGoogleSearch(String placeName) async {
    final url = Uri.parse(
      'https://www.google.com/search?q=${Uri.encodeComponent(placeName)}',
    );
    await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  void _openKakaoMap(PlanItem item) async {
    final appUrl = Uri.parse(
      'kakaomap://look?p=${item.lat},${item.lng}',
    );
    final webUrl = Uri.parse(
      'https://map.kakao.com/link/search/${Uri.encodeComponent(item.placeName)}',
    );

    if (await canLaunchUrl(appUrl)) {
      await launchUrl(appUrl);
    } else {
      await launchUrl(webUrl, mode: LaunchMode.externalApplication);
    }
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

  String _formatTime(DateTime time) {
    final hour = time.hour;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = hour < 12 ? '오전' : '오후';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '$period $displayHour:$minute';
  }
}

class _InfoColumn extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoColumn({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 20, color: AppColors.textTertiary),
        const SizedBox(height: 6),
        Text(
          label,
          style: AppTypography.bodySmall.copyWith(
            color: AppColors.textTertiary,
            fontSize: 10,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: AppTypography.labelLarge.copyWith(fontSize: 13),
        ),
      ],
    );
  }
}

class _ExternalLinkButton extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color? iconBgColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ExternalLinkButton({
    required this.icon,
    required this.iconColor,
    this.iconBgColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.surfaceVariant),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: iconBgColor ?? iconColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTypography.titleMedium),
                    Text(
                      subtitle,
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.open_in_new_rounded,
                size: 18,
                color: AppColors.textTertiary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
