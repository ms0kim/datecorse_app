import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';

/// 히스토리 화면 - 저장된 코스 목록
class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text('히스토리'),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textTertiary,
          indicatorColor: AppColors.primary,
          indicatorSize: TabBarIndicatorSize.label,
          tabs: const [
            Tab(text: '내 코스'),
            Tab(text: '함께한 코스'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _MyCourseList(),
          _SharedCourseList(),
        ],
      ),
    );
  }
}

class _MyCourseList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // 샘플 데이터
    final courses = [
      _CourseData(
        title: '홍대 감성 데이트',
        date: '2024년 2월 15일',
        region: '홍대/연남',
        places: 4,
        totalCost: 85000,
        companions: ['김민수'],
        imageUrl: null,
      ),
      _CourseData(
        title: '성수동 카페 투어',
        date: '2024년 2월 10일',
        region: '성수동',
        places: 3,
        totalCost: 45000,
        companions: [],
        imageUrl: null,
      ),
      _CourseData(
        title: '강남 맛집 탐방',
        date: '2024년 2월 5일',
        region: '강남',
        places: 4,
        totalCost: 120000,
        companions: ['이영희', '박철수'],
        imageUrl: null,
      ),
    ];

    if (courses.isEmpty) {
      return _EmptyState(
        icon: Icons.history_rounded,
        title: '저장된 코스가 없어요',
        subtitle: '새로운 코스를 만들고 저장해보세요!',
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
      itemCount: courses.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        return _CourseCard(course: courses[index]);
      },
    );
  }
}

class _SharedCourseList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // 샘플 데이터
    final courses = [
      _CourseData(
        title: '이태원 세계음식 투어',
        date: '2024년 2월 12일',
        region: '이태원',
        places: 5,
        totalCost: 150000,
        companions: ['김민수', '이영희'],
        imageUrl: null,
        sharedBy: '김민수',
      ),
    ];

    if (courses.isEmpty) {
      return _EmptyState(
        icon: Icons.people_outline_rounded,
        title: '함께한 코스가 없어요',
        subtitle: '친구의 초대를 수락하면 여기에 표시돼요',
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
      itemCount: courses.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        return _CourseCard(course: courses[index]);
      },
    );
  }
}

class _CourseData {
  final String title;
  final String date;
  final String region;
  final int places;
  final int totalCost;
  final List<String> companions;
  final String? imageUrl;
  final String? sharedBy;

  _CourseData({
    required this.title,
    required this.date,
    required this.region,
    required this.places,
    required this.totalCost,
    required this.companions,
    this.imageUrl,
    this.sharedBy,
  });
}

class _CourseCard extends StatelessWidget {
  final _CourseData course;

  const _CourseCard({required this.course});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppShadows.small,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 이미지 영역 (없으면 기본 그라데이션)
          Container(
            height: 120,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primary.withValues(alpha: 0.8),
                  AppColors.secondary.withValues(alpha: 0.6),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Stack(
              children: [
                // 지역 배지
                Positioned(
                  top: 12,
                  left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.location_on_rounded, size: 14, color: AppColors.primary),
                        const SizedBox(width: 4),
                        Text(
                          course.region,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // 공유자 표시
                if (course.sharedBy != null)
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.9),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.person_rounded, size: 14, color: AppColors.secondary),
                          const SizedBox(width: 4),
                          Text(
                            '${course.sharedBy}님과',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: AppColors.secondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                // 아이콘
                Center(
                  child: Icon(
                    Icons.map_rounded,
                    size: 48,
                    color: Colors.white.withValues(alpha: 0.3),
                  ),
                ),
              ],
            ),
          ),
          // 내용
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(course.title, style: AppTypography.titleLarge),
                const SizedBox(height: 4),
                Text(
                  course.date,
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _InfoChip(
                      icon: Icons.place_rounded,
                      text: '${course.places}곳',
                    ),
                    const SizedBox(width: 8),
                    _InfoChip(
                      icon: Icons.attach_money_rounded,
                      text: _formatCost(course.totalCost),
                    ),
                    if (course.companions.isNotEmpty) ...[
                      const SizedBox(width: 8),
                      _InfoChip(
                        icon: Icons.people_rounded,
                        text: '${course.companions.length}명',
                      ),
                    ],
                    const Spacer(),
                    // 액션 버튼들
                    IconButton(
                      icon: const Icon(Icons.share_rounded),
                      onPressed: () {},
                      iconSize: 20,
                      color: AppColors.textTertiary,
                      constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                    ),
                    IconButton(
                      icon: const Icon(Icons.more_vert_rounded),
                      onPressed: () {},
                      iconSize: 20,
                      color: AppColors.textTertiary,
                      constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatCost(int cost) {
    if (cost >= 10000) {
      return '${(cost / 10000).toStringAsFixed(cost % 10000 == 0 ? 0 : 1)}만원';
    }
    return '${cost}원';
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoChip({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(6),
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

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _EmptyState({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 40, color: AppColors.textTertiary),
            ),
            const SizedBox(height: 24),
            Text(title, style: AppTypography.titleMedium),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.textTertiary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
