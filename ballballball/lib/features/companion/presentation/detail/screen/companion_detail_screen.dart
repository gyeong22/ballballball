import 'package:ballballball/core/theme/app_color_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/theme/app_small_button_styles.dart';
import '../../../../../temporary_user/current_user_provider.dart';
import '../../../../chat/data/data_source/chat_data_source_provider.dart';
import '../../../../chat/presentation/screen/chat_room_screen.dart';
import '../../create/screen/companion_create_screen.dart';
import '../provider/companion_detail_provider.dart';
import '../widgets/companion_detail_content.dart';
import '../widgets/companion_detail_header.dart';
import '../widgets/identity_verification_dialog.dart';
import '../widgets/join_request_dialog.dart';
class CompanionDetailScreen extends ConsumerWidget {
  final int companionId;
  const CompanionDetailScreen({
    super.key,
    required this.companionId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(companionDetailNotifierProvider(companionId));

    return Scaffold(
      backgroundColor: AppColorStyles.gray5,
      appBar: state.maybeWhen(
        loaded: (companion, isHost, isParticipating, _, __) {
          final canChat = isHost || isParticipating;

          return AppBar(
            backgroundColor: Colors.white,
            centerTitle: true,
            title: const SizedBox.shrink(),
            actions: [
              IconButton(
                icon: const Icon(Icons.chat_bubble_outline),
                color: canChat ? null : Colors.grey,
                onPressed: canChat
                    ? () => _navigateToChatRoom(context, ref, companion.title)
                    : () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('동행에 참가해야 채팅을 이용할 수 있습니다'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
              ),
            ],
          );
        },
        orElse: () => AppBar(),
      ),
      body: state.when(
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        loaded: (companion, isHost, isParticipating, isJoining, isCanceling) {
          return SingleChildScrollView(
            child: CompanionDetailContent(
              companion: companion,
              actionButton: _buildActionButton(
                context,
                ref,
                companion,
                isHost,
                isParticipating,
                isJoining,
                isCanceling,
              ),
            ),
          );
        },
        error: (message) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text(message),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  ref
                      .read(companionDetailNotifierProvider(companionId).notifier)
                      .retry();
                },
                child: const Text('다시 시도'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 액션 버튼 빌드
  Widget _buildActionButton(
      BuildContext context,
      WidgetRef ref,
      dynamic companion,
      bool isHost,
      bool isParticipating,
      bool isJoining,
      bool isCanceling,
      ) {
    // 1. 호스트인 경우 - 수정하기
    if (isHost) {
      return _actionButtonWrapper(
        child: OutlinedButton(
          onPressed: () => _navigateToEditScreen(context, companion),
          style: AppButtonStyles.outlinePrimary(),
          child: const Text(
            '수정',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
          ),
        ),
      );
    }

    // 2. 이미 참가 중인 경우 - 참가 취소
    if (isParticipating) {
      return _actionButtonWrapper(
        child: OutlinedButton(
          onPressed: isCanceling ? null : () => _handleCancel(context, ref),
          style: AppButtonStyles.outlinePrimary(),
          child: isCanceling
              ? _loadingIndicator()
              : const Text(
                  '참가 취소',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                ),
        ),
      );
    }

    // 3. 모집 마감된 경우 (정원 마감 또는 모집 종료)
    if (companion.isFull || companion.isClosed) {
      return _actionButtonWrapper(
        child: ElevatedButton(
          onPressed: null,
          style: AppButtonStyles.filledDisabled(),
          child: const Text(
            '마감',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );
    }

    // 4. 일반 사용자 - 참가하기
    return _actionButtonWrapper(
      child: OutlinedButton(
        onPressed: isJoining ? null : () => _showJoinDialog(context, ref, companion),
        style: AppButtonStyles.outlinePrimary(),
        child: isJoining
            ? _loadingIndicator()
            : const Text(
                '참가하기',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
              ),
      ),
    );
  }

  /// 다이얼로그 스타일 버튼
  ButtonStyle _dialogButtonStyle({Color? backgroundColor}) {
    return ElevatedButton.styleFrom(
      backgroundColor: backgroundColor ?? const Color(0xFF007AFF),
      foregroundColor: Colors.white,
      disabledBackgroundColor: Colors.grey[300],
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  /// 공통 버튼 레이아웃 래퍼
  Widget _actionButtonWrapper({required Widget child}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        width: double.infinity,
        height: 52,
        child: child,
      ),
    );
  }

  /// 버튼 내 로딩 표시기
  Widget _loadingIndicator() {
    return const SizedBox(
      width: 20,
      height: 20,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        color: Colors.white,
      ),
    );
  }

  // 참가 신청 다이얼로그 표시
  void _showJoinDialog(BuildContext context, WidgetRef ref, dynamic companion) async {
    // 실명인증 체크
    // final currentUser = ref.read(currentUserProvider);
    // if (currentUser == null || !currentUser.isVerified) {
    //   final shouldVerify = await IdentityVerificationDialog.show(context);
    //   if (shouldVerify == true && context.mounted) {
    //     // TODO: 실명인증 화면으로 이동
    //     ScaffoldMessenger.of(context).showSnackBar(
    //       const SnackBar(
    //         content: Text('실명인증 화면으로 이동합니다'),
    //         behavior: SnackBarBehavior.floating,
    //       ),
    //     );
    //   }
    //   return;
    // }

    showDialog(
      context: context,
      builder: (context) => JoinRequestDialog(
        profileImg: companion.profileImg,
        title: companion.title,
        hostNickname: companion.nickname ?? '호스트',
        currentParticipants: companion.currentParticipants,
        onJoin: (message) async {
          final success = await ref
              .read(companionDetailNotifierProvider(companionId).notifier)
              .joinCompanion(message);

          if (success && context.mounted) {
            Navigator.of(context).pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('참가 신청이 완료되었습니다')),
            );
          } else if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('참가 신청에 실패했습니다')),
            );
          }
        },
      ),
    );
  }

  /// 참가 취소 로직 핸들링
  Future<void> _handleCancel(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 아이콘
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.exit_to_app_rounded,
                  color: Colors.red,
                  size: 28,
                ),
              ),
              const SizedBox(height: 20),
              // 제목
              const Text(
                '참가 취소',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1A1A),
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 12),
              // 설명
              Text(
                '정말 참가를 취소하시겠습니까?\n취소 후에는 다시 신청해야 합니다.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey[600],
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              // 버튼들
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(false),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.grey[700],
                          side: BorderSide(color: Colors.grey[300]!),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          '아니오',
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
                        onPressed: () => Navigator.of(context).pop(true),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          '취소하기',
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

    if (confirmed == true && context.mounted) {
      final success = await ref
          .read(companionDetailNotifierProvider(companionId).notifier)
          .cancelJoin();

      if (success && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('참가가 취소되었습니다')),
        );
      }
    }
  }

  void _showMoreOptions(BuildContext context) {
    // TODO: 신고, 공유 등 기능 구현
  }

  /// 수정 화면으로 이동
  void _navigateToEditScreen(BuildContext context, dynamic companion) async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (context) => CompanionCreateScreen(
          editData: companion,
        ),
      ),
    );

    // 수정 완료 시 상세 화면 새로고침 (이미 provider에서 invalidate 처리됨)
  }

  /// 채팅방으로 이동
  Future<void> _navigateToChatRoom(BuildContext context, WidgetRef ref, String companionTitle) async {
    try {
      final dataSource = ref.read(chatDataSourceProvider);
      final room = await dataSource.getChatRoomByCompanionId(companionId);

      if (context.mounted) {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => ChatRoomScreen(
              roomId: room.id,
              companionTitle: companionTitle,
            ),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('채팅방을 불러올 수 없습니다: $e')),
        );
      }
    }
  }
}