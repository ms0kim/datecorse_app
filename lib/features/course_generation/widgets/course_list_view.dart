import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/plan_item.dart';
import '../../../providers/course_provider.dart';
import '../../../providers/map_provider.dart';
import '../../../widgets/place_detail_sheet.dart';

/// 코스 리스트 뷰 - 모던 UI
class CourseListView extends ConsumerWidget {
  const CourseListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(courseGenerationProvider);
    final items = state.plan?.items ?? [];

    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.place_outlined,
              size: 48,
              color: AppColors.textTertiary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              '추천된 장소가 없습니다',
              style: AppTypography.bodyMedium,
            ),
          ],
        ),
      );
    }

    return ReorderableListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: items.length,
      onReorder: (oldIndex, newIndex) {
        if (newIndex > oldIndex) newIndex--;
        ref.read(courseGenerationProvider.notifier).reorderItems(oldIndex, newIndex);
      },
      proxyDecorator: (child, index, animation) {
        return AnimatedBuilder(
          animation: animation,
          builder: (context, child) {
            final scale = Tween<double>(begin: 1.0, end: 1.02).animate(animation);
            return Transform.scale(
              scale: scale.value,
              child: child,
            );
          },
          child: child,
        );
      },
      itemBuilder: (context, index) {
        final item = items[index];
        return _CourseListItem(
          key: ValueKey(item.id),
          item: item,
          index: index,
          isFirst: index == 0,
          isLast: index == items.length - 1,
          onTap: () => moveCameraToItem(ref, item.id),
          onDetailTap: () => PlaceDetailSheet.show(context, item),
          onToggle: () {
            ref.read(courseGenerationProvider.notifier).toggleItemSelection(item.id);
          },
        );
      },
    );
  }
}

class _CourseListItem extends StatelessWidget {
  final PlanItem item;
  final int index;
  final bool isFirst;
  final bool isLast;
  final VoidCallback onTap;
  final VoidCallback onDetailTap;
  final VoidCallback onToggle;

  const _CourseListItem({
    super.key,
    required this.item,
    required this.index,
    required this.isFirst,
    required this.isLast,
    required this.onTap,
    required this.onDetailTap,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final color = _getTypeColor(item.type);

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: item.isSelected ? 1.0 : 0.5,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 타임라인
            _Timeline(
              index: index + 1,
              color: color,
              isFirst: isFirst,
              isLast: isLast,
              isSelected: item.isSelected,
            ),
            const SizedBox(width: 12),
            // 카드
            Expanded(
              child: _ItemCard(
                item: item,
                color: color,
                onTap: onTap,
                onDetailTap: onDetailTap,
                onToggle: onToggle,
              ),
            ),
          ],
        ),
      ),
    );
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
}

class _Timeline extends StatelessWidget {
  final int index;
  final Color color;
  final bool isFirst;
  final bool isLast;
  final bool isSelected;

  const _Timeline({
    required this.index,
    required this.color,
    required this.isFirst,
    required this.isLast,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 36,
      child: Column(
        children: [
          // 상단 라인
          Container(
            width: 2,
            height: 12,
            color: isFirst ? Colors.transparent : AppColors.surfaceVariant,
          ),
          // 번호 원
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              gradient: isSelected
                  ? LinearGradient(
                      colors: [color, color.withValues(alpha: 0.8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : null,
              color: isSelected ? null : AppColors.surfaceVariant,
              shape: BoxShape.circle,
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: color.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            child: Center(
              child: Text(
                '$index',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: isSelected ? Colors.white : AppColors.textTertiary,
                ),
              ),
            ),
          ),
          // 하단 라인
          Container(
            width: 2,
            height: isLast ? 0 : 60,
            decoration: BoxDecoration(
              gradient: isLast
                  ? null
                  : LinearGradient(
                      colors: [
                        isSelected ? color.withValues(alpha: 0.5) : AppColors.surfaceVariant,
                        AppColors.surfaceVariant,
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ItemCard extends StatelessWidget {
  final PlanItem item;
  final Color color;
  final VoidCallback onTap;
  final VoidCallback onDetailTap;
  final VoidCallback onToggle;

  const _ItemCard({
    required this.item,
    required this.color,
    required this.onTap,
    required this.onDetailTap,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: item.isSelected ? color.withValues(alpha: 0.3) : AppColors.surfaceVariant,
            width: item.isSelected ? 1.5 : 1,
          ),
          boxShadow: item.isSelected ? AppShadows.small : null,
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 헤더
              Row(
                children: [
                  // 타입 배지
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(_getTypeIcon(item.type), size: 14, color: color),
                        const SizedBox(width: 4),
                        Text(
                          _getTypeLabel(item.type),
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: color,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  // 시간
                  Icon(Icons.access_time_rounded, size: 14, color: AppColors.textTertiary),
                  const SizedBox(width: 4),
                  Text(
                    _formatTime(item.arrivalTime),
                    style: AppTypography.bodySmall,
                  ),
                  const Spacer(),
                  // 체크박스
                  GestureDetector(
                    onTap: onToggle,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: item.isSelected ? color : Colors.transparent,
                        borderRadius: BorderRadius.circular(7),
                        border: Border.all(
                          color: item.isSelected ? color : AppColors.textTertiary,
                          width: 2,
                        ),
                      ),
                      child: item.isSelected
                          ? const Icon(Icons.check_rounded, size: 16, color: Colors.white)
                          : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // 장소명
              Text(
                item.placeName,
                style: AppTypography.titleMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (item.description != null) ...[
                const SizedBox(height: 4),
                Text(
                  item.description!,
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
              const SizedBox(height: 12),
              // 정보
              Row(
                children: [
                  _InfoPill(
                    icon: Icons.attach_money_rounded,
                    text: _formatCost(item.estimatedCost),
                  ),
                  const SizedBox(width: 8),
                  _InfoPill(
                    icon: Icons.hourglass_bottom_rounded,
                    text: '${item.durationMinutes}분',
                  ),
                  const Spacer(),
                  // 상세 정보 버튼
                  GestureDetector(
                    onTap: onDetailTap,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            size: 14,
                            color: AppColors.primary,
                          ),
                          SizedBox(width: 4),
                          Text(
                            '상세',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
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
        return '엔터';
    }
  }

  String _formatTime(DateTime time) {
    final hour = time.hour;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = hour < 12 ? '오전' : '오후';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '$period $displayHour:$minute';
  }

  String _formatCost(int cost) {
    if (cost >= 10000) {
      return '${(cost / 10000).toStringAsFixed(cost % 10000 == 0 ? 0 : 1)}만원';
    }
    return '${cost.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},')}원';
  }
}

class _InfoPill extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoPill({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.textTertiary),
          const SizedBox(width: 4),
          Text(
            text,
            style: AppTypography.labelMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
