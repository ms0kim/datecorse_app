import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/course_request.dart';
import '../../providers/course_provider.dart';
import 'course_result_screen.dart';

/// 코스 생성 입력 화면 - 감성적이고 세련된 UI
class CourseInputScreen extends ConsumerStatefulWidget {
  const CourseInputScreen({super.key});

  @override
  ConsumerState<CourseInputScreen> createState() => _CourseInputScreenState();
}

class _CourseInputScreenState extends ConsumerState<CourseInputScreen> {
  final _formKey = GlobalKey<FormState>();
  final _regionController = TextEditingController();

  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = const TimeOfDay(hour: 12, minute: 0);
  int _durationHours = 4;
  int _numberOfPeople = 2;
  CompanionType _companionType = CompanionType.lover;
  final List<String> _preferences = [];
  int? _budgetPerPerson;

  @override
  void dispose() {
    _regionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text('코스 만들기'),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            _buildLocationSection(),
            const SizedBox(height: 28),
            _buildDateTimeSection(),
            const SizedBox(height: 28),
            _buildDurationSection(),
            const SizedBox(height: 28),
            _buildCompanionSection(),
            const SizedBox(height: 28),
            _buildPreferencesSection(),
            const SizedBox(height: 28),
            _buildBudgetSection(),
            const SizedBox(height: 36),
            _buildGenerateButton(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(width: 8),
          Text(title, style: AppTypography.titleLarge),
        ],
      ),
    );
  }

  Widget _buildLocationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('어디서 만나세요?', Icons.location_on_outlined),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: AppShadows.subtle,
          ),
          child: TextFormField(
            controller: _regionController,
            decoration: InputDecoration(
              hintText: '장소를 입력하세요 (예: 홍대, 강남)',
              prefixIcon: Icon(Icons.search_rounded, color: AppColors.gray500),
              filled: true,
              fillColor: Colors.transparent,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
            onChanged: (_) => setState(() {}),
            validator: (value) {
              if (value == null || value.isEmpty) return '장소를 입력해주세요';
              return null;
            },
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: ['홍대', '강남', '성수', '이태원', '여의도'].map((region) {
            final isSelected = _regionController.text == region;
            return GestureDetector(
              onTap: () {
                _regionController.text = region;
                setState(() {});
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  gradient: isSelected ? AppColors.primaryGradient : null,
                  color: isSelected ? null : AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: isSelected ? AppShadows.colored : AppShadows.subtle,
                ),
                child: Text(
                  region,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: isSelected ? Colors.white : AppColors.textSecondary,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildDateTimeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('언제 만나세요?', Icons.calendar_today_outlined),
        Row(
          children: [
            Expanded(child: _DateTimeCard(
              icon: Icons.calendar_month_rounded,
              label: '날짜',
              value: _formatDate(_selectedDate),
              color: AppColors.primary,
              onTap: _selectDate,
            )),
            const SizedBox(width: 12),
            Expanded(child: _DateTimeCard(
              icon: Icons.access_time_rounded,
              label: '시간',
              value: _formatTime(_selectedTime),
              color: AppColors.secondary,
              onTap: _selectTime,
            )),
          ],
        ),
      ],
    );
  }

  Widget _buildDurationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.timer_outlined, color: AppColors.primary, size: 20),
            const SizedBox(width: 8),
            Text('소요 시간', style: AppTypography.titleLarge),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '$_durationHours시간',
                style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: AppColors.primary,
            inactiveTrackColor: AppColors.gray200,
            thumbColor: AppColors.primary,
            overlayColor: AppColors.primary.withValues(alpha: 0.15),
            trackHeight: 6,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
          ),
          child: Slider(
            value: _durationHours.toDouble(),
            min: 1,
            max: 12,
            divisions: 11,
            onChanged: (v) => setState(() => _durationHours = v.round()),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('1시간', style: AppTypography.bodySmall),
              Text('12시간', style: AppTypography.bodySmall),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCompanionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('누구와 함께하세요?', Icons.people_outline_rounded),
        // 인원 수
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: AppShadows.subtle,
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.group_rounded, color: AppColors.accent, size: 22),
              ),
              const SizedBox(width: 14),
              Text('인원 수', style: AppTypography.titleMedium),
              const Spacer(),
              _CounterButton(icon: Icons.remove, enabled: _numberOfPeople > 1, onTap: () => setState(() => _numberOfPeople--)),
              Container(
                width: 48,
                alignment: Alignment.center,
                child: Text(
                  '$_numberOfPeople',
                  style: AppTypography.headlineMedium.copyWith(color: AppColors.primary),
                ),
              ),
              _CounterButton(icon: Icons.add, enabled: _numberOfPeople < 10, onTap: () => setState(() => _numberOfPeople++)),
            ],
          ),
        ),
        const SizedBox(height: 14),
        // 관계 선택
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: CompanionType.values.map((type) {
            final isSelected = type == _companionType;
            final config = _getCompanionConfig(type);
            return GestureDetector(
              onTap: () => setState(() => _companionType = type),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  gradient: isSelected ? AppColors.vibrantGradient : null,
                  color: isSelected ? null : AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: isSelected ? AppShadows.colored : AppShadows.subtle,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(config.emoji, style: const TextStyle(fontSize: 16)),
                    const SizedBox(width: 6),
                    Text(
                      config.label,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: isSelected ? Colors.white : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildPreferencesSection() {
    final options = [
      _PrefOption('korean_food', '한식', Icons.rice_bowl_rounded, AppColors.primary),
      _PrefOption('japanese_food', '일식', Icons.set_meal_rounded, AppColors.accent),
      _PrefOption('western_food', '양식', Icons.local_pizza_rounded, AppColors.warmPeach),
      _PrefOption('cafe', '카페', Icons.local_cafe_rounded, AppColors.cafe),
      _PrefOption('nature', '자연', Icons.park_rounded, AppColors.success),
      _PrefOption('culture', '문화', Icons.museum_rounded, AppColors.secondary),
      _PrefOption('shopping', '쇼핑', Icons.shopping_bag_rounded, AppColors.warmRose),
      _PrefOption('activity', '액티비티', Icons.sports_tennis_rounded, AppColors.coolBlue),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('어떤 활동을 원하세요?', Icons.interests_outlined),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            childAspectRatio: 0.85,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: options.length,
          itemBuilder: (context, index) {
            final opt = options[index];
            final isSelected = _preferences.contains(opt.id);
            return GestureDetector(
              onTap: () {
                setState(() {
                  if (isSelected) {
                    _preferences.remove(opt.id);
                  } else {
                    _preferences.add(opt.id);
                  }
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  color: isSelected ? opt.color.withValues(alpha: 0.15) : AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isSelected ? opt.color : AppColors.gray200,
                    width: isSelected ? 2 : 1,
                  ),
                  boxShadow: isSelected ? [
                    BoxShadow(
                      color: opt.color.withValues(alpha: 0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ] : null,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(opt.icon, size: 26, color: isSelected ? opt.color : AppColors.gray500),
                    const SizedBox(height: 6),
                    Text(
                      opt.label,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                        color: isSelected ? opt.color : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildBudgetSection() {
    final budgets = [
      (null, '상관없음', Icons.all_inclusive_rounded),
      (30000, '3만원', Icons.attach_money_rounded),
      (50000, '5만원', Icons.monetization_on_rounded),
      (100000, '10만원', Icons.diamond_rounded),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('1인당 예산은요?', Icons.wallet_outlined),
        Row(
          children: budgets.map((b) {
            final isSelected = _budgetPerPerson == b.$1;
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: b != budgets.last ? 8 : 0),
                child: GestureDetector(
                  onTap: () => setState(() => _budgetPerPerson = b.$1),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      gradient: isSelected ? AppColors.sunsetGradient : null,
                      color: isSelected ? null : AppColors.surface,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: isSelected ? AppShadows.warm : AppShadows.subtle,
                    ),
                    child: Column(
                      children: [
                        Icon(
                          b.$3,
                          size: 20,
                          color: isSelected ? Colors.white : AppColors.gray500,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          b.$2,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: isSelected ? Colors.white : AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildGenerateButton() {
    return GestureDetector(
      onTap: _generateCourse,
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          gradient: AppColors.vibrantGradient,
          borderRadius: BorderRadius.circular(16),
          boxShadow: AppShadows.colored,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 22),
            const SizedBox(width: 10),
            const Text(
              'AI 코스 추천받기',
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    const weekdays = ['월', '화', '수', '목', '금', '토', '일'];
    return '${date.month}/${date.day} (${weekdays[date.weekday - 1]})';
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hour;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = hour < 12 ? '오전' : '오후';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '$period $displayHour:$minute';
  }

  _CompanionConfig _getCompanionConfig(CompanionType type) {
    switch (type) {
      case CompanionType.lover: return _CompanionConfig('💕', '연인');
      case CompanionType.friend: return _CompanionConfig('👫', '친구');
      case CompanionType.family: return _CompanionConfig('👨‍👩‍👧', '가족');
      case CompanionType.colleague: return _CompanionConfig('💼', '동료');
      case CompanionType.solo: return _CompanionConfig('🧘', '혼자');
    }
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(colorScheme: ColorScheme.light(primary: AppColors.primary)),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  Future<void> _selectTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(colorScheme: ColorScheme.light(primary: AppColors.primary)),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _selectedTime = picked);
  }

  void _generateCourse() {
    if (!_formKey.currentState!.validate()) return;

    final startDateTime = DateTime(
      _selectedDate.year, _selectedDate.month, _selectedDate.day,
      _selectedTime.hour, _selectedTime.minute,
    );

    final request = CourseRequest(
      region: _regionController.text,
      startTime: startDateTime,
      durationHours: _durationHours,
      numberOfPeople: _numberOfPeople,
      companionType: _companionType,
      preferences: _preferences,
      budgetPerPerson: _budgetPerPerson,
    );

    ref.read(courseGenerationProvider.notifier).generateCourse(request);
    Navigator.push(context, MaterialPageRoute(builder: (_) => const CourseResultScreen()));
  }
}

// ============== Helper Widgets ==============

class _DateTimeCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final VoidCallback onTap;

  const _DateTimeCard({required this.icon, required this.label, required this.value, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: AppShadows.subtle,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 18, color: color),
                ),
                const SizedBox(width: 10),
                Text(label, style: AppTypography.bodySmall),
              ],
            ),
            const SizedBox(height: 10),
            Text(value, style: AppTypography.titleMedium.copyWith(color: color)),
          ],
        ),
      ),
    );
  }
}

class _CounterButton extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  const _CounterButton({required this.icon, required this.enabled, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: enabled ? AppColors.primary.withValues(alpha: 0.1) : AppColors.gray100,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 20, color: enabled ? AppColors.primary : AppColors.gray400),
      ),
    );
  }
}

class _CompanionConfig {
  final String emoji;
  final String label;
  _CompanionConfig(this.emoji, this.label);
}

class _PrefOption {
  final String id;
  final String label;
  final IconData icon;
  final Color color;
  _PrefOption(this.id, this.label, this.icon, this.color);
}
