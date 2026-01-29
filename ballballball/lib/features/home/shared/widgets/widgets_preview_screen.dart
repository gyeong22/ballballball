import 'package:flutter/material.dart';
import 'home_widgets.dart';

/// 홈 위젯 프리뷰 화면
///
/// 모든 홈 화면 공용 위젯들을 미리볼 수 있는 화면입니다.
/// 개발/테스트 용도로 사용합니다.
class HomeWidgetsPreviewScreen extends StatefulWidget {
  const HomeWidgetsPreviewScreen({super.key});

  @override
  State<HomeWidgetsPreviewScreen> createState() =>
      _HomeWidgetsPreviewScreenState();
}

class _HomeWidgetsPreviewScreenState extends State<HomeWidgetsPreviewScreen> {
  int _selectedBalanceOption = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      appBar: HomeAppBar(
        showNotificationBadge: true,
        onNotificationTap: () {
          _showSnackBar('알림 버튼 클릭');
        },
        onChatTap: () {
          _showSnackBar('채팅 버튼 클릭');
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ==================== 경기 일정 카드 ====================
            _buildSectionTitle('경기 일정 카드 (경기 예정)'),
            const SizedBox(height: 8),
            _buildGameScheduleContainer(
              title: '오늘의 KIA 경기일정은?',
              child: GameScheduleCard(
                homeTeam: 'KIA',
                awayTeam: 'SSG',
                homePitcher: '양현종',
                awayPitcher: '앤더슨',
                homeScore: 0,
                awayScore: 0,
                stadium: '문학 구장',
                gameTime: '18:00',
                status: GameStatus.scheduled,
                onTap: () => _showSnackBar('경기 카드 클릭'),
              ),
            ),

            const SizedBox(height: 24),

            // ==================== 경기 일정 카드 (경기중) ====================
            _buildSectionTitle('경기 일정 카드 (경기중)'),
            const SizedBox(height: 8),
            _buildGameScheduleContainer(
              title: '오늘의 KIA 경기일정은?',
              child: GameScheduleCard(
                homeTeam: 'KIA',
                awayTeam: 'SSG',
                homePitcher: '양현종',
                awayPitcher: '앤더슨',
                homeScore: 3,
                awayScore: 0,
                stadium: '문학 구장',
                inning: '2회초',
                status: GameStatus.inProgress,
                isSelected: true,
                onTap: () => _showSnackBar('경기 카드 클릭'),
              ),
            ),

            const SizedBox(height: 24),

            // ==================== 가로 스크롤 경기 카드 ====================
            _buildSectionTitle('가로 스크롤 경기 카드 (KBO 전체)'),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFF4F4F4)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.fromLTRB(16, 16, 16, 12),
                    child: Text(
                      '오늘의 KBO 경기일정은?',
                      style: TextStyle(
                        fontFamily: 'KBODiaGothic',
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 145,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      children: [
                        GameScheduleCard(
                          homeTeam: 'KIA',
                          awayTeam: 'SSG',
                          homePitcher: '양현종',
                          awayPitcher: '앤더슨',
                          homeScore: 0,
                          awayScore: 0,
                          stadium: '문학구장',
                          gameTime: '18:00',
                          status: GameStatus.scheduled,
                          isCompact: true,
                        ),
                        const SizedBox(width: 12),
                        GameScheduleCard(
                          homeTeam: 'KIA',
                          awayTeam: 'SSG',
                          homePitcher: '양현종',
                          awayPitcher: '앤더슨',
                          homeScore: 3,
                          awayScore: 0,
                          stadium: '문학구장',
                          inning: '2회초',
                          status: GameStatus.inProgress,
                          isCompact: true,
                          isSelected: true,
                        ),
                        const SizedBox(width: 12),
                        GameScheduleCard(
                          homeTeam: 'LG',
                          awayTeam: '두산',
                          homePitcher: '켈리',
                          awayPitcher: '곽빈',
                          homeScore: 5,
                          awayScore: 2,
                          stadium: '잠실구장',
                          status: GameStatus.finished,
                          isCompact: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ==================== 피처 카드 ====================
            _buildSectionTitle('피처 카드'),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: BaseballTipsCard(
                    onTap: () => _showSnackBar('알쓸야잡 클릭'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: BeginnerChatCard(
                    onTap: () => _showSnackBar('초보자 채팅 클릭'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: RankingCard(
                    teamName: 'KIA',
                    onTap: () => _showSnackBar('순위 클릭'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TicketStorageCard(
                    onTap: () => _showSnackBar('티켓 저장 클릭'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: MyRecordCard(
                    onTap: () => _showSnackBar('내 기록 클릭'),
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(child: SizedBox()),
              ],
            ),

            const SizedBox(height: 24),

            // ==================== 밸런스 게임 카드 ====================
            _buildSectionTitle('밸런스 게임 카드'),
            const SizedBox(height: 8),
            BalanceGameCard(
              question: 'Q. 내가 직관을 간다면?',
              optionA: BalanceOption(
                text: '1안타 0득점\n완봉패 직관',
                isSelected: _selectedBalanceOption == 0,
              ),
              optionB: BalanceOption(
                text: '끝내기 역전타\n직관',
                isSelected: _selectedBalanceOption == 1,
              ),
              onOptionATap: () {
                setState(() => _selectedBalanceOption = 0);
              },
              onOptionBTap: () {
                setState(() => _selectedBalanceOption = 1);
              },
              onVoteTap: () {
                if (_selectedBalanceOption >= 0) {
                  _showSnackBar('투표 완료!');
                } else {
                  _showSnackBar('선택지를 먼저 선택해주세요');
                }
              },
              onViewAllTap: () => _showSnackBar('전체보기 클릭'),
            ),

            const SizedBox(height: 24),

            // ==================== 인기 게시글 ====================
            _buildSectionTitle('인기 게시글'),
            const SizedBox(height: 8),
            PopularPostsSection(
              posts: const [
                PopularPostData(
                  title: '방금 내가 본게 현실일까',
                  likeCount: 10,
                  commentCount: 2,
                ),
                PopularPostData(
                  title: '김도영 홈런',
                  likeCount: 5,
                  commentCount: 2,
                ),
                PopularPostData(
                  title: '도루욕심내지말고 잘쳐라',
                  likeCount: 5,
                  commentCount: 2,
                ),
              ],
              onViewAllTap: () => _showSnackBar('인기 게시글 전체보기'),
              onPostTap: (index) => _showSnackBar('게시글 $index 클릭'),
            ),

            const SizedBox(height: 24),

            // ==================== 뉴스 섹션 ====================
            _buildSectionTitle('뉴스 섹션'),
            const SizedBox(height: 8),
            NewsSection(
              teamName: '기아',
              featuredNews: const [
                NewsData(
                  title: "'누가 먼저 핸들 꺾나?' 조상우와 KIA, 캠프 명단 제외...",
                  imageUrl: null,
                ),
                NewsData(
                  title: 'KIA 타이거즈, 25일부터 일본서 스프링캠프',
                  imageUrl: null,
                ),
              ],
              newsList: const [
                NewsData(title: '[오피셜] KIA, FA 특급 불펜 끝내 사라졌다! 日 스프링캠프 참가...'),
                NewsData(title: '[오피셜] KIA, FA 특급 불펜 끝내 사라졌다! 日 스프링캠프 참가...'),
                NewsData(title: '[오피셜] KIA, FA 특급 불펜 끝내 사라졌다! 日 스프링캠프 참가...'),
                NewsData(title: '[오피셜] KIA, FA 특급 불펜 끝내 사라졌다! 日 스프링캠프 참가...'),
              ],
              onNewsTap: (news) => _showSnackBar('뉴스 클릭: ${news.title}'),
            ),

            const SizedBox(height: 24),

            // ==================== AI 채팅 마스코트 ====================
            _buildSectionTitle('AI 채팅 마스코트'),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      ChatMascot(
                        onTap: () => _showSnackBar('AI 채팅 마스코트 클릭'),
                      ),
                      const SizedBox(height: 8),
                      const Text('기본 (144px)', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  Column(
                    children: [
                      ChatMascotSmall(
                        onTap: () => _showSnackBar('작은 마스코트 클릭'),
                      ),
                      const SizedBox(height: 8),
                      const Text('작은 크기 (80px)', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ==================== 상태 배지 ====================
            _buildSectionTitle('상태 배지'),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Wrap(
                spacing: 12,
                runSpacing: 8,
                children: [
                  StatusBadge(status: GameStatus.scheduled),
                  StatusBadge(status: GameStatus.inProgress),
                  StatusBadge(status: GameStatus.finished),
                  StatusBadge(status: GameStatus.cancelled),
                ],
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: Color(0xFF666666),
      ),
    );
  }

  Widget _buildGameScheduleContainer({
    required String title,
    required Widget child,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFF4F4F4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Text(
              title,
              style: const TextStyle(
                fontFamily: 'KBODiaGothic',
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: child,
          ),
        ],
      ),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
