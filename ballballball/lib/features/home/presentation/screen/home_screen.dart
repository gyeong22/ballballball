import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/auth/auth_provider.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../companion/domain/companion_list/companion_list_entity.dart';
import '../../../companion/presentation/companion_list/companion_recommendation_provider.dart';
import '../widgets/floating_button.dart';
import '../widgets/home_app_bar.dart';
import '../widgets/home_button.dart';
import '../widgets/news_card.dart';
import '../widgets/recommendation_companion_card.dart';

/// 홈 화면
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  // 임시 뉴스 데이터 (실제로는 백엔드에서 가져옴)
  final List<NewsItem> _newsItems = [
    const NewsItem(
      imageUrl: 'https://www.news1.kr/_next/image?url=https%3A%2F%2Fi3n.news1.kr%2Fsystem%2Fphotos%2F2024%2F10%2F23%2F6945961%2Fhigh.jpg&w=1920&q=75',
      title: "김도영은 상관 없다지만…갑론을박 펼쳐지는 '30-30 타자'의 배치",
    ),
    const NewsItem(
      imageUrl: 'https://img1.daumcdn.net/thumb/R658x0.q70/?fname=https://t1.daumcdn.net/news/202602/01/mydaily/20260201210125373lvdl.jpg',
      title: '오타니 이도류 안 하고, 프리먼·테오스카·로하스·사사키 안 나간다…다저스 WBC 데미지 최소화, 커쇼는 은퇴했잖아',
    ),
    const NewsItem(
      imageUrl:'https://tbc.imgdl.xcache.kinxcdn.com/cdn001/20230526/1008774671_346578954_209235855208932_3103138268851315010_n.jpg' ,
     title: '야구장 직관 문화, 이렇게 즐겨보세요',
    ),
  ];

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
      username: entity.username,
      ageGroup: entity.ageGroup,
      gender: entity.gender,
      status: entity.status,
      matchingRate: null, // TODO: API에서 매칭률 지원 시 연결
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorStyles.white,
      appBar: HomeAppBar(
        profileImageUrl: null, // 실제로는 사용자 프로필 이미지
        onProfileTap: _onProfileTap,
        onNotificationTap: _onNotificationTap,
        onChatTap: _onChatTap,
        notificationCount: 3, // 실제로는 알림 개수
        chatCount: 1, // 실제로는 읽지 않은 채팅 개수
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),

            // 뉴스 캐러셀
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: NewsCarousel(
                newsItems: _newsItems,
                onItemTap: _onNewsItemTap,
              ),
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
            const SizedBox(height: 100), // 하단 여백 (플로팅 버튼과 네비게이션 바 고려)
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

  void _onProfileTap() {
    // TODO: 프로필 화면으로 이동
    debugPrint('프로필 화면으로 이동');
  }

  void _onNotificationTap() {
    // TODO: 알림 화면으로 이동
    debugPrint('알림 화면으로 이동');
  }

  void _onChatTap() {
    // TODO: 채팅 목록 화면으로 이동
    debugPrint('채팅 목록 화면으로 이동');
  }

  void _onNewsItemTap(int index, NewsItem item) {
    // TODO: 뉴스 상세 화면으로 이동
    debugPrint('뉴스 상세 화면으로 이동: ${item.title}');
  }

  void _onAiChatbotTap() {
    // TODO: AI 챗봇 화면으로 이동
    debugPrint('AI 챗봇 화면으로 이동');
  }

  void _onBeginnerChatTap() {
    // TODO: 초보자 채팅 화면으로 이동
    debugPrint('초보자 채팅 화면으로 이동');
  }

  void _onCompanionTap(RecommendedCompanionEntity companion) {
    // 클릭 기록
    ref.read(companionRecommendationNotifierProvider.notifier).recordClick(companion.id);
    // TODO: 동행 상세 화면으로 이동 (companion.matchingRate 사용 가능)
    debugPrint('동행 상세 화면으로 이동: ${companion.title}, 매칭률: ${companion.matchingRateDisplay}');
  }

  void _onViewAllCompanionsTap() {
    // TODO: 동행 목록 화면으로 이동
    debugPrint('동행 목록 화면으로 이동');
  }

  void _onFloatingButtonTap() {
    // TODO: 동행 모집 생성 화면으로 이동
    debugPrint('동행 모집 생성 화면으로 이동');
  }

  /// 추천 동행 섹션 빌드
  Widget _buildRecommendationSection() {
    final authState = ref.watch(authNotifierProvider);
    final surveyCompleted = authState.valueOrNull?.companionSurveyCompleted ?? false;

    // 설문 미완료 시 온보딩 안내 표시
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
  void _onOnboardingTap() {
    // TODO: 온보딩/설문 화면으로 이동
    debugPrint('온보딩 화면으로 이동');
    // Navigator.push(context, MaterialPageRoute(builder: (_) => OnboardingScreen()));
  }
}
