import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import 'section_header.dart';

/// 밸런스 게임 선택지 데이터
class BalanceOption {
  /// 선택지 텍스트
  final String text;

  /// 선택 여부
  final bool isSelected;

  /// 투표 수 (결과 표시용)
  final int? voteCount;

  /// 투표 비율 (결과 표시용, 0.0 ~ 1.0)
  final double? voteRatio;

  const BalanceOption({
    required this.text,
    this.isSelected = false,
    this.voteCount,
    this.voteRatio,
  });
}

/// 밸런스 게임 카드 위젯
///
/// 홈 화면에서 밸런스 게임(투표)을 표시하는 카드입니다.
///
/// 사용 예시:
/// ```dart
/// BalanceGameCard(
///   question: 'Q. 내가 직관을 간다면?',
///   optionA: BalanceOption(text: '1안타 0득점\n완봉패 직관'),
///   optionB: BalanceOption(text: '끝내기 역전타\n직관', isSelected: true),
///   onOptionATap: () => _selectOptionA(),
///   onOptionBTap: () => _selectOptionB(),
///   onVoteTap: () => _submitVote(),
///   onViewAllTap: () => _navigateToBalanceGameList(),
/// )
/// ```
class BalanceGameCard extends StatelessWidget {
  /// 질문 텍스트
  final String question;

  /// 선택지 A
  final BalanceOption optionA;

  /// 선택지 B
  final BalanceOption optionB;

  /// 선택지 A 탭 콜백
  final VoidCallback? onOptionATap;

  /// 선택지 B 탭 콜백
  final VoidCallback? onOptionBTap;

  /// 투표하기 버튼 탭 콜백
  final VoidCallback? onVoteTap;

  /// 전체보기 탭 콜백
  final VoidCallback? onViewAllTap;

  /// 투표 완료 여부 (true면 결과 표시)
  final bool hasVoted;

  const BalanceGameCard({
    super.key,
    required this.question,
    required this.optionA,
    required this.optionB,
    this.onOptionATap,
    this.onOptionBTap,
    this.onVoteTap,
    this.onViewAllTap,
    this.hasVoted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFDFDFD),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 헤더
            SectionHeader(
              title: '오늘의 밸런스 게임',
              onViewAllTap: onViewAllTap,
            ),
            const SizedBox(height: 11),

            // 질문
            Text(
              question,
              style: KBODiaGothicTextStyle.medium(
                fontSize: 16,
                color: AppColorStyles.black,
              ),
            ),
            const SizedBox(height: 12),

            // 선택지들
            Row(
              children: [
                Expanded(
                  child: _buildOptionButton(
                    option: optionA,
                    defaultColor: AppColorStyles.white,
                    onTap: onOptionATap,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildOptionButton(
                    option: optionB,
                    defaultColor: const Color(0xFFF4F4F4),
                    onTap: onOptionBTap,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // 투표하기 버튼
            _buildVoteButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionButton({
    required BalanceOption option,
    required Color defaultColor,
    VoidCallback? onTap,
  }) {
    final bool isSelected = option.isSelected;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 72,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFF4F4F4) : defaultColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: const Color(0xFFF4F4F4),
            width: 1,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              option.text,
              textAlign: TextAlign.center,
              style: KBODiaGothicTextStyle.medium(
                fontSize: 16,
                color: AppColorStyles.black,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildVoteButton() {
    return SizedBox(
      width: double.infinity,
      height: 40,
      child: ElevatedButton(
        onPressed: onVoteTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF0096E9),
          foregroundColor: AppColorStyles.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '투표하기',
              style: PretendardTextStyle.semiBold(
                fontSize: 16,
                color: AppColorStyles.white,
              ),
            ),
            const SizedBox(width: 9),
            const Icon(
              Icons.arrow_forward,
              size: 20,
              color: AppColorStyles.white,
            ),
          ],
        ),
      ),
    );
  }
}
