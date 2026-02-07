import 'package:dio/dio.dart';

import '../../domain/entity/chat_message_entity.dart';
import '../../domain/entity/chat_room_entity.dart';
import '../dto/chat_message_dto.dart';
import '../dto/chat_room_dto.dart';
import '../mapper/chat_mapper.dart';
import 'chat_data_source.dart';

/// 채팅 Data Source 구현체 (REST API)
class ChatDataSourceImpl implements ChatDataSource {
  final Dio _dio;
  final int Function() _getCurrentUserId;

  // 멤버 정보 캐시 (roomId -> memberMap)
  final Map<int, Map<int, ChatRoomMemberItemDto>> _memberCache = {};

  ChatDataSourceImpl(this._dio, this._getCurrentUserId);

  @override
  Future<ChatRoomEntity> getChatRoomByCompanionId(int companionId) async {
    // 동행 채팅방 생성/조회 API 호출
    final response = await _dio.post(
      '/api/v1/chat/rooms/companion',
      data: {'companionId': companionId},
    );

    // 서버가 data를 int(roomId)로 직접 반환하는 경우 처리
    final data = response.data['data'];
    final int roomId;
    if (data is int) {
      roomId = data;
    } else if (data is Map<String, dynamic>) {
      roomId = data['roomId'] as int;
    } else {
      throw Exception('Unexpected response format for chat room creation');
    }

    return getChatRoomById(roomId);
  }

  @override
  Future<ChatRoomEntity> getChatRoomById(int roomId) async {
    // 멤버 목록과 메시지를 병렬로 조회
    final futures = await Future.wait([
      getChatRoomMembers(roomId),
      getMessages(roomId: roomId),
    ]);

    final members = futures[0] as List<ChatRoomMemberItemDto>;
    final messages = futures[1] as List<ChatMessageEntity>;

    List<ChatParticipant> participants = ChatMapper.mapMemberListDtoToParticipants(members);

    // 멤버 목록이 비어있으면 현재 사용자를 방장으로 추가
    if (participants.isEmpty) {
      final currentUserId = _getCurrentUserId();
      participants = [
        ChatParticipant(
          id: currentUserId.toString(),
          nickname: '나',
          profileImg: '',
          isHost: true,
        ),
      ];
    }

    return ChatRoomEntity(
      id: roomId,
      companionId: roomId, // 실제로는 별도 API에서 가져와야 할 수 있음
      companionTitle: '', // 채팅방 목록 API에서 가져옴
      participants: participants,
      messages: messages,
      lastMessageAt: messages.isNotEmpty ? messages.last.createdAt : null,
    );
  }

  @override
  Future<List<ChatMessageEntity>> getMessages({
    required int roomId,
    int? cursor,
    int size = 50,
  }) async {
    final queryParams = <String, dynamic>{
      'size': size,
    };
    if (cursor != null) {
      queryParams['cursorId'] = cursor;
    }

    final response = await _dio.get(
      '/api/v1/chat/rooms/$roomId/messages',
      queryParameters: queryParams,
    );

    final data = ChatMessageListResponseDto.fromJson(response.data);

    // 멤버 정보 가져오기
    final memberMap = await _getMemberMap(roomId);

    // 현재 사용자 ID 설정
    ChatMapper.currentUserId = _getCurrentUserId();

    return ChatMapper.mapMessageListDtoToEntities(
      data.data.items,
      memberMap: memberMap,
    );
  }

  @override
  Future<ChatMessageEntity> sendMessage({
    required int roomId,
    required String content,
  }) async {
    final currentUserId = _getCurrentUserId();

    final response = await _dio.post(
      '/api/v1/chat/rooms/$roomId/messages',
      data: {
        'content': content,
        'senderId': currentUserId,
      },
    );

    // 응답에서 메시지 정보 추출
    final messageData = response.data['data'] as Map<String, dynamic>?;

    if (messageData != null) {
      final memberMap = await _getMemberMap(roomId);
      ChatMapper.currentUserId = currentUserId;

      return ChatMessageEntity(
        id: messageData['messageId'] as int? ?? DateTime.now().millisecondsSinceEpoch,
        senderId: currentUserId.toString(),
        senderName: memberMap[currentUserId]?.nickname ?? '나',
        senderProfileImg: memberMap[currentUserId]?.profileImageUrl ?? '',
        content: content,
        createdAt: messageData['createdAt'] != null
            ? DateTime.parse(messageData['createdAt'] as String).toLocal()
            : DateTime.now(),
        isMe: true,
      );
    }

    // 응답이 없으면 로컬에서 메시지 생성
    return ChatMessageEntity(
      id: DateTime.now().millisecondsSinceEpoch,
      senderId: currentUserId.toString(),
      senderName: '나',
      senderProfileImg: '',
      content: content,
      createdAt: DateTime.now(),
      isMe: true,
    );
  }

  @override
  Future<List<ChatRoomMemberItemDto>> getChatRoomMembers(int roomId) async {
    final response = await _dio.get('/api/v1/chat/rooms/$roomId/members');

    final data = ChatRoomMemberListResponseDto.fromJson(response.data);
    final members = data.data.members;

    // 캐시 업데이트
    _memberCache[roomId] = ChatMapper.createMemberMap(members);

    return members;
  }

  @override
  Future<void> markAsRead(int roomId) async {
    await _dio.post('/api/v1/chat/rooms/$roomId/read');
  }

  @override
  Future<List<ChatRoomListItemDto>> getMyChatRooms({
    int? cursor,
    int size = 20,
  }) async {
    final queryParams = <String, dynamic>{
      'size': size,
    };
    if (cursor != null) {
      queryParams['cursor'] = cursor;
    }

    final response = await _dio.get(
      '/api/v1/chat/rooms',
      queryParameters: queryParams,
    );

    final data = ChatRoomListResponseDto.fromJson(response.data);
    // 동행(GROUP) 채팅방만 반환 (CHATBOT 등 제외)
    return data.data.rooms.where((r) => r.roomType == 'GROUP').toList();
  }

  /// 멤버 맵 가져오기 (캐시 사용)
  Future<Map<int, ChatRoomMemberItemDto>> _getMemberMap(int roomId) async {
    if (_memberCache.containsKey(roomId)) {
      return _memberCache[roomId]!;
    }

    final members = await getChatRoomMembers(roomId);
    return ChatMapper.createMemberMap(members);
  }

  /// 멤버 캐시 초기화
  void clearMemberCache(int roomId) {
    _memberCache.remove(roomId);
  }

  /// 전체 캐시 초기화
  void clearAllCache() {
    _memberCache.clear();
  }

  @override
  Future<List<OpenChatRoomDto>> getOpenChatRooms() async {
    final response = await _dio.get('/api/v1/chat/rooms/open');
    final data = response.data['data'] as List<dynamic>;
    return data
        .map((item) => OpenChatRoomDto.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<OpenChatRoomDto> getMainOpenChatRoom() async {
    final response = await _dio.get('/api/v1/chat/rooms/open/main');
    final data = response.data['data'] as Map<String, dynamic>;
    return OpenChatRoomDto.fromJson(data);
  }

  @override
  Future<void> joinOpenChatRoom(int roomId) async {
    await _dio.post('/api/v1/chat/rooms/open/$roomId/join');
  }

  @override
  Future<int> createOpenChatRoom({
    required String title,
    String? description,
  }) async {
    final response = await _dio.post(
      '/api/v1/chat/rooms/open',
      data: {
        'title': title,
        'description': description,
      },
    );
    return response.data['data'] as int;
  }
}
