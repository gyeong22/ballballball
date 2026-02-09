import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/theme/app_color_styles.dart';

part 'chatbot_state.freezed.dart';

/// 챗봇 모드
enum ChatbotMode {
  bolbol,  // 뽈뽈이 (기본)
  dohyun,  // 도현이
}

/// 챗봇 모드 확장 – 테마 값 포함
extension ChatbotModeExtension on ChatbotMode {
  bool get isBolbol => this == ChatbotMode.bolbol;
  bool get isDohyun => this == ChatbotMode.dohyun;

  // ── 텍스트 ──
  String get displayName => isBolbol ? '뽈뽈이' : '도현이';

  String get botName => isBolbol ? '뽈뽈이' : 'dohyun';

  String get imagePath => isBolbol
      ? 'assets/images/ballball_bet_front.png'
      : 'assets/images/dohyun_chatbot.png';

  String get hintText => isBolbol
      ? '야구에 대해 물어보세요'
      : '도현이에게 물어보세요';

  String get emptyMessage => isBolbol
      ? '안녕! 나는 뽈뽈이야!\n야구에 대해 궁금한 거 물어봐~'
      : '안녕! 나는 도현이야!\n무엇이든 물어봐~';

  String get modeDescription => isBolbol
      ? '야구에 대해 물어보세요'
      : '도현이에게 무엇이든 물어보세요';

  // ── 색상 ──
  /// 화면 배경색
  Color get backgroundColor => isBolbol
      ? AppColorStyles.gray5
      : const Color(0xFFF7F8FA);

  /// 앱바 배경색
  Color get appBarColor => AppColorStyles.white;

  /// 입력 영역 배경색
  Color get inputAreaColor => isBolbol
      ? AppColorStyles.white
      : const Color(0xFFF7F8FA);

  /// 모드 대표 색 (버튼/선택 강조용)
  Color get accentColor => isBolbol
      ? AppColorStyles.primary100
      : const Color(0xFF8ECDF6);

  /// 봇 말풍선 배경
  Color get botBubbleColor => isBolbol
      ? AppColorStyles.white
      : const Color(0xFFF2F3F5);

  /// 내 말풍선 배경
  Color get meBubbleColor => isBolbol
      ? AppColorStyles.primary100
      : const Color(0xFFFFD6E4);

  /// 내 말풍선 텍스트
  Color get meTextColor => isBolbol
      ? AppColorStyles.white
      : const Color(0xFF2B2B2B);

  /// 봇 텍스트
  Color get botTextColor => AppColorStyles.textPrimary;

  // ── 위젯 ──
  Widget appBarIcon() {
    if (isBolbol) {
      return Image.asset(imagePath, width: 32, height: 32);
    }

    return const SizedBox.shrink();
  }

  Widget botAvatar({double size = 40}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: accentColor.withValues(alpha: 0.18),
        shape: BoxShape.circle,
      ),
      child: ClipOval(
        child: Image.asset(
          imagePath,
          fit: BoxFit.cover,
          alignment: isBolbol ? Alignment.center : Alignment.topCenter,
        ),
      ),
    );
  }

  Widget selectorIcon() {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: accentColor.withValues(alpha: 0.18),
        shape: BoxShape.circle,
      ),
      child: isBolbol
          ? ClipOval(
        child: Image.asset(imagePath, fit: BoxFit.cover),
      )
          : Icon(Icons.smart_toy, size: 24, color: accentColor),
    );
  }
}

/// 챗봇 메시지 타입
enum ChatbotMessageType {
  text,    // 일반 텍스트
  chatbot, // 챗봇 응답
  system,  // 시스템 메시지
}

/// 챗봇 메시지 엔티티
class ChatbotMessage {
  final int id;
  final String content;
  final bool isMe;
  final ChatbotMessageType type;
  final DateTime createdAt;

  ChatbotMessage({
    required this.id,
    required this.content,
    required this.isMe,
    required this.type,
    required this.createdAt,
  });

  /// 시간 표시 (오전/오후 HH:mm)
  String get timeDisplay {
    final hour = createdAt.hour;
    final minute = createdAt.minute.toString().padLeft(2, '0');
    final period = hour < 12 ? '오전' : '오후';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '$period $displayHour:$minute';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ChatbotMessage && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

/// 챗봇 화면 상태
@freezed
class ChatbotState with _$ChatbotState {
  const factory ChatbotState.initial() = ChatbotInitial;
  const factory ChatbotState.loading() = ChatbotLoading;
  const factory ChatbotState.loaded({
    required int roomId,
    required List<ChatbotMessage> messages,
    @Default(false) bool isSending,
  }) = ChatbotLoaded;
  const factory ChatbotState.error({required String message}) = ChatbotError;
}
