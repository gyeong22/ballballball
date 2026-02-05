import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../home/presentation/screen/news_list_screen.dart';
import '../profile/my_profile_screen.dart';
import 'menu_provider.dart';
import 'widgets/menu_section_widget.dart';
import 'widgets/profile_card_widget.dart';

class MenuScreen extends ConsumerWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final menuState = ref.watch(menuNotifierProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      body: SafeArea(
        child: menuState.when(
          initial: () => const SizedBox.shrink(),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (message) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('오류: $message'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => ref.read(menuNotifierProvider.notifier).refresh(),
                  child: const Text('다시 시도'),
                ),
              ],
            ),
          ),
          loaded: (user) => RefreshIndicator(
            onRefresh: () => ref.read(menuNotifierProvider.notifier).refresh(),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  // 프로필 카드
                  ProfileCardWidget(
                    user: user,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MyProfileScreen(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  // 서비스 섹션
                  MenuSectionWidget(
                    title: '서비스',
                    items: [
                      MenuItemData(
                        title: '밸런스 게임',
                        onTap: () {
                          // TODO: 밸런스 게임 화면으로 이동
                        },
                      ),
                      MenuItemData(
                        title: '야구 뉴스',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const NewsListScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // 약관 및 정책 + 앱 정보 섹션
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColorStyles.white,
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 약관 및 정책
                        const Padding(
                          padding: EdgeInsets.only(bottom: 8),
                          child: Text(
                            '약관 및 정책',
                            style: TextStyle(
                              fontFamily: 'Pretendard',
                              fontWeight: FontWeight.w700,
                              fontSize: 20,
                              color: AppColorStyles.black,
                            ),
                          ),
                        ),
                        _buildMenuItem('약관 및 이용동의', () {}),
                        _buildMenuItem('오픈소스 라이선스', () {
                          showLicensePage(
                            context: context,
                            applicationName: '뽈뽈뽈',
                            applicationVersion: '1.0.0',
                          );
                        }),
                        const SizedBox(height: 16),
                        // 앱 정보
                        const Padding(
                          padding: EdgeInsets.only(bottom: 8),
                          child: Text(
                            '앱 정보',
                            style: TextStyle(
                              fontFamily: 'Pretendard',
                              fontWeight: FontWeight.w700,
                              fontSize: 20,
                              color: AppColorStyles.black,
                            ),
                          ),
                        ),
                        _buildMenuItem('버전 정보(1.0.0)', null),
                      ],
                    ),
                  ),
                  const SizedBox(height: 100), // 하단 여백
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(String title, VoidCallback? onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Text(
              title,
              style: const TextStyle(
                fontFamily: 'Pretendard',
                fontWeight: FontWeight.w400,
                fontSize: 20,
                color: AppColorStyles.black,
              ),
            ),
            const Spacer(),
            if (onTap != null)
              const Icon(
                Icons.chevron_right,
                color: Color(0xFF7F7F7F),
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}
