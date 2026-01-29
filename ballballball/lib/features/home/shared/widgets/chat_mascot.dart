import 'package:flutter/material.dart';

/// AI 채팅 마스코트 위젯
///
/// 홈 화면 우측 하단에 표시되는 AI 채팅 마스코트 아이콘입니다.
///
/// 사용 예시:
/// ```dart
/// Stack(
///   children: [
///     // 다른 컨텐츠들...
///     Positioned(
///       right: 0,
///       bottom: 0,
///       child: ChatMascot(
///         onTap: () => _navigateToAIChat(),
///       ),
///     ),
///   ],
/// )
/// ```
class ChatMascot extends StatelessWidget {
  /// 탭 콜백
  final VoidCallback? onTap;

  /// 마스코트 크기 (기본: 144)
  final double size;

  /// 배경 원 크기 비율 (기본: 80/144)
  final double circleRatio;

  const ChatMascot({
    super.key,
    this.onTap,
    this.size = 144,
    this.circleRatio = 80 / 144,
  });

  @override
  Widget build(BuildContext context) {
    final double circleSize = size * circleRatio;
    final double circleOffset = (size - circleSize) / 2;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          children: [
            // 흰색 원형 배경 (그림자 포함)
            Positioned(
              left: circleOffset,
              bottom: circleOffset * 0.3, // 살짝 아래로
              child: Container(
                width: circleSize,
                height: circleSize,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.25),
                      blurRadius: 4,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
              ),
            ),
            // 마스코트 이미지
            Positioned.fill(
              child: Image.asset(
                'assets/images/ballball_chat.png',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  // 이미지 로드 실패 시 플레이스홀더
                  return Center(
                    child: Icon(
                      Icons.smart_toy,
                      size: size * 0.5,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 작은 크기의 채팅 마스코트 (카드 내부용)
class ChatMascotSmall extends StatelessWidget {
  final VoidCallback? onTap;

  const ChatMascotSmall({
    super.key,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ChatMascot(
      onTap: onTap,
      size: 80,
    );
  }
}
