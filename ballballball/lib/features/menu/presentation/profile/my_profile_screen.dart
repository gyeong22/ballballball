import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../menu/menu_provider.dart';
import '../menu/menu_screen.dart';
import 'widgets/companion_history_widget.dart';
import 'widgets/companion_temperature_widget.dart';
import 'widgets/profile_description_widget.dart';
import 'widgets/profile_header_widget.dart';
import 'widgets/profile_section_card.dart';
import 'profile_edit_screen.dart';
import 'widgets/profile_stats_widget.dart';

/// 내가 보는 프로필 화면
class MyProfileScreen extends ConsumerWidget {
  const MyProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final menuState = ref.watch(menuNotifierProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      appBar: AppBar(
        backgroundColor: AppColorStyles.white,
        elevation: 0,
        automaticallyImplyLeading: false,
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
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, color: AppColorStyles.black),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MenuScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: menuState.when(
        initial: () => const SizedBox.shrink(),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (message) => Center(child: Text('오류: $message')),
        loaded: (user) {
          final canEdit = user.canEdit ?? true;

          return SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 10),
                // 프로필 정보 카드
                ProfileSectionCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 헤더 (프로필 이미지 + 닉네임 + 이메일 + 본인인증)
                      ProfileHeaderWidget(
                        profileImageUrl: user.profileImageUrl,
                        nickname: user.displayNickname,
                        email: user.email,
                        showEmail: true,
                      ),
                      const SizedBox(height: 16),
                      // 본인설명
                      ProfileDescriptionWidget(
                        description: user.comment,
                      ),
                      if (canEdit) ...[
                        const SizedBox(height: 16),
                        // 프로필 수정 버튼
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ProfileEditScreen(
                                    profileImageUrl: user.profileImageUrl,
                                    initialNickname: user.displayNickname,
                                    initialComment: user.comment,
                                  ),
                                ),
                              );
                              // 프로필 수정 후 돌아오면 메뉴 상태 새로고침
                              ref.read(menuNotifierProvider.notifier).refresh();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFE6E6E6),
                              foregroundColor: const Color(0xFF0C0C0C),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text(
                              '프로필 수정',
                              style: TextStyle(
                                fontFamily: 'Gothic A1',
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              const SizedBox(height: 10),
              // 동행온도
              ProfileSectionCard(
                child: CompanionTemperatureWidget(
                  temperature: user.displayTemperature,
                ),
              ),
              const SizedBox(height: 10),
              // MY TEAM | 내 직관기록
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ProfileStatsWidget(
                  favoriteTeam: user.favoriteTeam,
                  gameCount: user.gameCount ?? 0,
                ),
              ),
              const SizedBox(height: 10),
              // 동행기록
              ProfileSectionCard(
                child: CompanionHistoryWidget(
                  totalCount: user.companionCount ?? 0,
                  items: const [],
                  onTap: () {
                    // TODO: 동행기록 전체보기
                  },
                ),
              ),
              const SizedBox(height: 100),
              ],
            ),
          );
        },
      ),
    );
  }
}
