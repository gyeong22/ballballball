import 'package:flutter/material.dart';
import '../../../core/theme/app_color_styles.dart';
import '../../../core/theme/app_fonts.dart';

/// 더치페이 화면에서 공통으로 사용되는 멤버 타일
///
/// 인원선택, 금액입력 화면에서 아바타 + 닉네임 행을 표시할 때 사용.
/// [trailing] 슬롯으로 X 버튼, 금액 입력 등을 자유롭게 배치 가능.
class DutchpayMemberTile extends StatelessWidget {
  final String nickname;
  final String? profileImageUrl;
  final Widget? trailing;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  const DutchpayMemberTile({
    super.key,
    required this.nickname,
    this.profileImageUrl,
    this.trailing,
    this.onTap,
    this.padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: padding,
        child: Row(
          children: [
            _buildAvatar(),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                nickname,
                style: PretendardTextStyle.medium(
                  fontSize: 16,
                  color: AppColorStyles.black,
                  height: 21 / 16,
                ),
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    if (profileImageUrl != null && profileImageUrl!.isNotEmpty) {
      return CircleAvatar(
        radius: 16,
        backgroundImage: NetworkImage(profileImageUrl!),
        backgroundColor: AppColorStyles.gray4,
      );
    }
    return CircleAvatar(
      radius: 16,
      backgroundColor: AppColorStyles.gray4,
      child: const Icon(
        Icons.person,
        size: 20,
        color: AppColorStyles.gray2,
      ),
    );
  }
}

/// 인원선택 화면에서 사용하는 X(제거) 버튼
class MemberRemoveButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const MemberRemoveButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 22,
        height: 22,
        decoration: const BoxDecoration(
          color: AppColorStyles.gray4,
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.close,
          size: 14,
          color: AppColorStyles.gray1,
        ),
      ),
    );
  }
}
