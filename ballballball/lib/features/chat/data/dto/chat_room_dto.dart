import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_room_dto.freezed.dart';
part 'chat_room_dto.g.dart';

/// 채팅방 목록 조회 응답 DTO
@freezed
class ChatRoomListResponseDto with _$ChatRoomListResponseDto {
  const factory ChatRoomListResponseDto({
    required ChatRoomListDataDto data,
  }) = _ChatRoomListResponseDto;

  factory ChatRoomListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ChatRoomListResponseDtoFromJson(json);
}

@freezed
class ChatRoomListDataDto with _$ChatRoomListDataDto {
  const factory ChatRoomListDataDto({
    @Default([]) @JsonKey(name: 'items') List<ChatRoomListItemDto> rooms,
    int? nextCursor,
    @Default(false) bool hasNext,
  }) = _ChatRoomListDataDto;

  factory ChatRoomListDataDto.fromJson(Map<String, dynamic> json) =>
      _$ChatRoomListDataDtoFromJson(json);
}

/// 채팅방 목록 아이템 DTO
@freezed
class ChatRoomListItemDto with _$ChatRoomListItemDto {
  const factory ChatRoomListItemDto({
    required int roomId,
    required String roomType,
    @Default('') String title,
    required String roomStatus,
    int? lastMessageId,
    int? lastMessageUserId,
    String? lastMessageType,
    String? lastMessageContent,
    String? lastMessageCreatedAt,
    @Default(0) int unreadCount,
    @Default(0) int companionId,
    String? companionTitle,
    @Default(0) int memberCount,
    @Default(0) int maxParticipants,
  }) = _ChatRoomListItemDto;

  factory ChatRoomListItemDto.fromJson(Map<String, dynamic> json) =>
      _$ChatRoomListItemDtoFromJson(json);
}

/// 채팅방 멤버 목록 조회 응답 DTO
@freezed
class ChatRoomMemberListResponseDto with _$ChatRoomMemberListResponseDto {
  const factory ChatRoomMemberListResponseDto({
    required ChatRoomMemberListDataDto data,
  }) = _ChatRoomMemberListResponseDto;

  factory ChatRoomMemberListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ChatRoomMemberListResponseDtoFromJson(json);
}

@freezed
class ChatRoomMemberListDataDto with _$ChatRoomMemberListDataDto {
  const factory ChatRoomMemberListDataDto({
    @Default([]) @JsonKey(name: 'items') List<ChatRoomMemberItemDto> members,
  }) = _ChatRoomMemberListDataDto;

  factory ChatRoomMemberListDataDto.fromJson(Map<String, dynamic> json) =>
      _$ChatRoomMemberListDataDtoFromJson(json);
}

/// 채팅방 멤버 아이템 DTO
@freezed
class ChatRoomMemberItemDto with _$ChatRoomMemberItemDto {
  const factory ChatRoomMemberItemDto({
    required int userId,
    required String role,
    required String status,
    int? lastReadMessageId,
    // 사용자 상세 정보
    String? nickname,
    @JsonKey(name: 'profileImageUrl') String? profileImageUrl,
  }) = _ChatRoomMemberItemDto;

  factory ChatRoomMemberItemDto.fromJson(Map<String, dynamic> json) =>
      _$ChatRoomMemberItemDtoFromJson(json);
}

/// 동행 채팅방 생성 요청 DTO
@freezed
class CreateCompanionChatRoomRequestDto with _$CreateCompanionChatRoomRequestDto {
  const factory CreateCompanionChatRoomRequestDto({
    required int companionId,
  }) = _CreateCompanionChatRoomRequestDto;

  factory CreateCompanionChatRoomRequestDto.fromJson(Map<String, dynamic> json) =>
      _$CreateCompanionChatRoomRequestDtoFromJson(json);
}

/// 동행 채팅방 생성 응답 DTO
@freezed
class CreateCompanionChatRoomResponseDto with _$CreateCompanionChatRoomResponseDto {
  const factory CreateCompanionChatRoomResponseDto({
    required CreateCompanionChatRoomDataDto data,
  }) = _CreateCompanionChatRoomResponseDto;

  factory CreateCompanionChatRoomResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CreateCompanionChatRoomResponseDtoFromJson(json);
}

@freezed
class CreateCompanionChatRoomDataDto with _$CreateCompanionChatRoomDataDto {
  const factory CreateCompanionChatRoomDataDto({
    required int roomId,
  }) = _CreateCompanionChatRoomDataDto;

  factory CreateCompanionChatRoomDataDto.fromJson(Map<String, dynamic> json) =>
      _$CreateCompanionChatRoomDataDtoFromJson(json);
}

/// 오픈 채팅방 DTO
@freezed
class OpenChatRoomDto with _$OpenChatRoomDto {
  const factory OpenChatRoomDto({
    required int roomId,
    required String title,
    String? description,
  }) = _OpenChatRoomDto;

  factory OpenChatRoomDto.fromJson(Map<String, dynamic> json) =>
      _$OpenChatRoomDtoFromJson(json);
}

/// 오픈 채팅방 생성 요청 DTO
@freezed
class CreateOpenChatRoomRequestDto with _$CreateOpenChatRoomRequestDto {
  const factory CreateOpenChatRoomRequestDto({
    required String title,
    String? description,
  }) = _CreateOpenChatRoomRequestDto;

  factory CreateOpenChatRoomRequestDto.fromJson(Map<String, dynamic> json) =>
      _$CreateOpenChatRoomRequestDtoFromJson(json);
}
