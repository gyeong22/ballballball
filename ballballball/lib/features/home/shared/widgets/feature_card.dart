import 'package:flutter/material.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';

/// 피처 카드 타입
enum FeatureCardType {
  /// 알쓸야잡 (민트/청록 계열)
  baseballTips,

  /// 초보자 채팅 (핑크 계열)
  beginnerChat,

  /// 순위 (민트 계열)
  ranking,

  /// 티켓 저장 (핑크 계열)
  ticketStorage,

  /// 내 기록 (핑크 계열)
  myRecord,

  /// 커스텀
  custom,
}

/// 피처 카드 위젯
///
/// 홈 화면에서 알쓸야잡, 초보자 채팅 등의 피처를 표시하는 카드입니다.
///
/// 사용 예시:
/// ```dart
/// FeatureCard(
///   type: FeatureCardType.baseballTips,
///   title: '알쓸야잡',
///   subtitle: '그래서 보크가\n뭐라고?',
///   onTap: () => _navigateToBaseballTips(),
/// )
/// ```
class FeatureCard extends StatelessWidget {
  /// 피처 카드 타입
  final FeatureCardType type;

  /// 제목
  final String title;

  /// 부제목 (선택)
  final String? subtitle;

  /// 우측 하단 이미지 위젯 (선택)
  final Widget? image;

  /// 탭 콜백
  final VoidCallback? onTap;

  /// 커스텀 배경색 (type이 custom일 때 사용)
  final Color? backgroundColor;

  /// 카드 너비 (기본: 170)
  final double width;

  /// 카드 높이 (기본: 130)
  final double height;

  /// subtitle bold 여부 (기본: true)
  final bool subtitleBold;

  const FeatureCard({
    super.key,
    required this.type,
    required this.title,
    this.subtitle,
    this.image,
    this.onTap,
    this.backgroundColor,
    this.width = 170,
    this.height = 130,
    this.subtitleBold = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: _getBackgroundColor(),
          borderRadius: BorderRadius.circular(10),
          border: _hasBorder()
              ? Border.all(
                  color: const Color(0xFFF4F4F4),
                  width: 1,
                )
              : null,
        ),
        child: Stack(
          children: [
            // 텍스트 컨텐츠
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: KBODiaGothicTextStyle.bold(
                      fontSize: 16,
                      color: AppColorStyles.black,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      subtitle!,
                      style: subtitleBold
                          ? KBODiaGothicTextStyle.bold(
                              fontSize: 16,
                              color: AppColorStyles.black,
                            )
                          : KBODiaGothicTextStyle.medium(
                              fontSize: 16,
                              color: AppColorStyles.black,
                            ),
                    ),
                  ],
                ],
              ),
            ),

            // 우측 하단 이미지
            if (image != null)
              Positioned(
                right: 0,
                bottom: 0,
                child: image!,
              ),
          ],
        ),
      ),
    );
  }

  Color _getBackgroundColor() {
    if (backgroundColor != null) return backgroundColor!;

    switch (type) {
      case FeatureCardType.baseballTips:
      case FeatureCardType.ranking:
        return const Color(0xFFEBFFFC); // 민트
      case FeatureCardType.beginnerChat:
      case FeatureCardType.ticketStorage:
      case FeatureCardType.myRecord:
        return const Color(0xFFFFE1E7); // 핑크
      case FeatureCardType.custom:
        return AppColorStyles.white;
    }
  }

  bool _hasBorder() {
    switch (type) {
      case FeatureCardType.beginnerChat:
      case FeatureCardType.ticketStorage:
      case FeatureCardType.myRecord:
        return true;
      default:
        return false;
    }
  }
}

/// 알쓸야잡 카드 (프리셋)
class BaseballTipsCard extends StatelessWidget {
  final VoidCallback? onTap;
  final String subtitle;

  const BaseballTipsCard({
    super.key,
    this.onTap,
    this.subtitle = '그래서 보크가\n뭐라고?',
  });

  @override
  Widget build(BuildContext context) {
    return FeatureCard(
      type: FeatureCardType.baseballTips,
      title: '알쓸야잡',
      subtitle: subtitle,
      subtitleBold: false,
      onTap: onTap,
    );
  }
}

/// 초보자 채팅 카드 (프리셋)
class BeginnerChatCard extends StatelessWidget {
  final VoidCallback? onTap;
  final Widget? mascotImage;

  const BeginnerChatCard({
    super.key,
    this.onTap,
    this.mascotImage,
  });

  @override
  Widget build(BuildContext context) {
    return FeatureCard(
      type: FeatureCardType.beginnerChat,
      title: '궁금한걸 물어봐',
      subtitle: '초보자 채팅',
      image: mascotImage ?? _buildDefaultMascot(),
      onTap: onTap,
    );
  }

  Widget _buildDefaultMascot() {
    return SizedBox(
      width: 78,
      height: 79,
      child: Image.asset(
        'assets/images/ball.png',
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

/// 순위 카드 (프리셋)
class RankingCard extends StatelessWidget {
  final VoidCallback? onTap;
  final String teamName;

  const RankingCard({
    super.key,
    this.onTap,
    this.teamName = 'KIA',
  });

  @override
  Widget build(BuildContext context) {
    return FeatureCard(
      type: FeatureCardType.ranking,
      title: '순위',
      subtitle: '오늘의 $teamName\n순위는?',
      subtitleBold: false,
      onTap: onTap,
    );
  }
}

/// 티켓 저장 카드 (프리셋)
class TicketStorageCard extends StatelessWidget {
  final VoidCallback? onTap;

  const TicketStorageCard({
    super.key,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 167,
        height: 130,
        decoration: BoxDecoration(
          color: const Color(0xFFFFE1E7),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: const Color(0xFFF4F4F4),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 제목
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Text(
                '오늘도 직관!',
                style: KBODiaGothicTextStyle.bold(
                  fontSize: 16,
                  color: AppColorStyles.black,
                ),
              ),
            ),
            // 부제목
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Text(
                '티켓 저장하기',
                style: KBODiaGothicTextStyle.bold(
                  fontSize: 16,
                  color: AppColorStyles.black,
                ),
              ),
            ),
            const Spacer(),
            // 티켓 스캔 아이콘
            Center(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SizedBox(
                  width: 44,
                  height: 36,
                  child: CustomPaint(
                    painter: _TicketScanIconPainter(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 티켓 스캔 아이콘 페인터
class _TicketScanIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final double cornerLength = 10;
    final double r = 4; // 코너 라운드 반지름
    final double w = size.width;
    final double h = size.height;

    // 좌상단 코너
    canvas.drawLine(Offset(0, cornerLength), Offset(0, r), paint);
    canvas.drawArc(Rect.fromLTWH(0, 0, r * 2, r * 2), 3.14159, 1.5708, false, paint);
    canvas.drawLine(Offset(r, 0), Offset(cornerLength, 0), paint);

    // 우상단 코너
    canvas.drawLine(Offset(w - cornerLength, 0), Offset(w - r, 0), paint);
    canvas.drawArc(Rect.fromLTWH(w - r * 2, 0, r * 2, r * 2), -1.5708, 1.5708, false, paint);
    canvas.drawLine(Offset(w, r), Offset(w, cornerLength), paint);

    // 좌하단 코너
    canvas.drawLine(Offset(0, h - cornerLength), Offset(0, h - r), paint);
    canvas.drawArc(Rect.fromLTWH(0, h - r * 2, r * 2, r * 2), 3.14159, -1.5708, false, paint);
    canvas.drawLine(Offset(r, h), Offset(cornerLength, h), paint);

    // 우하단 코너
    canvas.drawLine(Offset(w - cornerLength, h), Offset(w - r, h), paint);
    canvas.drawArc(Rect.fromLTWH(w - r * 2, h - r * 2, r * 2, r * 2), 1.5708, -1.5708, false, paint);
    canvas.drawLine(Offset(w, h - r), Offset(w, h - cornerLength), paint);

    // 중앙 가로선
    canvas.drawLine(Offset(8, h / 2), Offset(w - 8, h / 2), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// 내 기록 카드 (프리셋)
class MyRecordCard extends StatelessWidget {
  final VoidCallback? onTap;

  const MyRecordCard({
    super.key,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FeatureCard(
      type: FeatureCardType.myRecord,
      title: '내 기록은?',
      subtitle: '내 직관 기록\n확인하기',
      onTap: onTap,
    );
  }
}
