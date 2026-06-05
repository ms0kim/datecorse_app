import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../course_generation/course_input_screen.dart';
import '../history/history_screen.dart';
import '../community/community_screen.dart';
import '../mypage/mypage_screen.dart';

/// 현재 선택된 탭 인덱스 Provider
final selectedTabProvider = StateProvider<int>((ref) => 0);

/// 메인 홈 화면 - 감성적이고 세련된 UI
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with TickerProviderStateMixin {
  late final PageController _pageController;
  late final AnimationController _fabController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _fabController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _fabController.dispose();
    super.dispose();
  }

  void _onTabChanged(int index) {
    ref.read(selectedTabProvider.notifier).state = index;
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
    if (index == 0) {
      _fabController.reverse();
    } else {
      _fabController.forward();
    }
    HapticFeedback.lightImpact();
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = ref.watch(selectedTabProvider);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.background,
        extendBody: true,
        body: Stack(
          children: [
            PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                _HomeTab(),
                HistoryScreen(),
                CommunityScreen(),
                MyPageScreen(),
              ],
            ),
            // 글래시 바텀 네비게이션
            Positioned(
              left: 16,
              right: 16,
              bottom: MediaQuery.of(context).padding.bottom + 12,
              child: _GlassBottomNav(
                currentIndex: currentIndex,
                onTap: _onTabChanged,
              ),
            ),
          ],
        ),
        floatingActionButton: ScaleTransition(
          scale: Tween<double>(begin: 1, end: 0).animate(_fabController),
          child: _GradientFAB(
            onTap: () {
              Navigator.push(
                context,
                PageRouteBuilder(
                  pageBuilder: (_, animation, __) => const CourseInputScreen(),
                  transitionsBuilder: (_, animation, __, child) {
                    return SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 1),
                        end: Offset.zero,
                      ).animate(CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeOutCubic,
                      )),
                      child: child,
                    );
                  },
                  transitionDuration: const Duration(milliseconds: 350),
                ),
              );
            },
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      ),
    );
  }
}

/// 글래시 바텀 네비게이션
class _GlassBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _GlassBottomNav({
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Container(
          height: 68,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.6),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.1),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _NavItem(
                icon: Icons.home_outlined,
                activeIcon: Icons.home_rounded,
                label: '홈',
                isSelected: currentIndex == 0,
                color: AppColors.primary,
                onTap: () => onTap(0),
              ),
              _NavItem(
                icon: Icons.bookmark_outline_rounded,
                activeIcon: Icons.bookmark_rounded,
                label: '히스토리',
                isSelected: currentIndex == 1,
                color: AppColors.secondary,
                onTap: () => onTap(1),
              ),
              _NavItem(
                icon: Icons.explore_outlined,
                activeIcon: Icons.explore_rounded,
                label: '커뮤니티',
                isSelected: currentIndex == 2,
                color: AppColors.accent,
                onTap: () => onTap(2),
              ),
              _NavItem(
                icon: Icons.person_outline_rounded,
                activeIcon: Icons.person_rounded,
                label: '마이',
                isSelected: currentIndex == 3,
                color: AppColors.warmRose,
                onTap: () => onTap(3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isSelected;
  final Color color;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isSelected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? color.withValues(alpha: 0.12) : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? activeIcon : icon,
              size: 24,
              color: isSelected ? color : AppColors.gray500,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? color : AppColors.gray500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 그라데이션 FAB
class _GradientFAB extends StatelessWidget {
  final VoidCallback onTap;

  const _GradientFAB({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 76),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            gradient: AppColors.vibrantGradient,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.4),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Icon(
            Icons.add_rounded,
            color: Colors.white,
            size: 30,
          ),
        ),
      ),
    );
  }
}

/// 홈 탭
class _HomeTab extends StatelessWidget {
  const _HomeTab();

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverAppBar(
          expandedHeight: 100,
          floating: true,
          backgroundColor: AppColors.background,
          flexibleSpace: FlexibleSpaceBar(
            background: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    _AppLogo(),
                    const Spacer(),
                    _HeaderButton(
                      icon: Icons.notifications_outlined,
                      badge: 3,
                      onTap: () {},
                    ),
                    const SizedBox(width: 8),
                    _HeaderButton(
                      icon: Icons.search_rounded,
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 140),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _WelcomeSection(),
              const SizedBox(height: 24),
              _QuickActionCard(),
              const SizedBox(height: 28),
              _SectionHeader(title: '진행 중인 코스', icon: Icons.play_circle_outline_rounded),
              const SizedBox(height: 14),
              _ActiveCourseCard(),
              const SizedBox(height: 28),
              _SectionHeader(title: '초대받은 코스', icon: Icons.mail_outline_rounded, badge: '2'),
              const SizedBox(height: 14),
              _InvitedCoursesList(),
              const SizedBox(height: 28),
              _SectionHeader(title: '이번 주 인기', icon: Icons.local_fire_department_outlined),
              const SizedBox(height: 14),
              _PopularCoursesList(),
            ]),
          ),
        ),
      ],
    );
  }
}

/// 앱 로고
class _AppLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            gradient: AppColors.vibrantGradient,
            borderRadius: BorderRadius.circular(14),
            boxShadow: AppShadows.colored,
          ),
          child: const Icon(Icons.map_rounded, color: Colors.white, size: 22),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'DateCourse',
              style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.w700),
            ),
            Text(
              'AI 데이트 플래너',
              style: AppTypography.bodySmall.copyWith(fontSize: 10),
            ),
          ],
        ),
      ],
    );
  }
}

/// 헤더 버튼
class _HeaderButton extends StatelessWidget {
  final IconData icon;
  final int? badge;
  final VoidCallback onTap;

  const _HeaderButton({required this.icon, this.badge, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          boxShadow: AppShadows.subtle,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(icon, color: AppColors.textSecondary, size: 22),
            if (badge != null)
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    gradient: AppColors.vibrantGradient,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '$badge',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// 인사말
class _WelcomeSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final hour = DateTime.now().hour;
    String greeting = hour < 12 ? '좋은 아침이에요' : (hour < 18 ? '좋은 오후예요' : '좋은 저녁이에요');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          greeting,
          style: AppTypography.bodyMedium.copyWith(color: AppColors.primary),
        ),
        const SizedBox(height: 4),
        Text('오늘은 어디로\n떠나볼까요?', style: AppTypography.displayMedium),
      ],
    );
  }
}

/// 퀵 액션 카드
class _QuickActionCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.vibrantGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: AppShadows.colored,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'AI 코스 추천',
                      style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
                    ),
                    Text(
                      '완벽한 데이트 코스를 추천받아보세요',
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              _QuickChip(label: '데이트', emoji: '💕'),
              const SizedBox(width: 8),
              _QuickChip(label: '친구', emoji: '👫'),
              const SizedBox(width: 8),
              _QuickChip(label: '가족', emoji: '👨‍👩‍👧'),
              const SizedBox(width: 8),
              _QuickChip(label: '혼자', emoji: '🧘'),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickChip extends StatelessWidget {
  final String label;
  final String emoji;

  const _QuickChip({required this.label, required this.emoji});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}

/// 섹션 헤더
class _SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  final String? badge;

  const _SectionHeader({required this.title, required this.icon, this.badge});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 20),
        const SizedBox(width: 8),
        Text(title, style: AppTypography.titleLarge),
        if (badge != null) ...[
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              gradient: AppColors.vibrantGradient,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              badge!,
              style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
            ),
          ),
        ],
        const Spacer(),
        GestureDetector(
          onTap: () {},
          child: Text('더보기', style: AppTypography.bodySmall),
        ),
      ],
    );
  }
}

/// 진행 중인 코스
class _ActiveCourseCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppShadows.small,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(Icons.play_circle_rounded, color: AppColors.success, size: 14),
                    const SizedBox(width: 4),
                    Text('진행중', style: TextStyle(color: AppColors.success, fontSize: 12, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              const Spacer(),
              Text('오늘 오후 2:00', style: AppTypography.bodySmall),
            ],
          ),
          const SizedBox(height: 14),
          Text('홍대 감성 데이트', style: AppTypography.titleLarge),
          const SizedBox(height: 4),
          Text('4개 장소 · 김민수님과 함께', style: AppTypography.bodySmall),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: 0.25,
              backgroundColor: AppColors.gray200,
              valueColor: AlwaysStoppedAnimation(AppColors.primary),
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                _PlaceInfo(label: '현재', place: '연남동 브런치 카페', isActive: true),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Icon(Icons.arrow_forward_rounded, color: AppColors.gray400, size: 16),
                ),
                _PlaceInfo(label: '다음', place: '홍대 버스킹 거리', isActive: false),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PlaceInfo extends StatelessWidget {
  final String label;
  final String place;
  final bool isActive;

  const _PlaceInfo({required this.label, required this.place, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 10, color: isActive ? AppColors.primary : AppColors.gray500, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 2),
          Text(
            place,
            style: TextStyle(fontSize: 13, fontWeight: isActive ? FontWeight.w600 : FontWeight.w400, color: isActive ? AppColors.textPrimary : AppColors.textSecondary),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

/// 초대 리스트
class _InvitedCoursesList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _InvitedCard(inviter: '김민수', title: '이태원 세계음식 투어', date: '2월 20일', color: AppColors.secondary),
        const SizedBox(height: 10),
        _InvitedCard(inviter: '이영희', title: '성수동 힙플 데이트', date: '2월 22일', color: AppColors.accent),
      ],
    );
  }
}

class _InvitedCard extends StatelessWidget {
  final String inviter;
  final String title;
  final String date;
  final Color color;

  const _InvitedCard({required this.inviter, required this.title, required this.date, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppShadows.subtle,
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                inviter[0],
                style: TextStyle(color: color, fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$inviter님의 초대', style: AppTypography.bodySmall.copyWith(color: color, fontWeight: FontWeight.w500)),
                const SizedBox(height: 2),
                Text(title, style: AppTypography.titleSmall),
                Text(date, style: AppTypography.bodySmall),
              ],
            ),
          ),
          _MiniButton(label: '수락', isPrimary: true, color: color, onTap: () {}),
          const SizedBox(width: 6),
          _MiniButton(label: '거절', isPrimary: false, color: color, onTap: () {}),
        ],
      ),
    );
  }
}

class _MiniButton extends StatelessWidget {
  final String label;
  final bool isPrimary;
  final Color color;
  final VoidCallback onTap;

  const _MiniButton({required this.label, required this.isPrimary, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isPrimary ? color : color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: isPrimary ? Colors.white : color),
        ),
      ),
    );
  }
}

/// 인기 코스
class _PopularCoursesList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: ListView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        children: [
          _PopularCard(title: '성수 감성 카페 투어', author: '데이트마스터', likes: 1280, gradient: AppColors.primaryGradient),
          const SizedBox(width: 12),
          _PopularCard(title: '한강 피크닉 코스', author: '서울탐험가', likes: 892, gradient: AppColors.coolGradient),
          const SizedBox(width: 12),
          _PopularCard(title: '이태원 세계음식 여행', author: '맛집헌터', likes: 654, gradient: AppColors.lavenderGradient),
        ],
      ),
    );
  }
}

class _PopularCard extends StatelessWidget {
  final String title;
  final String author;
  final int likes;
  final LinearGradient gradient;

  const _PopularCard({required this.title, required this.author, required this.likes, required this.gradient});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppShadows.medium,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.location_on_rounded, color: Colors.white, size: 18),
          ),
          const Spacer(),
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w700, height: 1.2),
            maxLines: 2,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              CircleAvatar(
                radius: 10,
                backgroundColor: Colors.white.withValues(alpha: 0.3),
                child: Text(author[0], style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w600)),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(author, style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 11), overflow: TextOverflow.ellipsis),
              ),
              Icon(Icons.favorite_rounded, color: Colors.white.withValues(alpha: 0.9), size: 12),
              const SizedBox(width: 3),
              Text(_formatNum(likes), style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }

  String _formatNum(int n) => n >= 1000 ? '${(n / 1000).toStringAsFixed(1)}k' : '$n';
}
