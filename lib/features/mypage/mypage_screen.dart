import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';

/// 마이페이지 화면
class MyPageScreen extends ConsumerWidget {
  const MyPageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text('마이페이지'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_rounded),
            onPressed: () {
              _showSettingsBottomSheet(context);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
        child: Column(
          children: [
            // 프로필 카드
            _ProfileCard(),
            const SizedBox(height: 24),
            // 통계
            _StatsCard(),
            const SizedBox(height: 24),
            // 메뉴 그룹
            _MenuGroup(
              title: '내 활동',
              items: [
                _MenuItem(
                  icon: Icons.bookmark_rounded,
                  iconColor: AppColors.primary,
                  title: '저장한 코스',
                  subtitle: '12개',
                  onTap: () {},
                ),
                _MenuItem(
                  icon: Icons.favorite_rounded,
                  iconColor: AppColors.error,
                  title: '좋아요한 코스',
                  subtitle: '28개',
                  onTap: () {},
                ),
                _MenuItem(
                  icon: Icons.chat_rounded,
                  iconColor: AppColors.accent,
                  title: '내 댓글',
                  subtitle: '15개',
                  onTap: () {},
                ),
              ],
            ),
            const SizedBox(height: 16),
            _MenuGroup(
              title: '앱 설정',
              items: [
                _MenuItem(
                  icon: Icons.notifications_rounded,
                  iconColor: AppColors.warning,
                  title: '알림 설정',
                  onTap: () {},
                  hasArrow: true,
                ),
                _MenuItem(
                  icon: Icons.location_on_rounded,
                  iconColor: AppColors.success,
                  title: '위치 서비스',
                  onTap: () {},
                  hasArrow: true,
                ),
                _MenuItem(
                  icon: Icons.palette_rounded,
                  iconColor: AppColors.secondary,
                  title: '테마 설정',
                  subtitle: '라이트 모드',
                  onTap: () {},
                  hasArrow: true,
                ),
              ],
            ),
            const SizedBox(height: 16),
            _MenuGroup(
              title: '지원',
              items: [
                _MenuItem(
                  icon: Icons.help_outline_rounded,
                  iconColor: AppColors.textSecondary,
                  title: '도움말',
                  onTap: () {},
                  hasArrow: true,
                ),
                _MenuItem(
                  icon: Icons.info_outline_rounded,
                  iconColor: AppColors.textSecondary,
                  title: '앱 정보',
                  subtitle: 'v1.0.0',
                  onTap: () {},
                  hasArrow: true,
                ),
                _MenuItem(
                  icon: Icons.mail_outline_rounded,
                  iconColor: AppColors.textSecondary,
                  title: '문의하기',
                  onTap: () {},
                  hasArrow: true,
                ),
              ],
            ),
            const SizedBox(height: 32),
            // 로그아웃
            TextButton(
              onPressed: () {
                _showLogoutDialog(context);
              },
              child: Text(
                '로그아웃',
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.error,
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _showSettingsBottomSheet(BuildContext context) {
    // TODO: 설정 바텀시트
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text('로그아웃'),
        content: const Text('정말 로그아웃 하시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('취소'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: 로그아웃 처리
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: const Text('로그아웃'),
          ),
        ],
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppShadows.colored,
      ),
      child: Row(
        children: [
          // 아바타
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.5),
                width: 2,
              ),
            ),
            child: const Center(
              child: Text(
                '👤',
                style: TextStyle(fontSize: 32),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // 정보
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '김민수',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'minsu@email.com',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.8),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    '데이트 마스터 🏆',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // 편집 버튼
          IconButton(
            onPressed: () {
              // TODO: 프로필 편집
            },
            icon: Icon(
              Icons.edit_rounded,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppShadows.small,
      ),
      child: Row(
        children: [
          Expanded(
            child: _StatItem(
              value: '24',
              label: '완료한 코스',
              icon: Icons.check_circle_rounded,
              color: AppColors.success,
            ),
          ),
          Container(width: 1, height: 40, color: AppColors.surfaceVariant),
          Expanded(
            child: _StatItem(
              value: '156',
              label: '방문한 장소',
              icon: Icons.place_rounded,
              color: AppColors.primary,
            ),
          ),
          Container(width: 1, height: 40, color: AppColors.surfaceVariant),
          Expanded(
            child: _StatItem(
              value: '12',
              label: '함께한 친구',
              icon: Icons.people_rounded,
              color: AppColors.secondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  final Color color;

  const _StatItem({
    required this.value,
    required this.label,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 8),
        Text(
          value,
          style: AppTypography.headlineMedium.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: AppTypography.bodySmall.copyWith(
            color: AppColors.textTertiary,
          ),
        ),
      ],
    );
  }
}

class _MenuGroup extends StatelessWidget {
  final String title;
  final List<_MenuItem> items;

  const _MenuGroup({
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            title,
            style: AppTypography.labelMedium.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: AppShadows.small,
          ),
          child: Column(
            children: items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              return Column(
                children: [
                  item,
                  if (index < items.length - 1)
                    Divider(
                      height: 1,
                      indent: 60,
                      color: AppColors.surfaceVariant,
                    ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;
  final bool hasArrow;

  const _MenuItem({
    required this.icon,
    required this.iconColor,
    required this.title,
    this.subtitle,
    required this.onTap,
    this.hasArrow = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(title, style: AppTypography.bodyLarge),
            ),
            if (subtitle != null)
              Text(
                subtitle!,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
            if (hasArrow) ...[
              const SizedBox(width: 8),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: AppColors.textTertiary,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
