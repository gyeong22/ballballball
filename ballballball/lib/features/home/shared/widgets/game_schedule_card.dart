import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import 'status_badge.dart';

/// 경기 일정 카드 위젯
///
/// 홈 화면에서 경기 일정을 표시하는 카드입니다.
/// 단일 경기 카드와 가로 스크롤 리스트 내 카드 두 가지 형태로 사용 가능합니다.
///
/// 사용 예시:
/// ```dart
/// GameScheduleCard(
///   homeTeam: 'KIA',
///   awayTeam: 'SSG',
///   homeScore: 3,
///   awayScore: 0,
///   homePitcher: '양현종',
///   awayPitcher: '앤더슨',
///   stadium: '문학구장',
///   gameTime: '18:00',
///   status: GameStatus.inProgress,
///   inning: '2회초',
///   onTap: () => _navigateToGameDetail(),
/// )
/// ```
class GameScheduleCard extends StatelessWidget {
  /// 홈팀 이름
  final String homeTeam;

  /// 원정팀 이름
  final String awayTeam;

  /// 홈팀 점수
  final int? homeScore;

  /// 원정팀 점수
  final int? awayScore;

  /// 홈팀 선발 투수
  final String? homePitcher;

  /// 원정팀 선발 투수
  final String? awayPitcher;

  /// 경기장
  final String stadium;

  /// 경기 시간 (예: '18:00')
  final String? gameTime;

  /// 현재 이닝 (경기 중일 때, 예: '2회초')
  final String? inning;

  /// 경기 상태
  final GameStatus status;

  /// 카드 탭 콜백
  final VoidCallback? onTap;

  /// 선택된 상태 (테두리 강조)
  final bool isSelected;

  /// 컴팩트 모드 (가로 스크롤 리스트용)
  final bool isCompact;

  const GameScheduleCard({
    super.key,
    required this.homeTeam,
    required this.awayTeam,
    this.homeScore,
    this.awayScore,
    this.homePitcher,
    this.awayPitcher,
    required this.stadium,
    this.gameTime,
    this.inning,
    required this.status,
    this.onTap,
    this.isSelected = false,
    this.isCompact = false,
  });

  @override
  Widget build(BuildContext context) {
    // 컴팩트 모드일 때 패딩/폰트 크기 조정
    final double topPadding = isCompact ? 8 : 12;
    final double sidePadding = isCompact ? 8 : 12;
    final double gapAfterStatus = isCompact ? 4 : 8;
    final double teamGap = isCompact ? 2 : 4;
    final double dividerTopPadding = isCompact ? 8 : 12;
    final double stadiumVerticalPadding = isCompact ? 6 : 8;
    final double teamFontSize = isCompact ? 14 : 16;
    final double stadiumFontSize = isCompact ? 14 : 16;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: isCompact ? 158 : null,
        decoration: BoxDecoration(
          color: AppColorStyles.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFFF8D28)
                : const Color(0xFFD9D9D9),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 상단: 시간/이닝 + 상태 배지
            Padding(
              padding: EdgeInsets.fromLTRB(sidePadding, topPadding, sidePadding, gapAfterStatus),
              child: Row(
                children: [
                  Text(
                    status == GameStatus.inProgress
                        ? (inning ?? '')
                        : (gameTime ?? ''),
                    style: KBODiaGothicTextStyle.bold(
                      fontSize: 14,
                      color: AppColorStyles.black,
                    ),
                  ),
                  const SizedBox(width: 8),
                  StatusBadge(status: status),
                ],
              ),
            ),

            // 팀 정보
            Padding(
              padding: EdgeInsets.symmetric(horizontal: sidePadding),
              child: Column(
                children: [
                  // 홈팀
                  _buildTeamRow(
                    teamName: homeTeam,
                    pitcher: homePitcher,
                    score: homeScore,
                    isWinning: (homeScore ?? 0) > (awayScore ?? 0),
                    fontSize: teamFontSize,
                  ),
                  SizedBox(height: teamGap),
                  // 원정팀
                  _buildTeamRow(
                    teamName: awayTeam,
                    pitcher: awayPitcher,
                    score: awayScore,
                    isWinning: (awayScore ?? 0) > (homeScore ?? 0),
                    fontSize: teamFontSize,
                  ),
                ],
              ),
            ),

            // 구분선
            Padding(
              padding: EdgeInsets.only(top: dividerTopPadding),
              child: const Divider(
                height: 1,
                thickness: 1,
                color: Color(0xFFEBEBEB),
              ),
            ),

            // 경기장
            Padding(
              padding: EdgeInsets.symmetric(vertical: stadiumVerticalPadding),
              child: Text(
                stadium,
                style: KBODiaGothicTextStyle.light(
                  fontSize: stadiumFontSize,
                  color: AppColorStyles.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTeamRow({
    required String teamName,
    String? pitcher,
    int? score,
    bool isWinning = false,
    double fontSize = 16,
  }) {
    final bool isGameActive =
        status == GameStatus.inProgress || status == GameStatus.finished;
    final Color scoreColor = isWinning && isGameActive
        ? AppColorStyles.black
        : const Color(0xFF9E9E9E);
    final Color pitcherColor = isWinning && isGameActive
        ? const Color(0xFF131111)
        : const Color(0xFF9E9E9E);

    return Row(
      children: [
        // 팀명
        SizedBox(
          width: isCompact ? 38 : 45,
          child: Text(
            teamName,
            style: KBODiaGothicTextStyle.bold(
              fontSize: fontSize,
              color: AppColorStyles.black,
            ),
          ),
        ),
        SizedBox(width: isCompact ? 4 : 8),
        // 선발 투수
        if (pitcher != null)
          Expanded(
            child: Text(
              pitcher,
              style: KBODiaGothicTextStyle.light(
                fontSize: fontSize,
                color: pitcherColor,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        // 점수
        if (score != null)
          Text(
            score.toString(),
            style: KBODiaGothicTextStyle.light(
              fontSize: fontSize,
              color: scoreColor,
            ),
          ),
      ],
    );
  }
}

/// 경기 일정 섹션 위젯 (제목 포함)
///
/// 홈 화면에서 "오늘의 KIA 경기일정은?" 또는 "오늘의 KBO 경기일정은?" 섹션을 표시합니다.
///
/// 사용 예시:
/// ```dart
/// GameScheduleSection(
///   title: '오늘의 KIA 경기일정은?',
///   games: [...],
/// )
/// ```
class GameScheduleSection extends StatelessWidget {
  /// 섹션 제목
  final String title;

  /// 경기 목록
  final List<GameScheduleCard> games;

  /// 단일 경기 표시 여부 (false면 가로 스크롤 리스트)
  final bool isSingleGame;

  const GameScheduleSection({
    super.key,
    required this.title,
    required this.games,
    this.isSingleGame = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: const Color(0xFFF4F4F4),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 섹션 제목
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Text(
              title,
              style: KBODiaGothicTextStyle.bold(
                fontSize: 16,
                color: AppColorStyles.black,
              ),
            ),
          ),

          // 경기 카드들
          if (isSingleGame && games.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: games.first,
            )
          else
            SizedBox(
              height: 145,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                itemCount: games.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) => games[index],
              ),
            ),
        ],
      ),
    );
  }
}
