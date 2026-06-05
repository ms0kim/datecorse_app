import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

/// 코스 확정 다이얼로그 - 알림 설정 포함
class CourseConfirmDialog extends StatefulWidget {
  final String courseTitle;
  final DateTime startTime;
  final int placeCount;
  final VoidCallback onConfirm;

  const CourseConfirmDialog({
    super.key,
    required this.courseTitle,
    required this.startTime,
    required this.placeCount,
    required this.onConfirm,
  });

  static Future<bool?> show(
    BuildContext context, {
    required String courseTitle,
    required DateTime startTime,
    required int placeCount,
    required VoidCallback onConfirm,
  }) {
    return showModalBottomSheet<bool>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => CourseConfirmDialog(
        courseTitle: courseTitle,
        startTime: startTime,
        placeCount: placeCount,
        onConfirm: onConfirm,
      ),
    );
  }

  @override
  State<CourseConfirmDialog> createState() => _CourseConfirmDialogState();
}

class _CourseConfirmDialogState extends State<CourseConfirmDialog> {
  bool _enableNotification = true;
  bool _enable30MinReminder = true;
  bool _enable15MinReminder = true;
  bool _enableLiveTracking = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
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
              const SizedBox(height: 24),
              // 헤더
              Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.check_circle_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('코스를 확정할까요?', style: AppTypography.headlineMedium),
                        const SizedBox(height: 4),
                        Text(
                          widget.courseTitle,
                          style: AppTypography.bodyMedium.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // 코스 정보
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    _InfoItem(
                      icon: Icons.calendar_today_rounded,
                      label: '날짜',
                      value: _formatDate(widget.startTime),
                    ),
                    const SizedBox(width: 24),
                    _InfoItem(
                      icon: Icons.access_time_rounded,
                      label: '시작',
                      value: _formatTime(widget.startTime),
                    ),
                    const SizedBox(width: 24),
                    _InfoItem(
                      icon: Icons.place_rounded,
                      label: '장소',
                      value: '${widget.placeCount}곳',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // 알림 설정
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.notifications_active_rounded,
                          color: AppColors.primary,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '실시간 알림 설정',
                          style: AppTypography.titleMedium.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                        const Spacer(),
                        Switch(
                          value: _enableNotification,
                          onChanged: (v) => setState(() => _enableNotification = v),
                          activeColor: AppColors.primary,
                        ),
                      ],
                    ),
                    if (_enableNotification) ...[
                      const SizedBox(height: 12),
                      Text(
                        '해당 시간이 되면 실시간 알림을 보내드릴게요!',
                        style: AppTypography.bodySmall.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _NotificationOption(
                        title: '30분 전 리마인더',
                        subtitle: '코스 시작 30분 전에 알려드려요',
                        isEnabled: _enable30MinReminder,
                        onChanged: (v) => setState(() => _enable30MinReminder = v),
                      ),
                      const SizedBox(height: 8),
                      _NotificationOption(
                        title: '15분 전 리마인더',
                        subtitle: '각 장소 이동 15분 전에 알려드려요',
                        isEnabled: _enable15MinReminder,
                        onChanged: (v) => setState(() => _enable15MinReminder = v),
                      ),
                      const SizedBox(height: 8),
                      _NotificationOption(
                        title: '실시간 진행 알림',
                        subtitle: '현재 장소와 다음 장소를 알려드려요',
                        isEnabled: _enableLiveTracking,
                        onChanged: (v) => setState(() => _enableLiveTracking = v),
                        highlight: true,
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // 버튼
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context, false),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: BorderSide(
                          color: AppColors.textTertiary.withValues(alpha: 0.3),
                        ),
                      ),
                      child: const Text('취소'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: AppShadows.colored,
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          widget.onConfirm();
                          Navigator.pop(context, true);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.check_rounded, color: Colors.white),
                            SizedBox(width: 8),
                            Text(
                              '확정하기',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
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

  String _formatDate(DateTime date) {
    const weekdays = ['월', '화', '수', '목', '금', '토', '일'];
    return '${date.month}/${date.day}(${weekdays[date.weekday - 1]})';
  }

  String _formatTime(DateTime time) {
    final hour = time.hour;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = hour < 12 ? '오전' : '오후';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '$period $displayHour:$minute';
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 20, color: AppColors.textTertiary),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTypography.bodySmall.copyWith(
            color: AppColors.textTertiary,
          ),
        ),
        const SizedBox(height: 2),
        Text(value, style: AppTypography.labelLarge),
      ],
    );
  }
}

class _NotificationOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isEnabled;
  final ValueChanged<bool> onChanged;
  final bool highlight;

  const _NotificationOption({
    required this.title,
    required this.subtitle,
    required this.isEnabled,
    required this.onChanged,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!isEnabled),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: highlight
              ? AppColors.primary.withValues(alpha: 0.1)
              : AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: highlight
              ? Border.all(color: AppColors.primary.withValues(alpha: 0.3))
              : null,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(title, style: AppTypography.labelLarge),
                      if (highlight) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            '추천',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),
            Checkbox(
              value: isEnabled,
              onChanged: (v) => onChanged(v ?? false),
              activeColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
