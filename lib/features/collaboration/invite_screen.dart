import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';

/// 초대 화면 - 친구 초대/초대 관리
class InviteScreen extends ConsumerStatefulWidget {
  final String planId;
  final String planTitle;

  const InviteScreen({
    super.key,
    required this.planId,
    required this.planTitle,
  });

  @override
  ConsumerState<InviteScreen> createState() => _InviteScreenState();
}

class _InviteScreenState extends ConsumerState<InviteScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text('친구 초대'),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: AppColors.textTertiary,
          indicatorColor: AppColors.primary,
          tabs: const [
            Tab(text: '초대하기'),
            Tab(text: '초대 현황'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _InviteTab(
            planId: widget.planId,
            planTitle: widget.planTitle,
            searchController: _searchController,
          ),
          _InviteStatusTab(planId: widget.planId),
        ],
      ),
    );
  }
}

class _InviteTab extends StatelessWidget {
  final String planId;
  final String planTitle;
  final TextEditingController searchController;

  const _InviteTab({
    required this.planId,
    required this.planTitle,
    required this.searchController,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 링크 공유
          _ShareLinkCard(planId: planId, planTitle: planTitle),
          const SizedBox(height: 24),
          // 사용자 검색
          Text('친구 검색', style: AppTypography.titleMedium),
          const SizedBox(height: 12),
          TextField(
            controller: searchController,
            decoration: InputDecoration(
              hintText: '이메일 또는 닉네임으로 검색',
              prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textTertiary),
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear_rounded),
                onPressed: () => searchController.clear(),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // 검색 결과 / 최근 친구
          Text(
            '최근 함께한 친구',
            style: AppTypography.labelMedium.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
          const SizedBox(height: 12),
          _FriendList(),
        ],
      ),
    );
  }
}

class _ShareLinkCard extends StatelessWidget {
  final String planId;
  final String planTitle;

  const _ShareLinkCard({required this.planId, required this.planTitle});

  @override
  Widget build(BuildContext context) {
    final inviteLink = 'datecourse://invite/$planId';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withValues(alpha: 0.1),
            AppColors.secondary.withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.link_rounded, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('초대 링크로 공유', style: AppTypography.titleMedium),
                    Text(
                      '링크를 공유하면 누구나 참여할 수 있어요',
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // 링크 표시
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    inviteLink,
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: inviteLink));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('링크가 복사되었습니다!')),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      '복사',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // 공유 버튼들
          Row(
            children: [
              Expanded(
                child: _ShareButton(
                  icon: Icons.chat_rounded,
                  label: '카카오톡',
                  color: const Color(0xFFFEE500),
                  iconColor: Colors.black87,
                  onTap: () {
                    // TODO: 카카오톡 공유
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ShareButton(
                  icon: Icons.message_rounded,
                  label: '문자',
                  color: AppColors.success,
                  onTap: () {
                    // TODO: 문자 공유
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ShareButton(
                  icon: Icons.more_horiz_rounded,
                  label: '더보기',
                  color: AppColors.textSecondary,
                  onTap: () {
                    // TODO: 시스템 공유
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ShareButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color? iconColor;
  final VoidCallback onTap;

  const _ShareButton({
    required this.icon,
    required this.label,
    required this.color,
    this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Icon(icon, color: iconColor ?? color, size: 24),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: iconColor ?? color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FriendList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final friends = [
      _FriendData('김민수', 'minsu@email.com', true),
      _FriendData('이영희', 'younghee@email.com', false),
      _FriendData('박철수', 'chulsoo@email.com', false),
    ];

    return Column(
      children: friends.map((friend) {
        return _FriendItem(friend: friend);
      }).toList(),
    );
  }
}

class _FriendData {
  final String name;
  final String email;
  final bool isInvited;

  _FriendData(this.name, this.email, this.isInvited);
}

class _FriendItem extends StatefulWidget {
  final _FriendData friend;

  const _FriendItem({required this.friend});

  @override
  State<_FriendItem> createState() => _FriendItemState();
}

class _FriendItemState extends State<_FriendItem> {
  late bool _isInvited;

  @override
  void initState() {
    super.initState();
    _isInvited = widget.friend.isInvited;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.surfaceVariant),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.primary.withValues(alpha: 0.1),
            child: Text(
              widget.friend.name[0],
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.friend.name, style: AppTypography.titleMedium),
                Text(
                  widget.friend.email,
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              setState(() => _isInvited = !_isInvited);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: _isInvited ? AppColors.surfaceVariant : AppColors.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                _isInvited ? '초대됨' : '초대',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: _isInvited ? AppColors.textTertiary : Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InviteStatusTab extends StatelessWidget {
  final String planId;

  const _InviteStatusTab({required this.planId});

  @override
  Widget build(BuildContext context) {
    final invitations = [
      _InvitationData('김민수', 'accepted', '2시간 전'),
      _InvitationData('이영희', 'pending', '1일 전'),
      _InvitationData('박철수', 'declined', '2일 전'),
    ];

    if (invitations.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.people_outline_rounded,
              size: 64,
              color: AppColors.textTertiary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              '아직 초대한 친구가 없어요',
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: invitations.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final invitation = invitations[index];
        return _InvitationStatusCard(invitation: invitation);
      },
    );
  }
}

class _InvitationData {
  final String name;
  final String status; // pending, accepted, declined
  final String invitedAt;

  _InvitationData(this.name, this.status, this.invitedAt);
}

class _InvitationStatusCard extends StatelessWidget {
  final _InvitationData invitation;

  const _InvitationStatusCard({required this.invitation});

  @override
  Widget build(BuildContext context) {
    final statusConfig = _getStatusConfig(invitation.status);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.surfaceVariant),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: statusConfig.color.withValues(alpha: 0.1),
            child: Text(
              invitation.name[0],
              style: TextStyle(
                color: statusConfig.color,
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(invitation.name, style: AppTypography.titleMedium),
                Text(
                  '초대: ${invitation.invitedAt}',
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: statusConfig.color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(statusConfig.icon, size: 14, color: statusConfig.color),
                const SizedBox(width: 4),
                Text(
                  statusConfig.label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: statusConfig.color,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _StatusConfig _getStatusConfig(String status) {
    switch (status) {
      case 'accepted':
        return _StatusConfig(AppColors.success, Icons.check_rounded, '수락됨');
      case 'declined':
        return _StatusConfig(AppColors.error, Icons.close_rounded, '거절됨');
      default:
        return _StatusConfig(AppColors.warning, Icons.schedule_rounded, '대기중');
    }
  }
}

class _StatusConfig {
  final Color color;
  final IconData icon;
  final String label;

  _StatusConfig(this.color, this.icon, this.label);
}
