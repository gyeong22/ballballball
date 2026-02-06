import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';

/// 프로필 카드 위젯 (프로필 이미지 + 닉네임 + 이메일 + 수정버튼 + 자기소개)
class ProfileCardWithEditWidget extends StatelessWidget {
  final String? profileImageUrl;
  final String nickname;
  final String? email;
  final String? description; // 자기소개
  final VoidCallback? onEdit;
  final bool showDescriptionPlaceholder; // 자기소개가 없을 때 플레이스홀더 표시 여부

  const ProfileCardWithEditWidget({
    super.key,
    this.profileImageUrl,
    required this.nickname,
    this.email,
    this.description,
    this.onEdit,
    this.showDescriptionPlaceholder = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 프로필 헤더 (이미지 + 뱃지 + 닉네임 + 이메일 + 수정버튼)
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 프로필 이미지 (더 큰 사이즈)
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  shape: BoxShape.circle,
                  image: profileImageUrl != null
                      ? DecorationImage(
                          image: NetworkImage(profileImageUrl!),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: profileImageUrl == null
                    ? const Icon(Icons.person, color: AppColorStyles.gray3, size: 32)
                    : null,
              ),
              const SizedBox(width: 12),
              // 닉네임 + 이메일
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 닉네임
                    Text(
                      nickname,
                      style: const TextStyle(
                        fontFamily: 'KBO Dia Gothic',
                        fontWeight: FontWeight.w700,
                        fontSize: 22,
                        height: 1.2,
                        color: AppColorStyles.black,
                      ),
                    ),
                    // 이메일
                    if (email != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        email!,
                        style: const TextStyle(
                          fontFamily: 'Pretendard',
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                          color: Color(0xFFCFCFCF),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 12),
              // 수정 버튼
              if (onEdit != null)
                GestureDetector(
                  onTap: onEdit,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6E6E6),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      '수정',
                      style: TextStyle(
                        fontFamily: 'Pretendard',
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: AppColorStyles.black,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          // 자기소개
          if ((description != null && description!.isNotEmpty) || showDescriptionPlaceholder) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F8F8),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '자기소개',
                    style: TextStyle(
                      fontFamily: 'Pretendard',
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: AppColorStyles.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    (description != null && description!.isNotEmpty)
                        ? description!
                        : '자기소개가 없습니다.',
                    style: TextStyle(
                      fontFamily: 'Pretendard',
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      height: 1.5,
                      color: (description != null && description!.isNotEmpty)
                          ? AppColorStyles.black
                          : const Color(0xFF999999),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
