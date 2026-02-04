import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';

/// 프로필 헤더 위젯 (프로필 이미지 + 닉네임 + 이메일 + 본인인증)
class ProfileHeaderWidget extends StatelessWidget {
  final String? profileImageUrl;
  final String nickname;
  final String? email;
  final bool showEmail;
  final bool isVerified;

  const ProfileHeaderWidget({
    super.key,
    this.profileImageUrl,
    required this.nickname,
    this.email,
    this.showEmail = true,
    this.isVerified = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 프로필 이미지
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColorStyles.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.25),
                blurRadius: 4,
                offset: const Offset(0, 4),
              ),
            ],
            image: profileImageUrl != null
                ? DecorationImage(
                    image: NetworkImage(profileImageUrl!),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          child: profileImageUrl == null
              ? const Icon(Icons.person, color: AppColorStyles.gray3, size: 24)
              : null,
        ),
        const SizedBox(width: 8),
        // 닉네임 + 이메일 + 본인인증
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 닉네임
              Text(
                nickname,
                style: const TextStyle(
                  fontFamily: 'KBO Dia Gothic',
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                  height: 1.5,
                  color: AppColorStyles.black,
                ),
              ),
              // 이메일 (내 프로필에서만)
              if (showEmail && email != null) ...[
                Text(
                  email!,
                  style: const TextStyle(
                    fontFamily: 'KBO Dia Gothic',
                    fontWeight: FontWeight.w500,
                    fontSize: 10,
                    color: Color(0xFFCFCFCF),
                  ),
                ),
                const SizedBox(height: 4),
              ],
              // 본인인증 완료
              if (isVerified)
                Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      size: 16,
                      color: AppColorStyles.primary80,
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      '본인인증 완료',
                      style: TextStyle(
                        fontFamily: 'KBO Dia Gothic',
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                        color: AppColorStyles.black,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ],
    );
  }
}
