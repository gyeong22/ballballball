import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/auth/auth_provider.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../community/presentation/widgets/community_user_avatar.dart';
import '../../domain/entity/balance_game_entity.dart';
import '../provider/balance_game_provider.dart';

/// 밸런스 게임 상세 화면
class BalanceGameDetailScreen extends ConsumerStatefulWidget {
  final int postId;
  final String? myChoice;

  const BalanceGameDetailScreen({
    super.key,
    required this.postId,
    this.myChoice,
  });

  @override
  ConsumerState<BalanceGameDetailScreen> createState() =>
      _BalanceGameDetailScreenState();
}

class _BalanceGameDetailScreenState
    extends ConsumerState<BalanceGameDetailScreen> {
  final _commentController = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _commentController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _submitComment() async {
    final text = _commentController.text.trim();
    if (text.isEmpty) return;

    final success = await ref
        .read(balanceGameDetailNotifierProvider(widget.postId).notifier)
        .createComment(text);

    if (success && mounted) {
      _commentController.clear();
      _focusNode.unfocus();
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('댓글 작성에 실패했습니다')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(balanceGameDetailNotifierProvider(widget.postId));

    return Scaffold(
      backgroundColor: AppColorStyles.white,
      appBar: AppBar(
        backgroundColor: AppColorStyles.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColorStyles.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          '밸런스 게임 결과',
          style: PretendardTextStyle.semiBold(
            fontSize: 18,
            color: AppColorStyles.black,
          ),
        ),
        centerTitle: true,
      ),
      body: state.when(
        initial: () => const Center(
          child: CircularProgressIndicator(color: AppColorStyles.primary100),
        ),
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColorStyles.primary100),
        ),
        loaded: (game, comments, isSubmitting) => Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    _QuestionSection(
                      game: game,
                      myChoice: widget.myChoice,
                    ),
                    const SizedBox(height: 32),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: _VoteResultBar(game: game),
                    ),
                    const SizedBox(height: 32),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: _CommentSection(
                        postId: widget.postId,
                        comments: comments,
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            // 댓글 입력 바
            _CommentInputBar(
              controller: _commentController,
              focusNode: _focusNode,
              isSubmitting: isSubmitting,
              onSubmit: _submitComment,
            ),
          ],
        ),
        error: (message) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 48,
                color: AppColorStyles.gray2,
              ),
              const SizedBox(height: 16),
              Text(
                '결과를 불러올 수 없습니다',
                style: PretendardTextStyle.medium(
                  fontSize: 16,
                  color: AppColorStyles.gray2,
                ),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () {
                  ref
                      .read(balanceGameDetailNotifierProvider(widget.postId)
                          .notifier)
                      .refresh();
                },
                child: Text(
                  '다시 시도',
                  style: PretendardTextStyle.medium(
                    fontSize: 14,
                    color: AppColorStyles.primary100,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 댓글 입력 바
class _CommentInputBar extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool isSubmitting;
  final VoidCallback onSubmit;

  const _CommentInputBar({
    required this.controller,
    required this.focusNode,
    required this.isSubmitting,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 8,
        top: 8,
        bottom: MediaQuery.of(context).padding.bottom + 8,
      ),
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        border: Border(
          top: BorderSide(color: AppColorStyles.gray4, width: 1),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColorStyles.gray5,
                borderRadius: BorderRadius.circular(24),
              ),
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                decoration: InputDecoration(
                  hintText: '의견을 남겨보세요',
                  hintStyle: PretendardTextStyle.regular(
                    fontSize: 14,
                    color: AppColorStyles.gray3,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                ),
                style: PretendardTextStyle.regular(
                  fontSize: 14,
                  color: AppColorStyles.black,
                ),
                maxLines: 1,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => onSubmit(),
              ),
            ),
          ),
          const SizedBox(width: 4),
          IconButton(
            onPressed: isSubmitting ? null : onSubmit,
            icon: isSubmitting
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColorStyles.primary100,
                    ),
                  )
                : const Icon(
                    Icons.send_rounded,
                    color: AppColorStyles.primary100,
                  ),
          ),
        ],
      ),
    );
  }
}

/// 질문 섹션
class _QuestionSection extends StatelessWidget {
  final BalanceGameEntity game;
  final String? myChoice;

  const _QuestionSection({
    required this.game,
    this.myChoice,
  });

  @override
  Widget build(BuildContext context) {
    final hasChoice = myChoice != null && myChoice!.isNotEmpty;
    final myOptionText = myChoice == 'A' ? game.optionA : game.optionB;
    final myColor = myChoice == 'A'
        ? AppColorStyles.primary100
        : AppColorStyles.secondaryOrange100;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            game.question,
            style: PretendardTextStyle.bold(
              fontSize: 22,
              color: AppColorStyles.black,
              height: 1.4,
            ),
          ),
          if (hasChoice) ...[
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: myColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: myColor,
                  width: 2,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: myColor,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        myChoice!,
                        style: PretendardTextStyle.bold(
                          fontSize: 18,
                          color: AppColorStyles.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '나의 선택',
                          style: PretendardTextStyle.medium(
                            fontSize: 12,
                            color: myColor,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          myOptionText,
                          style: PretendardTextStyle.semiBold(
                            fontSize: 16,
                            color: AppColorStyles.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.check_circle,
                    color: myColor,
                    size: 24,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// 투표 결과 막대바
class _VoteResultBar extends StatelessWidget {
  final BalanceGameEntity game;

  const _VoteResultBar({required this.game});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColorStyles.gray5,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '투표 현황',
                style: PretendardTextStyle.semiBold(
                  fontSize: 16,
                  color: AppColorStyles.black,
                ),
              ),
              Text(
                '총 ${game.totalCount}명 참여',
                style: PretendardTextStyle.medium(
                  fontSize: 14,
                  color: AppColorStyles.gray2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _ResultItem(
            label: 'A',
            text: game.optionA,
            count: game.countA,
            percent: game.percentA,
            color: AppColorStyles.primary100,
            totalCount: game.totalCount,
          ),
          const SizedBox(height: 16),
          _ResultItem(
            label: 'B',
            text: game.optionB,
            count: game.countB,
            percent: game.percentB,
            color: AppColorStyles.secondaryOrange100,
            totalCount: game.totalCount,
          ),
        ],
      ),
    );
  }
}

/// 결과 아이템
class _ResultItem extends StatelessWidget {
  final String label;
  final String text;
  final int count;
  final double percent;
  final Color color;
  final int totalCount;

  const _ResultItem({
    required this.label,
    required this.text,
    required this.count,
    required this.percent,
    required this.color,
    required this.totalCount,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  label,
                  style: PretendardTextStyle.bold(
                    fontSize: 12,
                    color: AppColorStyles.white,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: PretendardTextStyle.medium(
                  fontSize: 14,
                  color: AppColorStyles.black,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Text(
              '$count명 (${percent.toStringAsFixed(1)}%)',
              style: PretendardTextStyle.semiBold(
                fontSize: 14,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: totalCount > 0 ? count / totalCount : 0.5,
            backgroundColor: AppColorStyles.gray4,
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 12,
          ),
        ),
      ],
    );
  }
}

/// 댓글 섹션
class _CommentSection extends ConsumerWidget {
  final int postId;
  final List<BalanceGameCommentEntity> comments;

  const _CommentSection({required this.postId, required this.comments});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authNotifierProvider);
    final currentUserId = authState.valueOrNull?.userId;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '의견 나누기 (${comments.length}건)',
          style: PretendardTextStyle.semiBold(
            fontSize: 16,
            color: AppColorStyles.black,
          ),
        ),
        const SizedBox(height: 16),
        if (comments.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColorStyles.gray5,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                '아직 댓글이 없습니다.\n첫 번째 의견을 남겨보세요!',
                style: PretendardTextStyle.medium(
                  fontSize: 14,
                  color: AppColorStyles.gray2,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: comments.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final comment = comments[index];
              final isMine = currentUserId != null &&
                  currentUserId == comment.userId;
              return _CommentItem(
                postId: postId,
                comment: comment,
                isMine: isMine,
              );
            },
          ),
      ],
    );
  }
}

/// 댓글 아이템
class _CommentItem extends ConsumerWidget {
  final int postId;
  final BalanceGameCommentEntity comment;
  final bool isMine;

  const _CommentItem({
    required this.postId,
    required this.comment,
    required this.isMine,
  });

  String _formatTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 1) {
      return '방금 전';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}분 전';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}시간 전';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}일 전';
    } else {
      return '${dateTime.month}/${dateTime.day}';
    }
  }

  void _showDeleteDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          '댓글 삭제',
          style: PretendardTextStyle.semiBold(
            fontSize: 18,
            color: AppColorStyles.black,
          ),
        ),
        content: Text(
          '이 댓글을 삭제하시겠습니까?',
          style: PretendardTextStyle.regular(
            fontSize: 14,
            color: AppColorStyles.gray1,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(
              '취소',
              style: PretendardTextStyle.medium(
                fontSize: 14,
                color: AppColorStyles.gray2,
              ),
            ),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(ctx).pop();
              final success = await ref
                  .read(balanceGameDetailNotifierProvider(postId).notifier)
                  .deleteComment(comment.id);

              if (!success && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('댓글 삭제에 실패했습니다')),
                );
              }
            },
            child: Text(
              '삭제',
              style: PretendardTextStyle.medium(
                fontSize: 14,
                color: Colors.red,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColorStyles.gray4,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 프로필 헤더
          Row(
            children: [
              CommunityUserAvatar(
                imageUrl: comment.profileImageKey,
                radius: 18,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      comment.nickname,
                      style: PretendardTextStyle.semiBold(
                        fontSize: 14,
                        color: AppColorStyles.black,
                      ),
                    ),
                    Text(
                      _formatTime(comment.createdAt),
                      style: PretendardTextStyle.regular(
                        fontSize: 12,
                        color: AppColorStyles.gray2,
                      ),
                    ),
                  ],
                ),
              ),
              if (isMine)
                GestureDetector(
                  onTap: () => _showDeleteDialog(context, ref),
                  child: const Icon(
                    Icons.more_vert,
                    color: AppColorStyles.gray2,
                    size: 20,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          // 댓글 내용
          Text(
            comment.content,
            style: PretendardTextStyle.regular(
              fontSize: 14,
              color: AppColorStyles.gray1,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 8),
          // 좋아요 버튼
          GestureDetector(
            onTap: () {
              ref
                  .read(balanceGameDetailNotifierProvider(postId).notifier)
                  .toggleCommentLike(comment.id);
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  comment.isLiked
                      ? Icons.favorite
                      : Icons.favorite_border,
                  size: 16,
                  color: comment.isLiked
                      ? Colors.red
                      : AppColorStyles.gray3,
                ),
                const SizedBox(width: 4),
                Text(
                  '${comment.likeCount}',
                  style: PretendardTextStyle.medium(
                    fontSize: 12,
                    color: comment.isLiked
                        ? Colors.red
                        : AppColorStyles.gray3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
