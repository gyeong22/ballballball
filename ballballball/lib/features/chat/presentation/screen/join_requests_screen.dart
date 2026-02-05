import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../domain/entity/application_detail_entity.dart';
import '../../domain/entity/join_request_entity.dart';
import '../provider/join_requests_provider.dart';

/// 가입 요청 목록 화면
class JoinRequestsScreen extends ConsumerWidget {
  final int companionId;
  final String companionTitle;

  const JoinRequestsScreen({
    super.key,
    required this.companionId,
    required this.companionTitle,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(joinRequestsNotifierProvider(companionId));

    return Scaffold(
      backgroundColor: AppColorStyles.gray5,
      appBar: AppBar(
        backgroundColor: AppColorStyles.white,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          '가입 요청',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColorStyles.textPrimary,
          ),
        ),
        centerTitle: true,
      ),
      body: state.when(
        initial: () => const SizedBox.shrink(),
        loading: () => const Center(child: CircularProgressIndicator()),
        loaded: (requests, isProcessing, selectedDetail) => _buildRequestsList(
          context,
          ref,
          requests,
          isProcessing,
        ),
        error: (message) => _buildError(context, ref, message),
        empty: () => _buildEmpty(),
      ),
    );
  }

  /// 요청 목록
  Widget _buildRequestsList(
    BuildContext context,
    WidgetRef ref,
    List<JoinRequestEntity> requests,
    bool isProcessing,
  ) {
    return RefreshIndicator(
      onRefresh: () => ref
          .read(joinRequestsNotifierProvider(companionId).notifier)
          .refresh(),
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: requests.length,
        itemBuilder: (context, index) {
          final request = requests[index];
          return _buildRequestCard(context, ref, request, isProcessing);
        },
      ),
    );
  }

  /// 요청 카드
  Widget _buildRequestCard(
    BuildContext context,
    WidgetRef ref,
    JoinRequestEntity request,
    bool isProcessing,
  ) {
    return GestureDetector(
      onTap: isProcessing
          ? null
          : () => _showApplicationDetail(context, ref, request),
      // onTap: () {
      //   debugPrint('👉 tapped: ${request.applicationId}');
      //   _showApplicationDetail(context, ref, request);
      // },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColorStyles.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // 프로필 이미지 (기본)
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColorStyles.gray4,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.person,
                size: 24,
                color: AppColorStyles.gray2,
              ),
            ),
            const SizedBox(width: 12),

            // 닉네임 & 시간
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    request.userNickname ?? '닉네임 없음',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColorStyles.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    request.timeDisplay,
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColorStyles.gray3,
                    ),
                  ),
                ],
              ),
            ),

            // 화살표
            Icon(
              Icons.chevron_right,
              color: AppColorStyles.gray3,
            ),
          ],
        ),
      ),
    );
  }

  /// 가입요청 상세 보기 (다이얼로그)
  Future<void> _showApplicationDetail(
    BuildContext context,
    WidgetRef ref,
    JoinRequestEntity request,
  ) async {
    // 상세 정보 로드
    final detail = await ref
        .read(joinRequestsNotifierProvider(companionId).notifier)
        .getApplicationDetail(request.applicationId);

    if (detail == null) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('상세 정보를 불러올 수 없습니다'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
      return;
    }

    if (context.mounted) {
      _showDetailDialog(context, ref, detail);
    }
  }

  /// 상세 정보 다이얼로그
  void _showDetailDialog(
    BuildContext context,
    WidgetRef ref,
    ApplicationDetailEntity detail,
  ) {
    showDialog(
      barrierColor: Colors.black54,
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
              // 프로필 이미지
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: AppColorStyles.gray4,
                  shape: BoxShape.circle,
                ),
                child: detail.profileImage != null &&
                        detail.profileImage!.isNotEmpty
                    ? ClipOval(
                        child: Image.network(
                          detail.profileImage!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Icon(
                            Icons.person,
                            size: 36,
                            color: AppColorStyles.gray2,
                          ),
                        ),
                      )
                    : Icon(
                        Icons.person,
                        size: 36,
                        color: AppColorStyles.gray2,
                      ),
              ),
              const SizedBox(height: 16),

              // 닉네임
              Text(
                detail.nickname ?? '닉네임 없음',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColorStyles.textPrimary,
                ),
              ),
              const SizedBox(height: 8),

              // 나이대 & 성별
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColorStyles.gray5,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${detail.ageGroup ?? '미공개'} · ${detail.genderDisplay}',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColorStyles.gray1,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // 메시지
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColorStyles.gray5,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '신청 메시지',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColorStyles.gray3,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      detail.message,
                      style: TextStyle(
                        fontSize: 15,
                        color: AppColorStyles.gray1,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),

              // 신청 시간
              Text(
                detail.timeDisplay,
                style: TextStyle(
                  fontSize: 13,
                  color: AppColorStyles.gray3,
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
                        onPressed: () {
                          Navigator.pop(context);
                          _handleReject(context, ref, detail);
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColorStyles.gray1,
                          side: BorderSide(color: AppColorStyles.gray4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          '거절',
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
                          Navigator.pop(context);
                          _handleApprove(context, ref, detail);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColorStyles.primary100,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          '승인',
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
    ).then((_) {
      // 다이얼로그 닫힐 때 선택된 상세정보 초기화
      ref
          .read(joinRequestsNotifierProvider(companionId).notifier)
          .clearSelectedDetail();
    });
  }

  /// 빈 화면
  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.person_add_disabled_outlined,
            size: 64,
            color: AppColorStyles.gray3,
          ),
          const SizedBox(height: 16),
          Text(
            '새로운 가입 요청이 없습니다',
            style: TextStyle(
              fontSize: 16,
              color: AppColorStyles.gray2,
            ),
          ),
        ],
      ),
    );
  }

  /// 에러 화면
  Widget _buildError(BuildContext context, WidgetRef ref, String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.red),
          const SizedBox(height: 16),
          Text(message),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => ref
                .read(joinRequestsNotifierProvider(companionId).notifier)
                .refresh(),
            child: const Text('다시 시도'),
          ),
        ],
      ),
    );
  }

  /// 승인 처리
  void _handleApprove(
    BuildContext context,
    WidgetRef ref,
    ApplicationDetailEntity detail,
  ) async {
    final success = await ref
        .read(joinRequestsNotifierProvider(companionId).notifier)
        .approveRequest(detail.applicationId);

    if (success && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${detail.nickname ?? '사용자'}님의 가입을 승인했습니다'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColorStyles.success,
        ),
      );
    }
  }

  /// 거절 처리
  void _handleReject(
    BuildContext context,
    WidgetRef ref,
    ApplicationDetailEntity detail,
  ) async {
    // 거절 확인 다이얼로그
    final confirmed = await showDialog<bool>(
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
              const Text(
                '가입 요청 거절',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColorStyles.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '${detail.nickname ?? '사용자'}님의 가입 요청을\n거절하시겠습니까?',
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
                      height: 44,
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context, false),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColorStyles.gray1,
                          side: BorderSide(color: AppColorStyles.gray4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text('취소'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: SizedBox(
                      height: 44,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context, true),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColorStyles.warning,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text('거절'),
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
          .read(joinRequestsNotifierProvider(companionId).notifier)
          .rejectRequest(detail.applicationId);

      if (success && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('가입 요청을 거절했습니다'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }
}
