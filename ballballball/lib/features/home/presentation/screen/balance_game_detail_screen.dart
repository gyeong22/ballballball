import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../domain/entity/balance_game_entity.dart';
import '../provider/balance_game_provider.dart';

/// 밸런스 게임 상세 화면
class BalanceGameDetailScreen extends ConsumerWidget {
  final int postId;
  final String? myChoice;

  const BalanceGameDetailScreen({
    super.key,
    required this.postId,
    this.myChoice,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(balanceGameDetailNotifierProvider(postId));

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
        loaded: (game, comments) => SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // 질문과 내 선택
              _QuestionSection(
                game: game,
                myChoice: myChoice,
              ),
              const SizedBox(height: 32),
              // 투표 결과 막대바
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: _VoteResultBar(game: game),
              ),
              const SizedBox(height: 32),
              // 댓글 섹션
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: _CommentSection(comments: comments),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
        error: (message) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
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
                      .read(balanceGameDetailNotifierProvider(postId).notifier)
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
          // 질문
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
            // 내 선택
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
          // 총 참여자 수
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
          // A 결과
          _ResultItem(
            label: 'A',
            text: game.optionA,
            count: game.countA,
            percent: game.percentA,
            color: AppColorStyles.primary100,
            totalCount: game.totalCount,
          ),
          const SizedBox(height: 16),
          // B 결과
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
        // 라벨과 텍스트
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
        // 프로그레스 바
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
class _CommentSection extends StatelessWidget {
  final List<BalanceGameCommentEntity> comments;

  const _CommentSection({required this.comments});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 헤더
        Text(
          '의견 나누기 (${comments.length}건)',
          style: PretendardTextStyle.semiBold(
            fontSize: 16,
            color: AppColorStyles.black,
          ),
        ),
        const SizedBox(height: 16),
        // 댓글 목록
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
              return _CommentItem(comment: comments[index]);
            },
          ),
      ],
    );
  }
}

/// 댓글 아이템
class _CommentItem extends StatelessWidget {
  final BalanceGameCommentEntity comment;

  const _CommentItem({required this.comment});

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

  @override
  Widget build(BuildContext context) {
    final choiceColor = comment.choice == 'A'
        ? AppColorStyles.primary100
        : AppColorStyles.secondaryOrange100;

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
          // 프로필 및 선택지
          Row(
            children: [
              // 프로필 이미지
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColorStyles.gray4,
                  shape: BoxShape.circle,
                ),
                child: comment.profileImage != null
                    ? ClipOval(
                        child: Image.network(
                          comment.profileImage!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => const Icon(
                            Icons.person,
                            color: AppColorStyles.gray2,
                            size: 20,
                          ),
                        ),
                      )
                    : const Icon(
                        Icons.person,
                        color: AppColorStyles.gray2,
                        size: 20,
                      ),
              ),
              const SizedBox(width: 10),
              // 닉네임과 시간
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
              // 선택지 배지
              if (comment.choice != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: choiceColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: choiceColor,
                      width: 1,
                    ),
                  ),
                  child: Text(
                    comment.choice!,
                    style: PretendardTextStyle.semiBold(
                      fontSize: 12,
                      color: choiceColor,
                    ),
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
        ],
      ),
    );
  }
}
