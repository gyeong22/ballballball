import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../companion/presentation/detail/screen/companion_detail_screen.dart';
import '../menu/menu_provider.dart';
import '../menu/menu_screen.dart';
import 'evaluation/companion_evaluation_screen.dart';
import 'my_profile_provider.dart';
import 'profile_edit_screen.dart';
import 'widgets/companion_history_section.dart';
import 'widgets/companion_temperature_widget.dart';
import 'widgets/profile_card_with_edit_widget.dart';
import 'widgets/profile_section_card.dart';
import 'widgets/profile_stats_widget.dart';

/// 내가 보는 프로필 화면
class MyProfileScreen extends ConsumerWidget {
  const MyProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final menuState = ref.watch(menuNotifierProvider);

    return Scaffold(
      backgroundColor: AppColorStyles.white,
      appBar: AppBar(
        backgroundColor: AppColorStyles.white,
        forceMaterialTransparency: true,
        automaticallyImplyLeading: false,
        title: Text(
          '프로필',
          style: PretendardTextStyle.bold(
            fontSize: 20,
            color: AppColorStyles.black,
          ),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, color: AppColorStyles.black),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const MenuScreen()),
            ),
          ),
        ],
      ),
      body: menuState.when(
        initial: () => const SizedBox.shrink(),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (message) => Center(child: Text('오류: $message')),
        loaded: (user) {
          final canEdit = user.canEdit ?? true;

          return SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ProfileCardWithEditWidget(
                    profileImageUrl: user.profileImageUrl,
                    nickname: user.displayNickname,
                    email: user.email,
                    description: user.comment,
                    showDescriptionPlaceholder: true,
                    onEdit: canEdit
                        ? () => _onEditProfile(context, ref, user)
                        : null,
                  ),
                ),
                const SizedBox(height: 16),
                ProfileSectionCard(
                  child: CompanionTemperatureWidget(
                    temperature: user.displayTemperature,
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ProfileStatsWidget(
                    favoriteTeam: user.favoriteTeam,
                    gameCount: user.gameCount ?? 0,
                  ),
                ),
                const SizedBox(height: 16),
                CompanionHistorySection(
                  totalCount: user.companionCount ?? 0,
                  onTap: (id, isClosed) =>
                      _onCompanionTap(context, ref, id, isClosed),
                ),
                const SizedBox(height: 100),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _onEditProfile(
      BuildContext context, WidgetRef ref, dynamic user) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProfileEditScreen(
          profileImageUrl: user.profileImageUrl,
          initialNickname: user.displayNickname,
          initialComment: user.comment,
        ),
      ),
    );
    if (context.mounted) {
      ref.read(menuNotifierProvider.notifier).refresh();
    }
  }

  Future<void> _onCompanionTap(
    BuildContext context,
    WidgetRef ref,
    int id,
    bool isClosed,
  ) async {
    if (!isClosed) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => CompanionDetailScreen(companionId: id)),
      );
      return;
    }

    final hasReviewed = await ref.read(hasCompanionReviewProvider(id).future);
    if (!context.mounted) return;

    if (hasReviewed) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => CompanionDetailScreen(companionId: id)),
      );
    } else {
      _showEvaluationDialog(context, id);
    }
  }

  void _showEvaluationDialog(BuildContext context, int companionId) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColorStyles.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          '동행 종료',
          style: PretendardTextStyle.bold(
            fontSize: 18,
            color: AppColorStyles.black,
          ),
        ),
        content: Text(
          '동행이 종료되었습니다.\n동행평가를 진행하시겠습니까?',
          style: PretendardTextStyle.medium(
            fontSize: 15,
            color: AppColorStyles.black,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              '아니오',
              style: PretendardTextStyle.medium(
                fontSize: 14,
                color: AppColorStyles.gray2,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      CompanionEvaluationScreen(companionId: companionId),
                ),
              );
            },
            child: Text(
              '네',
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
