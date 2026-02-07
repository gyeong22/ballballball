import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../domain/entity/balance_game_entity.dart';
import '../provider/balance_game_provider.dart';
import 'balance_game_detail_screen.dart';

/// 밸런스 게임 목록 화면
class BalanceGameListScreen extends ConsumerWidget {
  const BalanceGameListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(balanceGameListNotifierProvider);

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
          '밸런스 게임',
          style: PretendardTextStyle.semiBold(
            fontSize: 18,
            color: AppColorStyles.black,
          ),
        ),
        centerTitle: true,
      ),
      body: state.when(
        initial: () => const SizedBox.shrink(),
        loading: () => const Center(
          child: CircularProgressIndicator(
            color: AppColorStyles.primary100,
          ),
        ),
        loaded: (games) {
          // 활성 게임이 위, 만료 게임이 아래
          final sortedGames = List<BalanceGameEntity>.from(games)
            ..sort((a, b) {
              if (a.isExpired == b.isExpired) return 0;
              return a.isExpired ? 1 : -1;
            });
          return RefreshIndicator(
            onRefresh: () async {
              await ref.read(balanceGameListNotifierProvider.notifier).refresh();
            },
            color: AppColorStyles.primary100,
            child: ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: sortedGames.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final game = sortedGames[index];
                return _BalanceGameListItem(
                  game: game,
                  onTap: () => _onGameTap(context, game),
                );
              },
            ),
          );
        },
        error: (message) => _buildErrorWidget(context, ref, message),
        empty: () => _buildEmptyWidget(),
      ),
    );
  }

  void _onGameTap(BuildContext context, BalanceGameEntity game) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => BalanceGameDetailScreen(
          postId: game.postId,
          myChoice: game.myChoice,
        ),
      ),
    );
  }

  Widget _buildErrorWidget(BuildContext context, WidgetRef ref, String message) {
    return Center(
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
            '밸런스 게임을 불러올 수 없습니다',
            style: PretendardTextStyle.medium(
              fontSize: 16,
              color: AppColorStyles.gray2,
            ),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () {
              ref.read(balanceGameListNotifierProvider.notifier).refresh();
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
    );
  }

  Widget _buildEmptyWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.balance_outlined,
            size: 48,
            color: AppColorStyles.gray2,
          ),
          const SizedBox(height: 16),
          Text(
            '밸런스 게임이 없습니다',
            style: PretendardTextStyle.medium(
              fontSize: 16,
              color: AppColorStyles.gray2,
            ),
          ),
        ],
      ),
    );
  }
}

/// 밸런스 게임 목록 아이템 위젯
class _BalanceGameListItem extends StatelessWidget {
  final BalanceGameEntity game;
  final VoidCallback onTap;

  const _BalanceGameListItem({
    required this.game,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final expired = game.isExpired;

    return GestureDetector(
      onTap: onTap,
      child: Opacity(
        opacity: expired ? 0.6 : 1.0,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColorStyles.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColorStyles.black.withValues(alpha: 0.08),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 질문 + 만료 뱃지
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      game.question,
                      style: PretendardTextStyle.semiBold(
                        fontSize: 16,
                        color: AppColorStyles.black,
                        height: 1.4,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (expired) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColorStyles.gray2.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '만료',
                        style: PretendardTextStyle.medium(
                          fontSize: 11,
                          color: AppColorStyles.gray1,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 12),
              // 선택지
              Row(
                children: [
                  Expanded(
                    child: _OptionChip(
                      label: 'A',
                      text: game.optionA,
                      color: AppColorStyles.primary100,
                      isSelected: game.myChoice == 'A',
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'VS',
                    style: PretendardTextStyle.bold(
                      fontSize: 12,
                      color: AppColorStyles.gray2,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _OptionChip(
                      label: 'B',
                      text: game.optionB,
                      color: AppColorStyles.secondaryOrange100,
                      isSelected: game.myChoice == 'B',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // 투표 현황
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '총 ${game.totalCount}명 참여',
                    style: PretendardTextStyle.regular(
                      fontSize: 12,
                      color: AppColorStyles.gray2,
                    ),
                  ),
                  if (expired)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColorStyles.gray2.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '결과 보기',
                        style: PretendardTextStyle.medium(
                          fontSize: 11,
                          color: AppColorStyles.gray1,
                        ),
                      ),
                    )
                  else if (game.hasVoted)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColorStyles.primary100.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '투표완료',
                        style: PretendardTextStyle.medium(
                          fontSize: 11,
                          color: AppColorStyles.primary100,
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

/// 선택지 칩 위젯
class _OptionChip extends StatelessWidget {
  final String label;
  final String text;
  final Color color;
  final bool isSelected;

  const _OptionChip({
    required this.label,
    required this.text,
    required this.color,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? color.withValues(alpha: 0.1) : AppColorStyles.gray5,
        borderRadius: BorderRadius.circular(8),
        border: isSelected
            ? Border.all(color: color, width: 1.5)
            : null,
      ),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: isSelected ? color : AppColorStyles.gray3,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                label,
                style: PretendardTextStyle.bold(
                  fontSize: 10,
                  color: AppColorStyles.white,
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: PretendardTextStyle.medium(
                fontSize: 12,
                color: isSelected ? color : AppColorStyles.gray1,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
