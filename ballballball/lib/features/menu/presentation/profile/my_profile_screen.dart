import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/auth/auth_provider.dart';
import '../../../../core/providers/dio_provider.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../companion/presentation/detail/screen/companion_detail_screen.dart';
import '../menu/menu_provider.dart';
import 'evaluation/companion_evaluation_screen.dart';
import '../menu/menu_screen.dart';
import 'widgets/companion_history_widget.dart';
import 'widgets/companion_temperature_widget.dart';
import 'widgets/profile_card_with_edit_widget.dart';
import 'widgets/profile_section_card.dart';
import 'profile_edit_screen.dart';
import 'widgets/profile_stats_widget.dart';

/// 내 참여 동행 목록 조회 Provider
final myParticipatedCompanionsProvider = FutureProvider.autoDispose<List<Map<String, dynamic>>>((ref) async {
  final dio = ref.watch(dioProvider);
  final response = await dio.get(
    '/api/v1/companions/my',
    queryParameters: {'type': 'participated'},
  );
  final data = response.data['data'] as Map<String, dynamic>;
  final companions = data['companions'] as List<dynamic>;

  // 첫 번째 동행의 전체 필드 확인
  if (companions.isNotEmpty) {
    debugPrint('📋 [동행 목록] 첫 번째 동행 전체 데이터: ${companions.first}');
  }

  return companions.cast<Map<String, dynamic>>();
});

/// 내가 보는 프로필 화면
class MyProfileScreen extends ConsumerWidget {
  const MyProfileScreen({super.key});

  /// 평가 여부 확인 후 다이얼로그 표시
  Future<void> _checkAndShowEvaluationDialog(BuildContext context, WidgetRef ref, int companionId) async {
    try {
      final dio = ref.read(dioProvider);
      final authNotifier = ref.read(authNotifierProvider.notifier);
      final currentUserId = authNotifier.currentUserId;

      // 해당 동행의 리뷰 목록 조회
      final response = await dio.get('/api/v1/companions/$companionId/reviews');
      final reviews = response.data['data']['reviews'] as List<dynamic>;

      // 현재 사용자가 작성한 리뷰가 있는지 확인
      final hasReviewed = reviews.any((review) => review['reviewerId'] == currentUserId);

      if (!context.mounted) return;

      if (hasReviewed) {
        // 이미 평가 완료 → 바로 상세 화면으로
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CompanionDetailScreen(companionId: companionId),
          ),
        );
      } else {
        // 아직 평가 안 함 → 평가 다이얼로그 표시
        _showEvaluationDialog(context, companionId);
      }
    } catch (e) {
      // API 호출 실패 시 다이얼로그 표시 (안전하게)
      if (context.mounted) {
        _showEvaluationDialog(context, companionId);
      }
    }
  }

  void _showEvaluationDialog(BuildContext context, int companionId) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColorStyles.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          '동행 종료',
          style: PretendardTextStyle.bold(
            fontSize: 18,
            color: AppColorStyles.black,
          ),
        ),
        content: Text(
          '동행이 종료되었습니다.\n동행평가를 진행하시겠습니까?',
          style: PretendardTextStyle.medium(
            fontSize: 15,
            color: AppColorStyles.black,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              '아니오',
              style: PretendardTextStyle.medium(
                fontSize: 14,
                color: AppColorStyles.gray2,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CompanionEvaluationScreen(companionId: companionId),
                ),
              );
            },
            child: Text(
              '네',
              style: PretendardTextStyle.medium(
                fontSize: 14,
                color: AppColorStyles.primary100,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final menuState = ref.watch(menuNotifierProvider);

    return Scaffold(
      backgroundColor: AppColorStyles.white,
      appBar: AppBar(
        backgroundColor: AppColorStyles.white,
        forceMaterialTransparency: true,
        automaticallyImplyLeading: false,
        title: Text(
          '프로필',
          style: PretendardTextStyle.bold(
            fontSize: 20,
            color: AppColorStyles.black,
          ),
        ),
        centerTitle: false,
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
                const SizedBox(height: 16),
                // 프로필 카드 (프로필 이미지 + 닉네임 + 이메일 + 수정버튼 + 자기소개)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ProfileCardWithEditWidget(
                    profileImageUrl: user.profileImageUrl,
                    nickname: user.displayNickname,
                    email: user.email,
                    description: user.comment,
                    showDescriptionPlaceholder: true,
                    onEdit: canEdit
                        ? () async {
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
                          }
                        : null,
                  ),
                ),
              const SizedBox(height: 16),
              // 동행온도
              ProfileSectionCard(
                child: CompanionTemperatureWidget(
                  temperature: user.displayTemperature,
                ),
              ),
              const SizedBox(height: 16),
              // MY TEAM | 내 직관기록
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ProfileStatsWidget(
                  favoriteTeam: user.favoriteTeam,
                  gameCount: user.gameCount ?? 0,
                ),
              ),
              const SizedBox(height: 16),
              // 동행기록
              ProfileSectionCard(
                child: Consumer(
                  builder: (context, ref, child) {
                    final companionsAsync = ref.watch(myParticipatedCompanionsProvider);

                    return companionsAsync.when(
                      loading: () => CompanionHistoryWidget(
                        totalCount: user.companionCount ?? 0,
                        items: const [],
                        onTap: null,
                      ),
                      error: (error, stack) => CompanionHistoryWidget(
                        totalCount: user.companionCount ?? 0,
                        items: const [],
                        onTap: null,
                        showError: true,
                      ),
                      data: (companions) => CompanionHistoryWidget(
                        totalCount: user.companionCount ?? 0,
                        items: companions.map((companion) {
                          final id = companion['companionId'] as int;
                          final title = companion['title'] as String? ?? '제목 없음';
                          final status = companion['status'] as String? ?? '';

                          return CompanionHistoryItem(
                            title: title,
                            onTap: () {
                              // CLOSE 상태면 평가 여부 확인 후 처리
                              if (status.toUpperCase() == 'CLOSE') {
                                _checkAndShowEvaluationDialog(context, ref, id);
                              } else {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => CompanionDetailScreen(companionId: id),
                                  ),
                                );
                              }
                            },
                          );
                        }).toList(),
                        onTap: null,
                      ),
                    );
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
