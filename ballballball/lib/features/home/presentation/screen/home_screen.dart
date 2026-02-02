import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../companion/domain/companion_list/companion_status.dart';
import '../widgets/home_app_bar.dart';
import '../widgets/news_card.dart';
import '../widgets/home_button.dart';
import '../widgets/floating_button.dart';
import '../widgets/recommendation_companion_card.dart';
import 'package:flutter/cupertino.dart';

/// 홈 화면
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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

  // 임시 추천 동행 데이터
  final List<RecommendedCompanionEntity> _companions = [
    RecommendedCompanionEntity(
      id: 1,
      title: '잠실 LG 홈경기 같이 봐요',
      content: '잠실에서 LG 홈경기 같이 보실 분 구합니다!',
      tagNames: ['LG', '잠실', '직관'],
      currentParticipants: 2,
      maxParticipants: 4,
      profileImg: '',
      userId: '1',
      username: '야구팬1',
      ageGroup: '20대',
      gender: '남성',
      status: CompanionStatus.open,
      matchingRate: 0.92,
    ),
    RecommendedCompanionEntity(
      id: 2,
      title: '사직 롯데 원정 갈 분',
      content: '사직 원정 같이 가실 분 구해요',
      tagNames: ['롯데', '사직', '원정'],
      currentParticipants: 1,
      maxParticipants: 3,
      profileImg: '',
      userId: '2',
      username: '야구팬2',
      ageGroup: '30대',
      gender: '여성',
      status: CompanionStatus.open,
      matchingRate: 0.85,
    ),
    RecommendedCompanionEntity(
      id: 3,
      title: '고척돔 키움 경기 직관',
      content: '고척돔에서 키움 경기 봐요',
      tagNames: ['키움', '고척돔'],
      currentParticipants: 3,
      maxParticipants: 5,
      profileImg: '',
      userId: '3',
      username: '야구팬3',
      ageGroup: '20대',
      gender: '남성',
      status: CompanionStatus.open,
      matchingRate: 0.78,
    ),
  ];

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
            RecommendationCompanionList(
              title: '추천 동행',
              companions: _companions,
              onItemTap: _onCompanionTap,
              onViewAllTap: _onViewAllCompanionsTap,
            ),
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
}
