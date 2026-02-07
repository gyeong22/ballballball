import 'package:freezed_annotation/freezed_annotation.dart';

part 'chatbot_state.freezed.dart';

/// 챗봇 모드
enum ChatbotMode {
  bolbol,  // 뽈뽈이 (기본)
  dohyun,  // 도현이
}

/// 챗봇 모드 확장
extension ChatbotModeExtension on ChatbotMode {
  String get displayName {
    switch (this) {
      case ChatbotMode.bolbol:
        return '뽈뽈이';
      case ChatbotMode.dohyun:
        return '도현이';
    }
  }

  /// 백엔드 API에서 사용하는 봇 이름
  String get botName {
    switch (this) {
      case ChatbotMode.bolbol:
        return '뽈뽈이';
      case ChatbotMode.dohyun:
        return 'dohyun';
    }
  }

  String get imagePath {
    switch (this) {
      case ChatbotMode.bolbol:
        return 'assets/images/ballball_bet_front.png';
      case ChatbotMode.dohyun:
        return 'assets/images/dohyun_chatbot.png';
    }
  }

  String get hintText {
    switch (this) {
      case ChatbotMode.bolbol:
        return '야구에 대해 물어보세요';
      case ChatbotMode.dohyun:
        return '도현이에게 물어보세요';
    }
  }

  String get emptyMessage {
    switch (this) {
      case ChatbotMode.bolbol:
        return '안녕! 나는 뽈뽈이야!\n야구에 대해 궁금한 거 물어봐~';
      case ChatbotMode.dohyun:
        return '안녕! 나는 도현이야!\n무엇이든 물어봐~';
    }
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
