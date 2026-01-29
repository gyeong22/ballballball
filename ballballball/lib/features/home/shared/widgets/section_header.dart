import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';

/// 섹션 헤더 위젯 (제목 + 전체보기)
///
/// 홈 화면의 각 섹션 상단에 사용되는 헤더입니다.
///
/// 사용 예시:
/// ```dart
/// SectionHeader(
///   title: '오늘의 밸런스 게임',
///   onViewAllTap: () => _navigateToBalanceGameList(),
/// )
/// ```
class SectionHeader extends StatelessWidget {
  /// 섹션 제목
  final String title;

  /// 전체보기 버튼 탭 콜백 (null이면 전체보기 버튼 숨김)
  final VoidCallback? onViewAllTap;

  /// 전체보기 텍스트 (기본: '전체보기')
  final String viewAllText;

  /// 제목 폰트 크기 (기본: 16)
  final double titleFontSize;

  /// 좌우 패딩 (기본: 0)
  final EdgeInsets padding;

  const SectionHeader({
    super.key,
    required this.title,
    this.onViewAllTap,
    this.viewAllText = '전체보기',
    this.titleFontSize = 16,
    this.padding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: KBODiaGothicTextStyle.bold(
              fontSize: titleFontSize,
              color: AppColorStyles.black,
            ),
          ),
          if (onViewAllTap != null)
            GestureDetector(
              onTap: onViewAllTap,
              child: Text(
                viewAllText,
                style: KBODiaGothicTextStyle.medium(
                  fontSize: 14,
                  color: const Color(0xFFBBB9B9),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
