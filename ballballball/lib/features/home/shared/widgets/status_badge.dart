import 'package:flutter/material.dart';
import '../../../../core/theme/app_fonts.dart';

/// 경기 상태 타입
enum GameStatus {
  /// 경기 예정
  scheduled,

  /// 경기 중
  inProgress,

  /// 경기 종료
  finished,

  /// 경기 취소
  cancelled,
}

/// 경기 상태 배지 위젯
///
/// 경기 상태(경기예정, 경기중 등)를 표시하는 배지입니다.
///
/// 사용 예시:
/// ```dart
/// StatusBadge(
///   status: GameStatus.inProgress,
/// )
/// ```
class StatusBadge extends StatelessWidget {
  /// 경기 상태
  final GameStatus status;

  /// 커스텀 텍스트 (null이면 상태에 따른 기본 텍스트 사용)
  final String? customText;

  const StatusBadge({
    super.key,
    required this.status,
    this.customText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        customText ?? _statusText,
        style: KBODiaGothicTextStyle.medium(
          fontSize: 11,
          color: _textColor,
        ),
      ),
    );
  }

  String get _statusText {
    switch (status) {
      case GameStatus.scheduled:
        return '경기예정';
      case GameStatus.inProgress:
        return '경기중';
      case GameStatus.finished:
        return '경기종료';
      case GameStatus.cancelled:
        return '경기취소';
    }
  }

  Color get _backgroundColor {
    switch (status) {
      case GameStatus.scheduled:
        return const Color(0xFFD9D9D9);
      case GameStatus.inProgress:
        return const Color(0xFFFF5656);
      case GameStatus.finished:
        return const Color(0xFF9E9E9E);
      case GameStatus.cancelled:
        return const Color(0xFF6C6767);
    }
  }

  Color get _textColor {
    switch (status) {
      case GameStatus.scheduled:
        return const Color(0xFF6C6767);
      case GameStatus.inProgress:
        return Colors.white;
      case GameStatus.finished:
        return Colors.white;
      case GameStatus.cancelled:
        return Colors.white;
    }
  }
}
