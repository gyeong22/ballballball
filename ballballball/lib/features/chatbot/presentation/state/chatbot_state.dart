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
  // ── 텍스트 ──
  String get displayName => this == ChatbotMode.bolbol ? '뽈뽈이' : '도현이';

  String get botName => this == ChatbotMode.bolbol ? '뽈뽈이' : 'dohyun';

  String get imagePath => this == ChatbotMode.bolbol
      ? 'assets/images/ballball_bet_front.png'
      : 'assets/images/dohyun_chatbot.png';

  String get hintText => this == ChatbotMode.bolbol
      ? '야구에 대해 물어보세요'
      : '도현이에게 물어보세요';

  String get emptyMessage => this == ChatbotMode.bolbol
      ? '안녕! 나는 뽈뽈이야!\n야구에 대해 궁금한 거 물어봐~'
      : '안녕! 나는 도현이야!\n무엇이든 물어봐~';

  String get modeDescription => this == ChatbotMode.bolbol
      ? '야구에 대해 물어보세요'
      : '도현이에게 무엇이든 물어보세요';

  // ── 색상 ──
  Color get accentColor => this == ChatbotMode.bolbol
      ? AppColorStyles.primary100
      : Colors.purple;

  Color get botBubbleColor => this == ChatbotMode.bolbol
      ? AppColorStyles.white
      : const Color(0xFFF6F0FF);

  Color get meBubbleColor => this == ChatbotMode.bolbol
      ? AppColorStyles.primary100
      : Colors.purple;

  Color get meTextColor => AppColorStyles.white;

  Color get botTextColor => AppColorStyles.textPrimary;

  // ── 위젯 ──
  Widget appBarIcon() {
    if (this == ChatbotMode.bolbol) {
      return Image.asset(imagePath, width: 32, height: 32);
    }
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: accentColor.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.smart_toy, size: 20, color: accentColor),
    );
  }

  Widget botAvatar({double size = 40}) {
    if (this == ChatbotMode.bolbol) {
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: accentColor.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: ClipOval(
          child: Image.asset(imagePath, fit: BoxFit.cover),
        ),
      );
    }
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: accentColor.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.smart_toy, size: size * 0.6, color: accentColor),
    );
  }

  Widget selectorIcon() {
    if (this == ChatbotMode.bolbol) {
      return Image.asset(imagePath, width: 40, height: 40);
    }
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: accentColor.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.smart_toy, size: 24, color: accentColor),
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
