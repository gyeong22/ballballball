import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/auth/auth_provider.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../companion/data/companion_detail/repository/companion_detail_repository_provider.dart';
import '../../../companion/presentation/create/screen/companion_create_screen.dart';
import '../../../dutchpay/presentation/dutchpay_list/dutchpay_list_screen.dart';
import '../../../menu/presentation/profile/user_profile_screen.dart';
import '../../domain/entity/chat_room_entity.dart';
import '../provider/chat_room_provider.dart';
import 'join_requests_screen.dart';

/// 동행 설정 화면
class CompanionSettingsScreen extends ConsumerWidget {
  final int roomId;
  final int companionId;
  final String companionTitle;

  const CompanionSettingsScreen({
    super.key,
    required this.roomId,
    required this.companionId,
    required this.companionTitle,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(chatRoomNotifierProvider(roomId));

    return Scaffold(
      backgroundColor: AppColorStyles.gray5,
      appBar: AppBar(
        backgroundColor: AppColorStyles.white,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          '동행 설정',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColorStyles.textPrimary,
          ),
        ),
        centerTitle: true,
      ),
      body: state.maybeWhen(
        loaded: (room, messages, isSending) =>
            _buildContent(context, ref, room),
        orElse: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    WidgetRef ref,
    ChatRoomEntity room,
  ) {
    // 현재 사용자가 방장인지 확인
    final authState = ref.watch(authNotifierProvider);
    final currentUserId = authState.valueOrNull?.userId?.toString() ?? '';
    final isHost = room.participants
        .any((p) => p.id == currentUserId && p.isHost);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),

          // 참여자 목록 섹션
          _buildSection(
            title: '참여자 (${room.participantCount}명)',
            child: _buildParticipantsList(context, ref, room.participants),
          ),

          const SizedBox(height: 16),

          // 더치페이 (모든 참가자 사용 가능)
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColorStyles.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: _buildMenuItem(
              context: context,
              icon: Icons.payments_outlined,
              title: '더치페이',
              subtitle: '동행원들과 정산하기',
              onTap: () => _handleSeparateSettlement(context, companionId),
            ),
          ),
          const SizedBox(height: 16),

          // 방장 전용 메뉴
          if (isHost) ...[
            _buildSection(
              title: '방장 메뉴',
              child: Column(
                children: [
                  _buildMenuItem(
                    context: context,
                    icon: Icons.person_add_outlined,
                    title: '가입 요청 목록',
                    subtitle: '새로운 가입 요청을 확인하세요',
                    onTap: () => _navigateToJoinRequests(context, ref, companionId),
                  ),
                  const Divider(height: 1),
                  _buildMenuItem(
                    context: context,
                    icon: Icons.edit_outlined,
                    title: '동행 글 수정',
                    subtitle: '동행 정보를 수정합니다',
                    onTap: () => _handleEditCompanion(context, ref, companionId),
                  ),
                  const Divider(height: 1),
                  _buildMenuItem(
                    context: context,
                    icon: Icons.block,
                    title: '동행 종료',
                    subtitle: '동행 모집을 마감합니다',
                    iconColor: AppColorStyles.warning,
                    titleColor: AppColorStyles.warning,
                    onTap: () => _handleCloseCompanion(context, ref),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],

          // 일반 메뉴 (참가자용)
          if (!isHost)
            _buildSection(
              title: '설정',
              child: Column(
                children: [
                  _buildMenuItem(
                    context: context,
                    icon: Icons.exit_to_app,
                    title: '동행 나가기',
                    subtitle: '동행에서 나갑니다',
                    iconColor: AppColorStyles.warning,
                    titleColor: AppColorStyles.warning,
                    onTap: () => _handleLeaveCompanion(context, ref),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  /// 섹션 빌더
  Widget _buildSection({
    required String title,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColorStyles.gray2,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppColorStyles.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: child,
        ),
      ],
    );
  }

  /// 참여자 목록
  Widget _buildParticipantsList(
    BuildContext context,
    WidgetRef ref,
    List<ChatParticipant> participants,
  ) {
    return Column(
      children: List.generate(participants.length, (index) {
        final participant = participants[index];
        final isLast = index == participants.length - 1;

        return Column(
          children: [
            _buildParticipantTile(context, ref, participant),
            if (!isLast)
              const Divider(
                height: 1,
                indent: 16,
                endIndent: 16,
              ),
          ],
        );
      }),
    );
  }


  /// 참여자 타일
  Widget _buildParticipantTile(
    BuildContext context,
    WidgetRef ref,
    ChatParticipant participant,
  ) {
    final authState = ref.watch(authNotifierProvider);
    final currentUserId = authState.valueOrNull?.userId?.toString() ?? '';
    return GestureDetector(
      onTap: () {
        if (participant.id == currentUserId) {
          return;
        }
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => UserProfileScreen(
              userId: int.tryParse(participant.id) ?? 0,
              nickname: participant.nickname,
              profileImageUrl: participant.profileImg,
            ),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            // 프로필 이미지
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                color: AppColorStyles.gray4,
                shape: BoxShape.circle,
              ),
              child: participant.profileImg.isNotEmpty
                  ? ClipOval(
                      child: Image.network(
                        participant.profileImg,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.person,
                          size: 24,
                          color: AppColorStyles.gray2,
                        ),
                      ),
                    )
                  : const Icon(
                      Icons.person,
                      size: 24,
                      color: AppColorStyles.gray2,
                    ),
            ),
            const SizedBox(width: 12),

            // 닉네임
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        participant.nickname,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AppColorStyles.textPrimary,
                        ),
                      ),
                      if (participant.isHost) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColorStyles.primary100,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text(
                            '방장',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppColorStyles.white,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 메뉴 아이템
  Widget _buildMenuItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    String? subtitle,
    Color? iconColor,
    Color? titleColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(
              icon,
              size: 24,
              color: iconColor ?? AppColorStyles.gray1,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: titleColor ?? AppColorStyles.textPrimary,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColorStyles.gray3,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: 24,
              color: AppColorStyles.gray3,
            ),
          ],
        ),
      ),
    );
  }

  /// 가입 요청 목록으로 이동
  Future<void> _navigateToJoinRequests(BuildContext context, WidgetRef ref, int companionId) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => JoinRequestsScreen(
          companionId: companionId,
          companionTitle: companionTitle,
        ),
      ),
    );
    // 가입 요청 처리 후 채팅방 멤버 목록 갱신
    ref.invalidate(chatRoomNotifierProvider(roomId));
  }

  /// 동행 글 수정
  Future<void> _handleEditCompanion(
    BuildContext context,
    WidgetRef ref,
    int companionId,
  ) async {
    try {
      final repository = ref.read(companionDetailRepositoryProvider);
      final detail = await repository.getCompanionDetail(companionId);

      if (context.mounted) {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => CompanionCreateScreen(editData: detail),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('동행 정보를 불러오지 못했습니다'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  /// 더치페이
  void _handleSeparateSettlement(BuildContext context, int companionId) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => DutchpayListScreen(
          companionId: companionId,
          roomId: roomId,
        ),
      ),
    );
  }

  /// 동행 종료
  void _handleCloseCompanion(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColorStyles.warning.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.block,
                  color: AppColorStyles.warning,
                  size: 28,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                '동행 종료',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColorStyles.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '동행을 종료하면 더 이상 새로운\n참가자를 받을 수 없습니다.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: AppColorStyles.gray2,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColorStyles.gray1,
                          side: BorderSide(color: AppColorStyles.gray4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          '취소',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () async {
                          Navigator.pop(context);
                          try {
                            final repository = ref.read(companionDetailRepositoryProvider);
                            await repository.endCompanion(companionId);
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('동행이 종료되었습니다'),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            }
                          } catch (e) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('동행 종료에 실패했습니다'),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColorStyles.warning,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          '종료하기',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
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

  /// 동행 나가기
  void _handleLeaveCompanion(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColorStyles.warning.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.exit_to_app,
                  color: AppColorStyles.warning,
                  size: 28,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                '동행 나가기',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColorStyles.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
               Text(
                '동행에서 나가시겠습니까?\n채팅 내역은 삭제됩니다.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: AppColorStyles.gray2,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColorStyles.gray1,
                          side: BorderSide(color: AppColorStyles.gray4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          '취소',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context); // 다이얼로그 닫기
                          Navigator.pop(context); // 설정 화면 닫기
                          Navigator.pop(context); // 채팅방 닫기
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('동행에서 나갔습니다'),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColorStyles.warning,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          '나가기',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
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
}
