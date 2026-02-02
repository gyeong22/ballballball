import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../../../widgets/dutchpay_bottom_button.dart';
import '../../../widgets/dutchpay_member_tile.dart';
import '../amount/amount_input_screen.dart';
import 'member_select_provider.dart';

class MemberSelectScreen extends ConsumerWidget {
  final int companionId;

  const MemberSelectScreen({
    super.key,
    required this.companionId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(memberSelectNotifierProvider(companionId));

    return Scaffold(
      backgroundColor: AppColorStyles.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: AppColorStyles.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          '인원선택',
          style: KBODiaGothicTextStyle.medium(
            fontSize: 15,
            color: AppColorStyles.black,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColorStyles.white,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            color: const Color(0xFFD8D8D8),
            height: 1,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 17, bottom: 20),
              child: Text(
                '정산할 동료들을\n확인해주세요',
                style: KBODiaGothicTextStyle.medium(
                  fontSize: 20,
                  color: AppColorStyles.black,
                ),
              ),
            ),
            ...state.members.map((member) => DutchpayMemberTile(
                  nickname: member.nickname,
                  profileImageUrl: member.profileImageUrl,
                  trailing: MemberRemoveButton(
                    onPressed: () => ref
                        .read(memberSelectNotifierProvider(companionId).notifier)
                        .removeMember(member.userId),
                  ),
                )),
            const SizedBox(height: 130),
            DutchpayBottomButton(
              text: '정산하기',
              enabled: state.members.isNotEmpty,
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => AmountInputScreen(
                      members: state.members,
                      companionId: companionId,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
