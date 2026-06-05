import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/login_screen.dart';
import 'features/home/home_screen.dart';
import 'providers/auth_provider.dart';

class DateCourseApp extends ConsumerStatefulWidget {
  const DateCourseApp({super.key});

  @override
  ConsumerState<DateCourseApp> createState() => _DateCourseAppState();
}

class _DateCourseAppState extends ConsumerState<DateCourseApp> {
  @override
  void initState() {
    super.initState();
    // 앱 시작 시 인증 상태 확인
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(authProvider.notifier).checkAuthStatus();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DateCourse',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const _AuthGate(),
    );
  }
}

/// 인증 상태에 따른 화면 분기
class _AuthGate extends ConsumerWidget {
  const _AuthGate();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    // 초기 로딩 중
    if (authState.isLoading && !authState.isAuthenticated) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 앱 로고
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  gradient: AppColors.vibrantGradient,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: AppShadows.colored,
                ),
                child: const Icon(
                  Icons.route_rounded,
                  color: Colors.white,
                  size: 40,
                ),
              ),
              const SizedBox(height: 24),
              const CircularProgressIndicator(
                color: AppColors.primary,
                strokeWidth: 3,
              ),
            ],
          ),
        ),
      );
    }

    // 인증 상태에 따라 화면 분기
    if (authState.isAuthenticated) {
      return const HomeScreen();
    } else {
      return const LoginScreen();
    }
  }
}
