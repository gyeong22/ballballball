import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../../../../../shared/widgets/app_bar/custom_app_bar.dart';
import '../../../../dutchpay/widgets/dutchpay_back_button.dart';
import '../../menu/menu_provider.dart';
import 'companion_evaluation_provider.dart';
import 'companion_evaluation_state.dart';
import 'star_rating_dialog.dart';
import 'widgets/evaluation_member_list.dart';

class CompanionEvaluationScreen extends ConsumerWidget {
  final int companionId;

  const CompanionEvaluationScreen({
    super.key,
    required this.companionId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(companionEvaluationNotifierProvider(companionId));

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: CustomAppBar(
        leading: const DutchpayBackButton(),
        titleWidget: Text(
          '동행 평가',
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColorStyles.textPrimary,
          ),
        ),
      ),
      body: Column(
        children: [
          const _EvaluationHeader(),
          Expanded(
            child: EvaluationMemberList(
              state: state,
              onMemberTap: (member, rating) =>
                  _onMemberTap(context, ref, member, rating),
              onSubmit: () => _onSubmit(context, ref),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _onMemberTap(
    BuildContext context,
    WidgetRef ref,
    EvaluationMember member,
    int? currentRating,
  ) async {
    final rating = await StarRatingDialog.show(
      context,
      nickname: member.nickname,
      profileImageUrl: member.profileImageUrl,
      initialRating: currentRating,
    );

    if (rating != null) {
      ref
          .read(companionEvaluationNotifierProvider(companionId).notifier)
          .rateMember(member.userId, rating);
    }
  }

  Future<void> _onSubmit(BuildContext context, WidgetRef ref) async {
    final success = await ref
        .read(companionEvaluationNotifierProvider(companionId).notifier)
        .submitEvaluations();

    if (!context.mounted) return;

    if (success) {
      await _showCompletionDialog(context);
      if (context.mounted) {
        ref.read(menuNotifierProvider.notifier).refresh();
        Navigator.of(context).pop();
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('평가 제출에 실패했습니다. 다시 시도해주세요.')),
      );
    }
  }

  Future<void> _showCompletionDialog(BuildContext context) {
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

class _EvaluationHeader extends StatelessWidget {
  const _EvaluationHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      color: const Color(0xFFF5F5F5),
      child: Text(
        '동행 평가를\n진행해주세요',
        style: KBODiaGothicTextStyle.medium(
          fontSize: 20,
          color: AppColorStyles.black,
        ),
      ),
    );
  }
}
