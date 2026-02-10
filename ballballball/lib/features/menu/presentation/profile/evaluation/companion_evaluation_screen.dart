import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../../menu/menu_provider.dart';
import 'companion_evaluation_provider.dart';
import 'companion_evaluation_state.dart';

/// 동행 평가 다이얼로그를 표시하는 헬퍼 함수
/// Navigator.push 대신 showDialog로 현재 화면 위에 오버레이로 표시
Future<void> showCompanionEvaluationDialog(
  BuildContext context, {
  required int companionId,
}) {
  return showDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withValues(alpha: 0.5),
    builder: (_) => CompanionEvaluationDialog(companionId: companionId),
  );
}

class CompanionEvaluationDialog extends ConsumerStatefulWidget {
  final int companionId;

  const CompanionEvaluationDialog({
    super.key,
    required this.companionId,
  });

  @override
  ConsumerState<CompanionEvaluationDialog> createState() =>
      _CompanionEvaluationDialogState();
}

class _CompanionEvaluationDialogState
    extends ConsumerState<CompanionEvaluationDialog> {
  int _currentIndex = 0;
  int _tempRating = 0;

  @override
  Widget build(BuildContext context) {
    final state =
        ref.watch(companionEvaluationNotifierProvider(widget.companionId));
    final members = state.allMembers;

    // 현재 멤버의 기존 평가가 있으면 반영
    if (members.isNotEmpty) {
      final currentMember = members[_currentIndex];
      final existingRating = state.ratingOf(currentMember.userId);
      if (existingRating != null && _tempRating == 0) {
        _tempRating = existingRating;
      }
    }

    return Center(
      child: Material(
        color: Colors.transparent,
        child: members.isEmpty
            ? const CircularProgressIndicator(color: AppColorStyles.primary100)
            : _buildCard(context, state, members),
      ),
    );
  }

  Widget _buildCard(
    BuildContext context,
    CompanionEvaluationState state,
    List<EvaluationMember> members,
  ) {
    final member = members[_currentIndex];
    final hasLeft = _currentIndex > 0;
    final hasRight = _currentIndex < members.length - 1;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 왼쪽 화살표
          _buildArrow(
            icon: Icons.chevron_left,
            visible: hasLeft,
            onTap: () => _goTo(_currentIndex - 1, state),
          ),
          const SizedBox(width: 8),
          // 카드 본체
          Flexible(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 320),
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: AppColorStyles.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // 아바타
                        _buildAvatar(member),
                        const SizedBox(height: 12),
                        // 질문 텍스트
                        Text(
                          '${member.nickname} 님은 어떠셨나요?',
                          style: PretendardTextStyle.bold(
                            fontSize: 16,
                            color: AppColorStyles.black,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        // 별점
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(5, (index) {
                            final starIndex = index + 1;
                            return GestureDetector(
                              onTap: () =>
                                  setState(() => _tempRating = starIndex),
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 4),
                                child: Icon(
                                  starIndex <= _tempRating
                                      ? Icons.star_rounded
                                      : Icons.star_border_rounded,
                                  size: 40,
                                  color: starIndex <= _tempRating
                                      ? const Color(0xFFFFAD30)
                                      : AppColorStyles.gray3,
                                ),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 24),
                        // Send 버튼
                        SizedBox(
                          width: 140,
                          height: 44,
                          child: ElevatedButton(
                            onPressed:
                                _tempRating > 0 ? () => _onSend(state) : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFFAD30),
                              disabledBackgroundColor: AppColorStyles.gray4,
                              foregroundColor: AppColorStyles.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 0,
                            ),
                            child: Text(
                              'Send',
                              style: PretendardTextStyle.bold(
                                fontSize: 16,
                                color: _tempRating > 0
                                    ? AppColorStyles.white
                                    : AppColorStyles.gray3,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        // 페이지 인디케이터
                        Text(
                          '${_currentIndex + 1} / ${state.allMembers.length}',
                          style: PretendardTextStyle.medium(
                            fontSize: 13,
                            color: AppColorStyles.gray2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // X 닫기 버튼
                  Positioned(
                    top: 8,
                    right: 8,
                    child: IconButton(
                      icon: const Icon(Icons.close, size: 22),
                      color: AppColorStyles.gray2,
                      onPressed: () => _onClose(context, state),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          // 오른쪽 화살표
          _buildArrow(
            icon: Icons.chevron_right,
            visible: hasRight,
            onTap: () => _goTo(_currentIndex + 1, state),
          ),
        ],
      ),
    );
  }

  Widget _buildArrow({
    required IconData icon,
    required bool visible,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: 36,
      height: 36,
      child: visible
          ? GestureDetector(
              onTap: onTap,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColorStyles.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(icon, size: 24, color: AppColorStyles.gray1),
              ),
            )
          : const SizedBox.shrink(),
    );
  }

  Widget _buildAvatar(EvaluationMember member) {
    if (member.profileImageUrl != null &&
        member.profileImageUrl!.isNotEmpty) {
      return ClipOval(
        child: Container(
          width: 56,
          height: 56,
          color: AppColorStyles.gray4,
          child: Image.network(
            member.profileImageUrl!,
            width: 56,
            height: 56,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const Icon(
              Icons.person,
              size: 30,
              color: AppColorStyles.gray2,
            ),
          ),
        ),
      );
    }
    return CircleAvatar(
      radius: 28,
      backgroundColor: AppColorStyles.gray4,
      child: const Icon(
        Icons.person,
        size: 30,
        color: AppColorStyles.gray2,
      ),
    );
  }

  void _goTo(int newIndex, CompanionEvaluationState state) {
    final members = state.allMembers;
    if (newIndex < 0 || newIndex >= members.length) return;

    setState(() {
      _currentIndex = newIndex;
      final existingRating = state.ratingOf(members[newIndex].userId);
      _tempRating = existingRating ?? 0;
    });
  }

  void _onSend(CompanionEvaluationState state) {
    final members = state.allMembers;
    final member = members[_currentIndex];

    // 평가 저장
    ref
        .read(companionEvaluationNotifierProvider(widget.companionId).notifier)
        .rateMember(member.userId, _tempRating);

    // 다음 멤버로 이동 또는 마지막이면 제출 시도
    if (_currentIndex < members.length - 1) {
      _goTo(_currentIndex + 1, state);
    } else {
      _trySubmitAll();
    }
  }

  Future<void> _trySubmitAll() async {
    final notifier = ref
        .read(companionEvaluationNotifierProvider(widget.companionId).notifier);
    final state =
        ref.read(companionEvaluationNotifierProvider(widget.companionId));

    if (!state.isAllRated) {
      final unratedIndex = state.allMembers
          .indexWhere((m) => !state.ratings.containsKey(m.userId));
      if (unratedIndex >= 0) {
        _goTo(unratedIndex, state);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('아직 평가하지 않은 멤버가 있습니다.')),
        );
      }
      return;
    }

    final success = await notifier.submitEvaluations();
    if (!mounted) return;

    if (success) {
      await _showCompletionDialog();
      if (mounted) {
        ref.read(menuNotifierProvider.notifier).refresh();
        Navigator.of(context).pop(); // 다이얼로그 닫기
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('평가 제출에 실패했습니다. 다시 시도해주세요.')),
      );
    }
  }

  void _onClose(BuildContext context, CompanionEvaluationState state) {
    if (state.ratings.isNotEmpty) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          backgroundColor: Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          content: Text(
            '평가를 종료하시겠습니까?\n저장하지 않은 평가는 사라집니다.',
            textAlign: TextAlign.center,
            style: PretendardTextStyle.medium(
              fontSize: 15,
              color: AppColorStyles.black,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                '취소',
                style: PretendardTextStyle.medium(
                  fontSize: 14,
                  color: AppColorStyles.gray2,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // 확인 다이얼로그 닫기
                Navigator.of(context).pop(); // 평가 다이얼로그 닫기
              },
              child: Text(
                '종료',
                style: PretendardTextStyle.medium(
                  fontSize: 14,
                  color: AppColorStyles.primary100,
                ),
              ),
            ),
          ],
        ),
      );
    } else {
      Navigator.of(context).pop(); // 평가 다이얼로그 닫기
    }
  }

  Future<void> _showCompletionDialog() {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Text(
          '동행평가가 완료되었습니다.',
          textAlign: TextAlign.center,
          style: PretendardTextStyle.medium(
            fontSize: 16,
            color: AppColorStyles.black,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              '확인',
              style: PretendardTextStyle.medium(
                fontSize: 14,
                color: AppColorStyles.primary100,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
