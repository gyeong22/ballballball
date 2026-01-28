import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entity/chat_room_entity.dart';
import '../../domain/entity/chat_message_entity.dart';

part 'chat_room_state.freezed.dart';

/// 채팅방 화면 State
@freezed
class ChatRoomState with _$ChatRoomState {
  /// 초기 상태
  const factory ChatRoomState.initial() = _Initial;

  /// 로딩 중
  const factory ChatRoomState.loading() = _Loading;

  /// 로드 완료
  const factory ChatRoomState.loaded({
    required ChatRoomEntity room,
    required List<ChatMessageEntity> messages,
    @Default(false) bool isSending,
  }) = _Loaded;

  /// 에러
  const factory ChatRoomState.error({
    required String message,
  }) = _Error;
}
