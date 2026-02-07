import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/auth/auth_provider.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../companion/domain/companion_list/companion_list_entity.dart';
import '../../../companion/presentation/companion_list/companion_recommendation_provider.dart';
import '../../../notification/presentation/provider/notification_list_provider.dart';
import '../../../notification/presentation/screen/notification_list_screen.dart';
import '../../domain/entity/news_entity.dart';
import '../provider/news_provider.dart';
import '../widgets/balance_game_widget.dart';
import '../widgets/floating_button.dart';
import '../widgets/home_app_bar.dart';
import '../widgets/home_button.dart';
import '../widgets/news_card.dart';
import '../widgets/popular_posts_widget.dart';
import '../widgets/recommendation_companion_card.dart';
import '../../../onboarding/presentation/screen/onboarding_survey_screen.dart';
import '../../../chatbot/presentation/screen/ai_chatbot_screen.dart';
import '../../../chat/presentation/provider/chat_list_provider.dart';
import '../../../chat/presentation/screen/chat_list_screen.dart';
import '../../../ocr/presentation/screen/ocr_screen.dart';
import 'news_detail_screen.dart';
import 'news_list_screen.dart';
import '../../../indoor_ar/presentation/screen/indoor_ar_screen.dart';

/// 홈 화면
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  /// CompanionEntity를 RecommendedCompanionEntity로 변환
  RecommendedCompanionEntity _toRecommendedEntity(CompanionEntity entity) {
    return RecommendedCompanionEntity(
      id: entity.id,
      title: entity.title,
      content: entity.content,
      tagNames: entity.tagNames,
      currentParticipants: entity.currentParticipants,
      maxParticipants: entity.maxParticipants,
      profileImg: entity.profileImg,
      userId: entity.userId,
      username: entity.nickname,
      ageGroup: entity.ageRange,
      gender: entity.gender,
      status: entity.status,
      matchingRate: null,
    );
  }

  @override
  Widget build(BuildContext context) {
    // 읽지 않은 알림 수 조회
    final unreadCountAsync = ref.watch(unreadNotificationCountProvider);
    final notificationCount = unreadCountAsync.valueOrNull ?? 0;

    // 읽지 않은 채팅 수 조회
    final unreadChatAsync = ref.watch(unreadChatCountProvider);
    final chatCount = unreadChatAsync.valueOrNull ?? 0;

    return Scaffold(
      backgroundColor: AppColorStyles.white,
      appBar: HomeAppBar(
        onNotificationTap: _onNotificationTap,
        onChatTap: _onChatTap,
        notificationCount: notificationCount,
        chatCount: chatCount,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            // AR 길찾기 배너
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GestureDetector(
                onTap: _onIndoorArTap,
                child: Container(
                  width: double.infinity,
                  height: 52,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        Color(0xFFBFE6FF),
                        Color(0xFFE9D9FF),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: const [
                      BoxShadow(
                        blurRadius: 8,
                        offset: Offset(0, 3),
                        color: Color(0x18000000),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.view_in_ar_rounded,
                        size: 22,
                        color: Color(0xFF2A2A2A),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'AR 길찾기',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF2A2A2A),
                          letterSpacing: -0.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // 뉴스 캐러셀
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _buildNewsSection(),
            ),

            const SizedBox(height: 32),
            // 밸런스 게임 위젯
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: BalanceGameWidget(),
            ),

            const SizedBox(height: 32),
            // 인기 게시글 위젯
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: PopularPostsWidget(),
            ),

            const SizedBox(height: 32),
            // AI 챗봇 & 초보자 채팅 버튼
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: HomeButton.aiChatbot(
                      onTap: _onAiChatbotTap,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: HomeButton.beginnerChat(
                      onTap: _onBeginnerChatTap,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),
            // 추천 동행 섹션
            _buildRecommendationSection(),
            const SizedBox(height: 100),
          ],
        ),
      ),
      floatingActionButton: GradientIconFab(
        onPressed: _onFloatingButtonTap,
          icon: const Icon(
              CupertinoIcons.tickets,
            color: Colors.black,
            size: 40,
          )
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  /// 뉴스 섹션 빌드
  Widget _buildNewsSection() {
    final newsState = ref.watch(homeNewsNotifierProvider);

    return newsState.when(
      initial: () => const NewsCarouselLoading(),
      loading: () => const NewsCarouselLoading(),
      loaded: (newsList) => NewsCarousel(
        newsList: newsList,
        onItemTap: _onNewsItemTap,
        onViewAllTap: _onViewAllNewsTap,
      ),
      error: (message) => NewsCarouselError(
        onRetry: () {
          ref.read(homeNewsNotifierProvider.notifier).refresh();
        },
      ),
      empty: () => const SizedBox.shrink(),
    );
  }

  void _onNotificationTap() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const NotificationListScreen(),
      ),
    ).then((_) {
      // 알림 화면에서 돌아오면 읽지 않은 알림 수 갱신
      ref.invalidate(unreadNotificationCountProvider);
    });
  }

  void _onChatTap() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const ChatListScreen(),
      ),
    ).then((_) {
      ref.invalidate(unreadChatCountProvider);
    });
  }

  void _onNewsItemTap(int index, NewsEntity news) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => NewsDetailScreen(news: news),
      ),
    );
  }

  void _onViewAllNewsTap() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const NewsListScreen(),
      ),
    );
  }

  void _onAiChatbotTap() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const AiChatbotScreen(),
      ),
    );
  }

  void _onBeginnerChatTap() {
    debugPrint('초보자 채팅 화면으로 이동');
  }

  void _onIndoorArTap() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const IndoorArScreen(),
      ),
    );
  }

  void _onCompanionTap(RecommendedCompanionEntity companion) {
    ref.read(companionRecommendationNotifierProvider.notifier).recordClick(companion.id);
    debugPrint('동행 상세 화면으로 이동: ${companion.title}, 매칭률: ${companion.matchingRateDisplay}');
  }

  void _onViewAllCompanionsTap() {
    debugPrint('동행 목록 화면으로 이동');
  }

  void _onFloatingButtonTap() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const OcrScreen(),
      ),
    );
  }

  /// 추천 동행 섹션 빌드
  Widget _buildRecommendationSection() {
    final authState = ref.watch(authNotifierProvider);
    final surveyCompleted = authState.valueOrNull?.companionSurveyCompleted ?? false;

    if (!surveyCompleted) {
      return _buildOnboardingRequired();
    }

    final state = ref.watch(companionRecommendationNotifierProvider);

    return state.when(
      initial: () => const SizedBox.shrink(),
      loading: () => _buildRecommendationLoading(),
      loaded: (recommendations, requestId) {
        final companions = recommendations.map(_toRecommendedEntity).toList();
        return RecommendationCompanionList(
          title: '추천 동행',
          companions: companions,
          onItemTap: _onCompanionTap,
          onViewAllTap: _onViewAllCompanionsTap,
        );
      },
      error: (message) => _buildRecommendationError(message),
      empty: () => _buildRecommendationEmpty(),
    );
  }

  /// 추천 동행 로딩 위젯
  Widget _buildRecommendationLoading() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            '추천 동행',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColorStyles.black,
            ),
          ),
        ),
        const SizedBox(height: 12),
        const SizedBox(
          height: 130,
          child: Center(
            child: CircularProgressIndicator(),
          ),
        ),
      ],
    );
  }

  /// 추천 동행 에러 위젯
  Widget _buildRecommendationError(String message) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            '추천 동행',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColorStyles.black,
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 130,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '추천 동행을 불러올 수 없습니다',
                  style: TextStyle(color: AppColorStyles.gray2),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () {
                    ref.read(companionRecommendationNotifierProvider.notifier).refresh();
                  },
                  child: const Text('다시 시도'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// 추천 동행 빈 상태 위젯
  Widget _buildRecommendationEmpty() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            '추천 동행',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColorStyles.black,
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 130,
          child: Center(
            child: Text(
              '추천할 동행이 없습니다',
              style: TextStyle(color: AppColorStyles.gray2),
            ),
          ),
        ),
      ],
    );
  }

  /// 온보딩(설문) 필요 안내 위젯
  Widget _buildOnboardingRequired() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '추천 동행',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColorStyles.black,
                ),
              ),
              GestureDetector(
                onTap: _onViewAllCompanionsTap,
                child: Text(
                  '전체보기',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColorStyles.gray2,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: GestureDetector(
            onTap: _onOnboardingTap,
            child: Container(
              width: double.infinity,
              height: 130,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColorStyles.primary100.withValues(alpha: 0.1),
                    AppColorStyles.primary100.withValues(alpha: 0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColorStyles.primary100.withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.assignment_outlined,
                    size: 32,
                    color: AppColorStyles.primary100,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '온보딩을 진행하셔야 합니다',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColorStyles.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '맞춤 동행 추천을 위해 간단한 설문을 완료해주세요',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColorStyles.gray2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// 온보딩 화면으로 이동
  void _onOnboardingTap() async {
    final result = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (context) => const OnboardingSurveyScreen(),
      ),
    );

    // 설문 완료 시 상태 갱신
    if (result == true) {
      ref.invalidate(authNotifierProvider);
    }
  }
}
