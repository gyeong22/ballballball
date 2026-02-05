import 'package:flutter/material.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../domain/entity/user_entity.dart';

class ProfileCardWidget extends StatelessWidget {
  final UserEntity user;
  final VoidCallback? onTap;

  const ProfileCardWidget({
    super.key,
    required this.user,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Column(
        children: [
          // 상단: 프로필 이미지 + 닉네임 + 온도 + 화살표
          InkWell(
            onTap: onTap,
            child: Row(
              children: [
                // 프로필 이미지
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColorStyles.gray4,
                    shape: BoxShape.circle,
                    image: user.profileImageUrl != null
                        ? DecorationImage(
                            image: NetworkImage(user.profileImageUrl!),
                            fit: BoxFit.cover,
                          )
                        : null,
                  ),
                  child: user.profileImageUrl == null
                      ? const Icon(Icons.person, color: AppColorStyles.gray2)
                      : null,
                ),
                const SizedBox(width: 10),
                // 닉네임
                Text(
                  user.displayNickname,
                  style: const TextStyle(
                    fontFamily: 'Pretendard',
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                    color: AppColorStyles.black,
                  ),
                ),
                const SizedBox(width: 8),
                // 온도 뱃지
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE1E7),
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: Text(
                    '${user.displayTemperature}℃',
                    style: const TextStyle(
                      fontFamily: 'Pretendard',
                      fontWeight: FontWeight.w700,
                      fontSize: 10,
                      color: Color(0xFFF73C3C),
                    ),
                  ),
                ),
                const Spacer(),
                // 화살표
                const Icon(
                  Icons.chevron_right,
                  color: Color(0xFF7F7F7F),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // 하단: 직관 횟수 | 동행 횟수 | MY TEAM
          Row(
            children: [
              // 직관 횟수
              Expanded(
                child: _StatItem(
                  label: '직관 횟수',
                  value: '${user.gameCount ?? 0}회',
                ),
              ),
              Container(
                width: 1,
                height: 40,
                color: AppColorStyles.black,
              ),
              // 동행 횟수
              Expanded(
                child: _StatItem(
                  label: '동행 횟수',
                  value: '${user.companionCount ?? 0}회',
                ),
              ),
              Container(
                width: 1,
                height: 40,
                color: AppColorStyles.black,
              ),
              // MY TEAM
              Expanded(
                child: _StatItem(
                  label: 'MY TEAM',
                  value: user.favoriteTeam?.replaceAll(' 타이거즈', '').replaceAll(' ', '') ?? '-',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;

  const _StatItem({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Pretendard',
            fontWeight: FontWeight.w700,
            fontSize: 15,
            color: AppColorStyles.black,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontFamily: 'Pretendard',
            fontWeight: FontWeight.w500,
            fontSize: 15,
            color: AppColorStyles.black,
          ),
        ),
      ],
    );
  }
}
