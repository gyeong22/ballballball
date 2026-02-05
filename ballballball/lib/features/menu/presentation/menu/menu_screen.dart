import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/auth/auth_provider.dart';
import '../../../auth/presentation/login/login_screen.dart';
import 'menu_provider.dart';

class MenuScreen extends ConsumerWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final menuState = ref.watch(menuNotifierProvider);

    return Scaffold(
      backgroundColor: AppColorStyles.white,
      appBar: AppBar(
        backgroundColor: AppColorStyles.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColorStyles.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          '메뉴',
          style: TextStyle(
            fontFamily: 'KBO Dia Gothic',
            fontWeight: FontWeight.w500,
            fontSize: 18,
            color: AppColorStyles.black,
          ),
        ),
        centerTitle: true,
      ),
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
                  const SizedBox(height: 20),
                  // 로그아웃 버튼
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: InkWell(
                      onTap: () async {
                        // 로그아웃 처리
                        await ref.read(authNotifierProvider.notifier).logout();

                        if (context.mounted) {
                          // 화면 전환 (모든 route 제거)
                          Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
                            MaterialPageRoute(builder: (context) => const LoginScreen()),
                            (route) => false,
                          );
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          children: [
                            Icon(
                              Icons.logout,
                              color: AppColorStyles.gray2,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '로그아웃',
                              style: TextStyle(
                                fontFamily: 'Pretendard',
                                fontWeight: FontWeight.w400,
                                fontSize: 20,
                                color: AppColorStyles.gray2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 100),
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
