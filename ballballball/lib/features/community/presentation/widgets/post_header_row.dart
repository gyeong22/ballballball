import 'package:flutter/material.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import 'community_user_avatar.dart';
import 'live_time_ago.dart';

class PostHeaderRow extends StatelessWidget {
  final String nickname;
  final String? profileImageUrl;
  final DateTime createdAt;
  final bool isEdited;
  final double avatarRadius;
  final double nicknameFontSize;
  final TextStyle? nicknameStyle;
  final TextStyle? timeStyle;

  const PostHeaderRow({
    super.key,
    required this.nickname,
    required this.profileImageUrl,
    required this.createdAt,
    this.isEdited = false,
    this.avatarRadius = 14,
    this.nicknameFontSize = 14,
    this.nicknameStyle,
    this.timeStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CommunityUserAvatar(
          imageUrl: profileImageUrl,
          radius: avatarRadius,
        ),
        SizedBox(width: avatarRadius <= 14 ? 8 : 10),
        Expanded(
          child: Text(
            nickname,
            style: nicknameStyle ??
                KBODiaGothicTextStyle.medium(
                  fontSize: nicknameFontSize,
                  height: 1.4,
                  color: AppColorStyles.black,
                ),
          ),
        ),
        LiveTimeAgo(
          createdAt: createdAt,
          isEdited: isEdited,
          style: timeStyle ??
              KBODiaGothicTextStyle.medium(
                fontSize: 13,
                height: 1.4,
                color: AppColorStyles.gray2,
              ),
        ),
      ],
    );
  }
}
