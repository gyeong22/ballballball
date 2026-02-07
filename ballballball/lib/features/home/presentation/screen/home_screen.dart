import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../../../companion/presentation/companion_list/companion_recommendation_provider.dart';
import '../../../companion/presentation/detail/screen/companion_detail_screen.dart';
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
import '../widgets/pick_small_card.dart';
import '../../../chatbot/presentation/screen/ai_chatbot_screen.dart';
import '../../../chat/presentation/provider/chat_list_provider.dart';
import '../../../chat/presentation/screen/chat_list_screen.dart';
import '../../../chat/presentation/screen/open_chat_room_screen.dart';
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

            // AR 길찾기 배너 (기존 그대로 유지)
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

            // 1) 뉴스 캐러셀
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _buildNewsSection(),
            ),

            const SizedBox(height: 32),

            // 2) AI 챗봇 & 초보자 채팅 버튼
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

            // 3) 추천 동행 섹션
            _buildRecommendationSection(),

            const SizedBox(height: 32),

            // 4) 밸런스 게임 위젯
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: BalanceGameWidget(),
            ),

            const SizedBox(height: 32),

            // 5) 인기 게시글 위젯
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: PopularPostsWidget(),
            ),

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
        ),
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

  Future<void> _onBeginnerChatTap() async {
    try {
      // 오픈 채팅 목록에서 초보자 채팅방 찾기
      final rooms = await ref.read(openChatRoomsProvider.future);
      final beginnerRoom = rooms.firstWhere(
        (r) => r.title.contains('초보'),
        orElse: () => throw Exception('초보자 채팅방을 찾을 수 없습니다'),
      );

      // 참여 후 입장
      await ref
          .read(openChatRoomsProvider.notifier)
          .joinOpenChatRoom(beginnerRoom.roomId);

      if (mounted) {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => OpenChatRoomScreen(
              roomId: beginnerRoom.roomId,
              title: beginnerRoom.title,
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('초보자 채팅 입장 실패: $e')),
        );
      }
    }
  }

  void _onIndoorArTap() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const IndoorArScreen(),
      ),
    );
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
    final state = ref.watch(companionRecommendationNotifierProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 헤더 (뉴스/인기 게시글과 동일 스타일)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '추천 동행',
                style: PretendardTextStyle.bold(
                  fontSize: 18,
                  color: AppColorStyles.black,
                ),
              ),
              GestureDetector(
                onTap: _onViewAllCompanionsTap,
                child: Text(
                  '전체보기',
                  style: PretendardTextStyle.medium(
                    fontSize: 14,
                    color: AppColorStyles.gray2,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          state.when(
            initial: () => const SizedBox.shrink(),
            loading: () => const SizedBox(
              height: 130,
              child: Center(
                child: CircularProgressIndicator(
                  color: AppColorStyles.primary100,
                ),
              ),
            ),
            loaded: (recommendations, requestId) {
              if (recommendations.isEmpty) {
                return _buildRecommendationEmpty();
              }
              final item = recommendations.first;
              return PickSmallCard(
                imageAsset: 'assets/images/ballball_bet_front.png',
                titleTop: '${item.nickname}님과 함께하는',
                titleBold: '볼볼이의 PICK!',
                routeText: item.title,
                descText: item.contentPreview,
                tags: item.tagNames.take(3).toList(),
                matchPercent: 95,
                onTap: () {
                  ref
                      .read(companionRecommendationNotifierProvider.notifier)
                      .recordClick(item.id);
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          CompanionDetailScreen(companionId: item.id),
                    ),
                  );
                },
              );
            },
            empty: () => _buildRecommendationEmpty(),
            error: (message) => SizedBox(
              height: 130,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '추천 동행을 불러올 수 없습니다',
                      style: PretendardTextStyle.medium(
                        fontSize: 14,
                        color: AppColorStyles.gray2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () => ref
                          .read(
                              companionRecommendationNotifierProvider.notifier)
                          .refresh(),
                      child: Text(
                        '다시 시도',
                        style: PretendardTextStyle.medium(
                          fontSize: 14,
                          color: AppColorStyles.primary100,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendationEmpty() {
    return SizedBox(
      height: 100,
      child: Center(
        child: Text(
          '추천할 동행이 없습니다',
          style: PretendardTextStyle.medium(
            fontSize: 14,
            color: AppColorStyles.gray2,
          ),
        ),
      ),
    );
  }

}
