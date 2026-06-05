import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';

/// 커뮤니티 화면 - 코스 공유
class CommunityScreen extends ConsumerStatefulWidget {
  const CommunityScreen({super.key});

  @override
  ConsumerState<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends ConsumerState<CommunityScreen> {
  String _selectedCategory = '전체';
  final _categories = ['전체', '데이트', '친구', '가족', '혼자'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // 앱바
          SliverAppBar(
            backgroundColor: AppColors.background,
            floating: true,
            title: const Text('커뮤니티'),
            actions: [
              IconButton(
                icon: const Icon(Icons.search_rounded),
                onPressed: () {},
              ),
            ],
          ),
          // 카테고리 필터
          SliverToBoxAdapter(
            child: SizedBox(
              height: 48,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  final isSelected = category == _selectedCategory;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedCategory = category),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary : AppColors.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected ? AppColors.primary : AppColors.surfaceVariant,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        category,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                          color: isSelected ? Colors.white : AppColors.textSecondary,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          // 포스트 리스트
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: _CommunityPostCard(
                      post: _samplePosts[index % _samplePosts.length],
                    ),
                  );
                },
                childCount: 10,
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 90),
        child: FloatingActionButton.extended(
          onPressed: () {
            _showShareBottomSheet(context);
          },
          backgroundColor: AppColors.primary,
          icon: const Icon(Icons.add_rounded, color: Colors.white),
          label: const Text(
            '코스 공유',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }

  void _showShareBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.textTertiary.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Text('공유할 코스 선택', style: AppTypography.titleLarge),
            const SizedBox(height: 8),
            Text(
              '히스토리에서 공유할 코스를 선택하세요',
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: 3,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  return _SelectableCourseCard(
                    title: ['홍대 감성 데이트', '성수동 카페 투어', '강남 맛집 탐방'][index],
                    date: ['2월 15일', '2월 10일', '2월 5일'][index],
                    places: [4, 3, 4][index],
                    onTap: () {
                      Navigator.pop(context);
                      _showWritePostDialog(context);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showWritePostDialog(BuildContext context) {
    // TODO: 포스트 작성 화면
  }

  static final _samplePosts = [
    _PostData(
      userName: '데이트마스터',
      userAvatar: null,
      courseTitle: '홍대 감성 데이트 코스',
      region: '홍대/연남',
      places: 4,
      totalCost: 85000,
      content: '연인과 홍대에서 즐거운 하루를 보냈어요! 특히 연남동 브런치 카페가 분위기 최고였습니다 ☕️',
      likes: 128,
      comments: 23,
      createdAt: '2시간 전',
      tags: ['데이트', '홍대', '카페'],
    ),
    _PostData(
      userName: '서울탐험가',
      userAvatar: null,
      courseTitle: '성수 힙플 투어',
      region: '성수동',
      places: 5,
      totalCost: 65000,
      content: '성수동 핫플만 모았습니다! 사진 찍기 좋은 곳들이에요 📸',
      likes: 89,
      comments: 15,
      createdAt: '5시간 전',
      tags: ['성수', '핫플', '카페'],
    ),
    _PostData(
      userName: '맛집헌터',
      userAvatar: null,
      courseTitle: '강남 맛집 탐방',
      region: '강남',
      places: 4,
      totalCost: 120000,
      content: '강남에서 가성비 좋은 맛집만 골랐어요. 점심 코스로 추천!',
      likes: 256,
      comments: 42,
      createdAt: '1일 전',
      tags: ['맛집', '강남', '점심'],
    ),
  ];
}

class _PostData {
  final String userName;
  final String? userAvatar;
  final String courseTitle;
  final String region;
  final int places;
  final int totalCost;
  final String content;
  final int likes;
  final int comments;
  final String createdAt;
  final List<String> tags;

  _PostData({
    required this.userName,
    this.userAvatar,
    required this.courseTitle,
    required this.region,
    required this.places,
    required this.totalCost,
    required this.content,
    required this.likes,
    required this.comments,
    required this.createdAt,
    required this.tags,
  });
}

class _CommunityPostCard extends StatelessWidget {
  final _PostData post;

  const _CommunityPostCard({required this.post});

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
          // 헤더
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                  child: Text(
                    post.userName[0],
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(post.userName, style: AppTypography.labelLarge),
                      Text(
                        post.createdAt,
                        style: AppTypography.bodySmall.copyWith(
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.more_horiz_rounded),
                  onPressed: () {},
                  color: AppColors.textTertiary,
                ),
              ],
            ),
          ),
          // 코스 카드
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primary.withValues(alpha: 0.1),
                  AppColors.secondary.withValues(alpha: 0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.2),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.map_rounded, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(post.courseTitle, style: AppTypography.titleMedium),
                      const SizedBox(height: 2),
                      Text(
                        '${post.region} · ${post.places}곳 · ${_formatCost(post.totalCost)}',
                        style: AppTypography.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: AppColors.textTertiary,
                ),
              ],
            ),
          ),
          // 내용
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(post.content, style: AppTypography.bodyLarge),
          ),
          // 태그
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 8,
              children: post.tags.map((tag) {
                return Text(
                  '#$tag',
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.primary,
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 12),
          // 액션
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: AppColors.surfaceVariant),
              ),
            ),
            child: Row(
              children: [
                _ActionButton(
                  icon: Icons.favorite_border_rounded,
                  label: '${post.likes}',
                  onTap: () {},
                ),
                const SizedBox(width: 16),
                _ActionButton(
                  icon: Icons.chat_bubble_outline_rounded,
                  label: '${post.comments}',
                  onTap: () {},
                ),
                const Spacer(),
                _ActionButton(
                  icon: Icons.bookmark_border_rounded,
                  label: '저장',
                  onTap: () {},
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

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.textSecondary),
          const SizedBox(width: 4),
          Text(
            label,
            style: AppTypography.labelMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _SelectableCourseCard extends StatelessWidget {
  final String title;
  final String date;
  final int places;
  final VoidCallback onTap;

  const _SelectableCourseCard({
    required this.title,
    required this.date,
    required this.places,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surfaceVariant,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.map_rounded, color: AppColors.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTypography.titleMedium),
                  Text(
                    '$date · $places곳',
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: AppColors.textTertiary,
            ),
          ],
        ),
      ),
    );
  }
}
