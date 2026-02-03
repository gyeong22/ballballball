import 'package:flutter/material.dart';
import '../../../../../core/theme/app_color_styles.dart';
import '../../../../../core/theme/app_fonts.dart';

/// 더치페이 상세내역에서 개별 결제 멤버 타일
///
/// 미정산/정산완료 탭 내부의 멤버별 금액, 닉네임, 결제 일시를 표시.
class DutchpayPaymentTile extends StatelessWidget {
  final String nickname;
  final String amount;
  final String? dateLabel;
  final String? profileImageUrl;
  final Widget? trailing;

  const DutchpayPaymentTile({
    super.key,
    required this.nickname,
    required this.amount,
    this.dateLabel,
    this.profileImageUrl,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 12),
      child: Row(
        children: [
          _buildAvatar(),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  amount,
                  style: KBODiaGothicTextStyle.medium(
                    fontSize: 18,
                    color: const Color(0xFF151414),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  nickname,
                  style: KBODiaGothicTextStyle.medium(
                    fontSize: 10,
                    color: const Color(0xFF7D7D7D),
                  ),
                ),
              ],
            ),
          ),
          if (trailing != null)
            trailing!
          else if (dateLabel != null)
            Text(
              dateLabel!,
              style: KBODiaGothicTextStyle.medium(
                fontSize: 10,
                color: const Color(0xFF7D7D7D),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    if (profileImageUrl != null && profileImageUrl!.isNotEmpty) {
      return CircleAvatar(
        radius: 18,
        backgroundImage: NetworkImage(profileImageUrl!),
        backgroundColor: AppColorStyles.gray4,
      );
    }
    return CircleAvatar(
      radius: 18,
      backgroundColor: AppColorStyles.gray4,
      child: const Icon(
        Icons.person,
        size: 22,
        color: AppColorStyles.gray2,
      ),
    );
  }
}
