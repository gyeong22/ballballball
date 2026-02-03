import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';
import '../../../widgets/dutchpay_confirm_content.dart';

class DutchpayConfirmMember {
  final String nickname;
  final String? profileImageUrl;
  final int amount;

  const DutchpayConfirmMember({
    required this.nickname,
    this.profileImageUrl,
    required this.amount,
  });
}

class DutchpayConfirmSheet {
  static void show({
    required BuildContext context,
    required int totalAmount,
    required List<DutchpayConfirmMember> members,
    required VoidCallback onConfirm,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DutchpayConfirmContent(
        title: '총 ${_fmt(totalAmount)}원을',
        subtitle: '더치페이를 요청할까요?',
        memberRows: members
            .map((m) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: AppColorStyles.gray4,
                        backgroundImage:
                            m.profileImageUrl != null && m.profileImageUrl!.isNotEmpty
                                ? NetworkImage(m.profileImageUrl!)
                                : null,
                        child: m.profileImageUrl == null || m.profileImageUrl!.isEmpty
                            ? const Icon(Icons.person, size: 24, color: AppColorStyles.gray2)
                            : null,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(m.nickname,
                            style: PretendardTextStyle.medium(
                                fontSize: 16, color: AppColorStyles.black)),
                      ),
                      Text('${_fmt(m.amount)}원',
                          style: KBODiaGothicTextStyle.medium(
                              fontSize: 16, color: AppColorStyles.black)),
                    ],
                  ),
                ))
            .toList(),
        onCancel: () => Navigator.of(context).pop(),
        onConfirm: () {
          Navigator.of(context).pop();
          onConfirm();
        },
      ),
    );
  }

  static String _fmt(int n) {
    final s = n.toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return buf.toString();
  }
}
