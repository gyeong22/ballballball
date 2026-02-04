import 'package:flutter/material.dart';

import '../../../../core/theme/app_color_styles.dart';
import 'widgets/companion_history_widget.dart';
import 'widgets/companion_temperature_widget.dart';
import 'widgets/profile_description_widget.dart';
import 'widgets/profile_header_widget.dart';
import 'widgets/profile_section_card.dart';
import 'widgets/profile_stats_widget.dart';

/// 남이 보는 프로필 화면 (프로필 수정 버튼 없음)
class UserProfileScreen extends StatelessWidget {
  final int userId;
  final String nickname;
  final String? profileImageUrl;
  final String? comment;
  final double? temperature;
  final String? favoriteTeam;
  final int? gameCount;
  final int? companionCount;

  const UserProfileScreen({
    super.key,
    required this.userId,
    required this.nickname,
    this.profileImageUrl,
    this.comment,
    this.temperature,
    this.favoriteTeam,
    this.gameCount,
    this.companionCount,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      appBar: AppBar(
        backgroundColor: AppColorStyles.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColorStyles.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          '프로필',
          style: TextStyle(
            fontFamily: 'KBO Dia Gothic',
            fontWeight: FontWeight.w500,
            fontSize: 18,
            color: AppColorStyles.black,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),
            // 프로필 정보 카드
            ProfileSectionCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 헤더 (프로필 이미지 + 닉네임) - 이메일 표시 안함
                  ProfileHeaderWidget(
                    profileImageUrl: profileImageUrl,
                    nickname: nickname,
                    showEmail: false,
                  ),
                  const SizedBox(height: 16),
                  // 본인설명
                  ProfileDescriptionWidget(
                    description: comment,
                  ),
                  // 프로필 수정 버튼 없음
                ],
              ),
            ),
            const SizedBox(height: 10),
            // 동행온도
            ProfileSectionCard(
              child: CompanionTemperatureWidget(
                temperature: temperature ?? 36.5,
              ),
            ),
            const SizedBox(height: 10),
            // MY TEAM | 내 직관기록
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ProfileStatsWidget(
                favoriteTeam: favoriteTeam,
                gameCount: gameCount ?? 0,
              ),
            ),
            const SizedBox(height: 10),
            // 동행기록
            ProfileSectionCard(
              child: CompanionHistoryWidget(
                totalCount: companionCount ?? 0,
                items: const [],
                onTap: () {
                  // TODO: 동행기록 전체보기
                },
              ),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
