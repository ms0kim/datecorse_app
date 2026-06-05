import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../../providers/auth_provider.dart';
import '../home/home_screen.dart';

/// 로그인 화면 - 카카오 + Apple 로그인
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.3, 1.0, curve: Curves.easeOutCubic),
      ),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _handleKakaoLogin() async {
    HapticFeedback.lightImpact();

    final authNotifier = ref.read(authProvider.notifier);
    final success = await authNotifier.signInWithKakao();

    if (success && mounted) {
      _navigateToHome();
    }
  }

  Future<void> _handleAppleLogin() async {
    HapticFeedback.lightImpact();

    final authNotifier = ref.read(authProvider.notifier);
    final success = await authNotifier.signInWithApple();

    if (success && mounted) {
      _navigateToHome();
    }
  }

  void _navigateToHome() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, animation, __) => const HomeScreen(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final size = MediaQuery.of(context).size;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Stack(
          children: [
            // 배경 그라데이션
            Positioned(
              top: -100,
              right: -100,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.primary.withValues(alpha: 0.15),
                      AppColors.primary.withValues(alpha: 0.0),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: -50,
              left: -50,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppColors.secondary.withValues(alpha: 0.2),
                      AppColors.secondary.withValues(alpha: 0.0),
                    ],
                  ),
                ),
              ),
            ),
            // 메인 콘텐츠
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const Spacer(flex: 2),
                    // 로고 및 타이틀
                    FadeTransition(
                      opacity: _fadeAnimation,
                      child: _LogoSection(),
                    ),
                    const Spacer(flex: 2),
                    // 로그인 버튼들
                    SlideTransition(
                      position: _slideAnimation,
                      child: FadeTransition(
                        opacity: _fadeAnimation,
                        child: _LoginButtons(
                          isLoading: authState.isLoading,
                          onKakaoLogin: _handleKakaoLogin,
                          onAppleLogin: _handleAppleLogin,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    // 이용약관
                    FadeTransition(
                      opacity: _fadeAnimation,
                      child: _TermsText(),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
            // 로딩 오버레이
            if (authState.isLoading)
              Container(
                color: Colors.black.withValues(alpha: 0.3),
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '로그인 중...',
                          style: AppTypography.bodyMedium,
                        ),
                      ],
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

/// 로고 섹션
class _LogoSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 앱 아이콘 - 경로/지도 컨셉
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            gradient: AppColors.vibrantGradient,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.4),
                blurRadius: 30,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: const Icon(
            Icons.route_rounded,
            color: Colors.white,
            size: 48,
          ),
        ),
        const SizedBox(height: 32),
        // 앱 이름
        Text(
          'DateCourse',
          style: AppTypography.displayLarge.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        // 슬로건
        Text(
          '어디 갈지 고민될 때,\nAI가 코스를 짜드려요',
          style: AppTypography.bodyLarge.copyWith(
            color: AppColors.textSecondary,
            height: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 40),
        // 일러스트/이모지 장식
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _FeatureChip(icon: '🍽️', label: '맛집'),
            const SizedBox(width: 12),
            _FeatureChip(icon: '☕', label: '카페'),
            const SizedBox(width: 12),
            _FeatureChip(icon: '🎬', label: '놀거리'),
          ],
        ),
      ],
    );
  }
}

class _FeatureChip extends StatelessWidget {
  final String icon;
  final String label;

  const _FeatureChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.1),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(icon, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 6),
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

/// 로그인 버튼들
class _LoginButtons extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onKakaoLogin;
  final VoidCallback onAppleLogin;

  const _LoginButtons({
    required this.isLoading,
    required this.onKakaoLogin,
    required this.onAppleLogin,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 카카오 로그인
        _SocialLoginButton(
          onTap: isLoading ? null : onKakaoLogin,
          backgroundColor: const Color(0xFFFEE500),
          textColor: const Color(0xFF191919),
          icon: _KakaoIcon(),
          label: '카카오로 시작하기',
        ),
        const SizedBox(height: 12),
        // Apple 로그인 (iOS만)
        if (Platform.isIOS) ...[
          _SocialLoginButton(
            onTap: isLoading ? null : onAppleLogin,
            backgroundColor: Colors.black,
            textColor: Colors.white,
            icon: const Icon(Icons.apple, color: Colors.white, size: 22),
            label: 'Apple로 시작하기',
          ),
          const SizedBox(height: 12),
        ],
        // 게스트 모드 (개발용)
        TextButton(
          onPressed: isLoading ? null : () {
            // 게스트 모드 또는 나중에 로그인
          },
          child: Text(
            '둘러보기',
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.textTertiary,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}

/// 소셜 로그인 버튼
class _SocialLoginButton extends StatefulWidget {
  final VoidCallback? onTap;
  final Color backgroundColor;
  final Color textColor;
  final Widget icon;
  final String label;

  const _SocialLoginButton({
    required this.onTap,
    required this.backgroundColor,
    required this.textColor,
    required this.icon,
    required this.label,
  });

  @override
  State<_SocialLoginButton> createState() => _SocialLoginButtonState();
}

class _SocialLoginButtonState extends State<_SocialLoginButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.97).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: widget.onTap != null ? (_) => _controller.forward() : null,
      onTapUp: widget.onTap != null
          ? (_) {
              _controller.reverse();
              widget.onTap?.call();
            }
          : null,
      onTapCancel: () => _controller.reverse(),
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: child,
          );
        },
        child: Container(
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            color: widget.backgroundColor,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: widget.backgroundColor.withValues(alpha: 0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              widget.icon,
              const SizedBox(width: 10),
              Text(
                widget.label,
                style: TextStyle(
                  color: widget.textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 카카오 아이콘
class _KakaoIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22,
      height: 22,
      child: CustomPaint(
        painter: _KakaoIconPainter(),
      ),
    );
  }
}

class _KakaoIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF191919)
      ..style = PaintingStyle.fill;

    final path = Path();
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = size.width / 2;

    // 카카오톡 말풍선 모양 (단순화)
    path.addOval(Rect.fromCircle(center: Offset(cx, cy - r * 0.1), radius: r * 0.75));

    // 꼬리
    path.moveTo(cx - r * 0.2, cy + r * 0.4);
    path.lineTo(cx - r * 0.4, cy + r * 0.85);
    path.lineTo(cx + r * 0.1, cy + r * 0.5);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// 이용약관 텍스트
class _TermsText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        style: AppTypography.bodySmall.copyWith(
          color: AppColors.textTertiary,
        ),
        children: [
          const TextSpan(text: '시작하면 '),
          TextSpan(
            text: '이용약관',
            style: TextStyle(
              color: AppColors.textSecondary,
              decoration: TextDecoration.underline,
            ),
          ),
          const TextSpan(text: ' 및 '),
          TextSpan(
            text: '개인정보처리방침',
            style: TextStyle(
              color: AppColors.textSecondary,
              decoration: TextDecoration.underline,
            ),
          ),
          const TextSpan(text: '에 동의하게 됩니다'),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}
