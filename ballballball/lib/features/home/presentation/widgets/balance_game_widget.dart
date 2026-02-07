import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../domain/entity/balance_game_entity.dart';
import '../provider/balance_game_provider.dart';
import '../screen/balance_game_detail_screen.dart';
import '../screen/balance_game_list_screen.dart';

/// 밸런스 게임 위젯 (홈 화면용)
class BalanceGameWidget extends ConsumerWidget {
  const BalanceGameWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(balanceGameNotifierProvider);

    return state.when(
      initial: () => const BalanceGameLoading(),
      loading: () => const BalanceGameLoading(),
      loaded: (game, selectedChoice) => BalanceGameCard(
        game: game,
        selectedChoice: selectedChoice,
        onSelectA: () {
          ref.read(balanceGameNotifierProvider.notifier).selectChoice('A');
        },
        onSelectB: () {
          ref.read(balanceGameNotifierProvider.notifier).selectChoice('B');
        },
        onVote: () async {
          final choice = selectedChoice ?? game.myChoice;
          if (choice == null) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('선택지를 선택해주세요')),
            );
            return;
          }

          // 이미 투표한 경우 바로 상세 페이지로 이동
          if (game.hasVoted) {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => BalanceGameDetailScreen(
                  postId: game.postId,
                  myChoice: choice,
                ),
              ),
            );
            return;
          }

          // 투표 후 상세 페이지로 이동
          final success = await ref
              .read(balanceGameNotifierProvider.notifier)
              .submitVote();
          if (!context.mounted) return;
          if (success) {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => BalanceGameDetailScreen(
                  postId: game.postId,
                  myChoice: choice,
                ),
              ),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('만료된 게임입니다.')),
            );
          }
        },
        onViewAllTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const BalanceGameListScreen(),
            ),
          );
        },
      ),
      error: (message) => BalanceGameError(
        onRetry: () {
          ref.read(balanceGameNotifierProvider.notifier).refresh();
        },
      ),
      empty: () => const SizedBox.shrink(),
    );
  }
}

/// 밸런스 게임 카드
class BalanceGameCard extends StatelessWidget {
  final BalanceGameEntity game;
  final String? selectedChoice;
  final VoidCallback onSelectA;
  final VoidCallback onSelectB;
  final VoidCallback onVote;
  final VoidCallback? onViewAllTap;

  const BalanceGameCard({
    super.key,
    required this.game,
    required this.selectedChoice,
    required this.onSelectA,
    required this.onSelectB,
    required this.onVote,
    this.onViewAllTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 헤더
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '오늘의 밸런스 게임',
                style: PretendardTextStyle.bold(
                  fontSize: 18,
                  color: AppColorStyles.black,
                ),
              ),
              if (onViewAllTap != null)
                GestureDetector(
                  onTap: onViewAllTap,
                  child: Text(
                    '전체보기',
                    style: PretendardTextStyle.medium(
                      fontSize: 14,
                      color: AppColorStyles.gray2,
                    ),
                  ),
                ),
            ],
          ),
        ),
        // 카드
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColorStyles.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: AppColorStyles.black.withValues(alpha: 0.08),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              // 질문
              Text(
                game.question,
                style: PretendardTextStyle.semiBold(
                  fontSize: 18,
                  color: AppColorStyles.black,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              // 선택지 (IntrinsicHeight로 두 선택지 높이 동기화)
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: _OptionButton(
                        label: 'A',
                        text: game.optionA,
                        isSelected: selectedChoice == 'A',
                        onTap: onSelectA,
                        color: AppColorStyles.primary100,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _OptionButton(
                        label: 'B',
                        text: game.optionB,
                        isSelected: selectedChoice == 'B',
                        onTap: onSelectB,
                        color: AppColorStyles.secondaryOrange100,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // 투표하기 버튼
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: onVote,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedChoice != null
                        ? AppColorStyles.primary100
                        : AppColorStyles.gray3,
                    foregroundColor: AppColorStyles.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    game.hasVoted ? '결과 보기' : '투표하기',
                    style: PretendardTextStyle.semiBold(
                      fontSize: 16,
                      color: AppColorStyles.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// 선택지 버튼
class _OptionButton extends StatelessWidget {
  final String label;
  final String text;
  final bool isSelected;
  final VoidCallback onTap;
  final Color color;

  const _OptionButton({
    required this.label,
    required this.text,
    required this.isSelected,
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        decoration: BoxDecoration(
          color: isSelected ? color.withValues(alpha: 0.1) : AppColorStyles.gray5,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? color : AppColorStyles.gray4,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 라벨
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: isSelected ? color : AppColorStyles.gray3,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  label,
                  style: PretendardTextStyle.bold(
                    fontSize: 14,
                    color: AppColorStyles.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            // 텍스트
            Text(
              text,
              style: PretendardTextStyle.medium(
                fontSize: 14,
                color: isSelected ? color : AppColorStyles.gray1,
                height: 1.3,
              ),
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

/// 밸런스 게임 로딩 위젯
class BalanceGameLoading extends StatelessWidget {
  const BalanceGameLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(
            '오늘의 밸런스 게임',
            style: PretendardTextStyle.bold(
              fontSize: 18,
              color: AppColorStyles.black,
            ),
          ),
        ),
        Container(
          width: double.infinity,
          height: 200,
          decoration: BoxDecoration(
            color: AppColorStyles.gray4,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Center(
            child: CircularProgressIndicator(
              color: AppColorStyles.primary100,
            ),
          ),
        ),
      ],
    );
  }
}

/// 밸런스 게임 에러 위젯
class BalanceGameError extends StatelessWidget {
  final VoidCallback? onRetry;

  const BalanceGameError({
    super.key,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(
            '오늘의 밸런스 게임',
            style: PretendardTextStyle.bold(
              fontSize: 18,
              color: AppColorStyles.black,
            ),
          ),
        ),
        Container(
          width: double.infinity,
          height: 200,
          decoration: BoxDecoration(
            color: AppColorStyles.gray4,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 40,
                  color: AppColorStyles.gray2,
                ),
                const SizedBox(height: 12),
                Text(
                  '밸런스 게임을 불러올 수 없습니다',
                  style: PretendardTextStyle.medium(
                    fontSize: 14,
                    color: AppColorStyles.gray2,
                  ),
                ),
                if (onRetry != null) ...[
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: onRetry,
                    child: Text(
                      '다시 시도',
                      style: PretendardTextStyle.medium(
                        fontSize: 14,
                        color: AppColorStyles.primary100,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
