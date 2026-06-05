import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/course_provider.dart';
import '../../providers/map_provider.dart';
import '../../widgets/course_confirm_dialog.dart';
import '../collaboration/invite_screen.dart';
import '../history/history_screen.dart';
import 'widgets/course_map_view.dart';
import 'widgets/course_list_view.dart';
import 'widgets/course_summary_card.dart';

/// 코스 결과 화면 - 모던 UI
class CourseResultScreen extends ConsumerStatefulWidget {
  const CourseResultScreen({super.key});

  @override
  ConsumerState<CourseResultScreen> createState() => _CourseResultScreenState();
}

class _CourseResultScreenState extends ConsumerState<CourseResultScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _fadeAnimation;

  double _mapHeightRatio = 0.42;
  final double _minMapRatio = 0.25;
  final double _maxMapRatio = 0.65;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(courseGenerationProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: _buildBody(state),
    );
  }

  Widget _buildBody(CourseGenerationState state) {
    switch (state.status) {
      case CourseGenerationStatus.loading:
        return _buildLoadingState();
      case CourseGenerationStatus.error:
        return _buildErrorState(state.errorMessage);
      case CourseGenerationStatus.success:
        return _buildSuccessState(state);
      case CourseGenerationStatus.idle:
        return _buildLoadingState();
    }
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 애니메이션 로딩
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              shape: BoxShape.circle,
              boxShadow: AppShadows.colored,
            ),
            child: const Center(
              child: SizedBox(
                width: 40,
                height: 40,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 3,
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          Text(
            'AI가 완벽한 코스를 만들고 있어요',
            style: AppTypography.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            '잠시만 기다려주세요...',
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String? errorMessage) {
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
                color: AppColors.error.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.error_outline_rounded,
                size: 40,
                color: AppColors.error,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              '코스 생성에 실패했어요',
              style: AppTypography.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              errorMessage ?? '다시 시도해주세요',
              style: AppTypography.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('다시 시도'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuccessState(CourseGenerationState state) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Stack(
        children: [
          Column(
            children: [
              // 지도 영역
              _buildMapSection(),
              // 드래그 핸들
              _buildDragHandle(),
              // 리스트 영역
              Expanded(
                child: _buildListSection(state),
              ),
            ],
          ),
          // 상단 네비게이션
          _buildTopNavigation(state),
          // 하단 액션 버튼
          _buildBottomActions(state),
        ],
      ),
    );
  }

  Widget _buildTopNavigation(CourseGenerationState state) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + 8,
          left: 8,
          right: 8,
          bottom: 8,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              Colors.white.withValues(alpha: 0.9),
              Colors.white.withValues(alpha: 0),
            ],
          ),
        ),
        child: Row(
          children: [
            // 뒤로가기 버튼
            _CircleIconButton(
              icon: Icons.arrow_back_rounded,
              onTap: () => Navigator.pop(context),
            ),
            const Spacer(),
            // 새로고침 버튼
            _CircleIconButton(
              icon: Icons.refresh_rounded,
              onTap: _regenerateCourse,
            ),
            const SizedBox(width: 8),
            // 공유 버튼
            _CircleIconButton(
              icon: Icons.share_rounded,
              onTap: _shareCourse,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMapSection() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableHeight =
            MediaQuery.of(context).size.height -
            MediaQuery.of(context).padding.top -
            MediaQuery.of(context).padding.bottom -
            80; // bottom bar

        final mapHeight = availableHeight * _mapHeightRatio;

        return SizedBox(
          height: mapHeight,
          child: Stack(
            children: [
              const CourseMapView(),
              // 지도 컨트롤
              Positioned(
                right: 16,
                bottom: 24,
                child: _MapControls(
                  onFitAll: () => fitCameraToAllItems(ref),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDragHandle() {
    return GestureDetector(
      onVerticalDragUpdate: (details) {
        setState(() {
          _mapHeightRatio -= details.delta.dy / MediaQuery.of(context).size.height;
          _mapHeightRatio = _mapHeightRatio.clamp(_minMapRatio, _maxMapRatio);
        });
      },
      child: Container(
        height: 28,
        color: AppColors.background,
        child: Center(
          child: Container(
            width: 48,
            height: 5,
            decoration: BoxDecoration(
              color: AppColors.textTertiary.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildListSection(CourseGenerationState state) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // 요약 카드
          const CourseSummaryCard(),
          // 장소 리스트
          const Expanded(
            child: CourseListView(),
          ),
          // 하단 여백 (버튼 공간)
          const SizedBox(height: 90),
        ],
      ),
    );
  }

  Widget _buildBottomActions(CourseGenerationState state) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 16,
          bottom: MediaQuery.of(context).padding.bottom + 16,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          children: [
            // 초대 버튼
            Expanded(
              child: _ActionButton(
                icon: Icons.person_add_rounded,
                label: '초대',
                onTap: _inviteFriends,
                isPrimary: false,
              ),
            ),
            const SizedBox(width: 12),
            // 확정 버튼
            Expanded(
              flex: 2,
              child: _ActionButton(
                icon: Icons.check_rounded,
                label: '코스 확정하기',
                onTap: _confirmCourse,
                isPrimary: true,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _regenerateCourse() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => _ConfirmBottomSheet(
        title: '새로운 코스를 받아볼까요?',
        subtitle: '현재 코스가 사라지고\n새로운 추천을 받게 됩니다',
        confirmText: '새로 추천받기',
        confirmColor: AppColors.primary,
        onConfirm: () {
          Navigator.pop(context);
          // TODO: 재생성 로직
        },
      ),
    );
  }

  void _shareCourse() {
    // TODO: 공유 기능
  }

  void _inviteFriends() {
    final state = ref.read(courseGenerationProvider);
    final planId = state.plan?.id ?? 'temp_${DateTime.now().millisecondsSinceEpoch}';
    final planTitle = state.plan?.title ?? '새 코스';

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => InviteScreen(
          planId: planId,
          planTitle: planTitle,
        ),
      ),
    );
  }

  void _confirmCourse() {
    final state = ref.read(courseGenerationProvider);
    final plan = state.plan;

    if (plan == null) return;

    // CourseConfirmDialog 사용 - 실시간 알림 설정 포함
    CourseConfirmDialog.show(
      context,
      courseTitle: plan.title,
      startTime: plan.startTime,
      placeCount: plan.items.where((item) => item.isSelected).length,
      onConfirm: () {
        // 코스 확정 처리
        ref.read(courseGenerationProvider.notifier).confirmCourse();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '코스가 확정되었습니다!',
                        style: AppTypography.bodyMedium.copyWith(color: Colors.white),
                      ),
                      Text(
                        '해당 시간이 되면 알림을 보내드릴게요',
                        style: AppTypography.bodySmall.copyWith(
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating,
            margin: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            duration: const Duration(seconds: 3),
          ),
        );

        // 히스토리 화면으로 이동할지 현재 화면에 머물지 선택
        // 현재는 스낵바만 표시하고 현재 화면 유지
      },
    );
  }
}

// ================= 커스텀 위젯들 =================

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      elevation: 2,
      shadowColor: Colors.black.withValues(alpha: 0.1),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          child: Icon(icon, size: 22, color: AppColors.textPrimary),
        ),
      ),
    );
  }
}

class _MapControls extends StatelessWidget {
  final VoidCallback onFitAll;

  const _MapControls({required this.onFitAll});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: AppShadows.medium,
      ),
      child: Column(
        children: [
          _MapControlButton(
            icon: Icons.fullscreen_rounded,
            onTap: onFitAll,
          ),
        ],
      ),
    );
  }
}

class _MapControlButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _MapControlButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 44,
        height: 44,
        alignment: Alignment.center,
        child: Icon(icon, size: 22, color: AppColors.textSecondary),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isPrimary;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.isPrimary,
  });

  @override
  Widget build(BuildContext context) {
    if (isPrimary) {
      return Container(
        height: 52,
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.circular(14),
          boxShadow: AppShadows.colored,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(14),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: Colors.white, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: AppColors.textSecondary, size: 20),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: AppTypography.labelLarge.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ConfirmBottomSheet extends StatelessWidget {
  final String title;
  final String subtitle;
  final String confirmText;
  final Color confirmColor;
  final VoidCallback onConfirm;

  const _ConfirmBottomSheet({
    required this.title,
    required this.subtitle,
    required this.confirmText,
    required this.confirmColor,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).padding.bottom + 24,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.textTertiary.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          Text(title, style: AppTypography.headlineMedium),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: AppTypography.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: BorderSide(color: AppColors.textTertiary.withValues(alpha: 0.3)),
                  ),
                  child: const Text('취소'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: onConfirm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: confirmColor,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: Text(confirmText),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
