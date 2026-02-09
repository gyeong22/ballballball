// import '../../domain/entity/chat_room_entity.dart';
// import '../../domain/entity/chat_message_entity.dart';
// import '../dto/chat_room_dto.dart';
// import 'chat_data_source.dart';
//
// /// Mock 채팅 Data Source (테스트/개발용)
// class MockChatDataSource implements ChatDataSource {
//   // Mock 채팅방 데이터 저장소
//   final Map<int, ChatRoomEntity> _chatRooms = {};
//   final Map<int, List<ChatMessageEntity>> _messages = {};
//   final Map<int, List<ChatRoomMemberItemDto>> _members = {};
//   int _messageIdCounter = 100;
//
//   // 현재 사용자 ID (임시)
//   final String _currentUserId = '999';
//
//   @override
//   Future<ChatRoomEntity> getChatRoomByCompanionId(int companionId) async {
//     await Future.delayed(const Duration(milliseconds: 300));
//
//     // 이미 존재하는 채팅방 반환
//     if (_chatRooms.containsKey(companionId)) {
//       final room = _chatRooms[companionId]!;
//       return ChatRoomEntity(
//         id: room.id,
//         companionId: room.companionId,
//         companionTitle: room.companionTitle,
//         participants: room.participants,
//         messages: _messages[room.id] ?? [],
//         lastMessageAt: room.lastMessageAt,
//       );
//     }
//
//     // 새 채팅방 생성
//     final roomId = companionId; // 단순화를 위해 동일하게 사용
//     final room = ChatRoomEntity(
//       id: roomId,
//       companionId: companionId,
//       companionTitle: '동행 #$companionId',
//       participants: [
//         ChatParticipant(
//           id: _currentUserId,
//           nickname: '야구러버',
//           profileImg: '',
//           isHost: true,
//         ),
//         ChatParticipant(
//           id: '1',
//           nickname: '야구팬123',
//           profileImg: '',
//           isHost: false,
//         ),
//       ],
//       messages: [],
//       lastMessageAt: null,
//     );
//
//     _chatRooms[companionId] = room;
//     _messages[roomId] = _generateMockMessages(roomId);
//     _members[roomId] = _generateMockMembers();
//
//     return ChatRoomEntity(
//       id: room.id,
//       companionId: room.companionId,
//       companionTitle: room.companionTitle,
//       participants: room.participants,
//       messages: _messages[roomId]!,
//       lastMessageAt: _messages[roomId]!.isNotEmpty
//           ? _messages[roomId]!.last.createdAt
//           : null,
//     );
//   }
//
//   @override
//   Future<ChatRoomEntity> getChatRoomById(int roomId) async {
//     await Future.delayed(const Duration(milliseconds: 200));
//
//     final room = _chatRooms[roomId];
//     if (room == null) {
//       throw Exception('채팅방을 찾을 수 없습니다');
//     }
//
//     return ChatRoomEntity(
//       id: room.id,
//       companionId: room.companionId,
//       companionTitle: room.companionTitle,
//       participants: room.participants,
//       messages: _messages[roomId] ?? [],
//       lastMessageAt: room.lastMessageAt,
//     );
//   }
//
//   @override
//   Future<List<ChatMessageEntity>> getMessages({
//     required int roomId,
//     int? cursor,
//     int size = 50,
//   }) async {
//     await Future.delayed(const Duration(milliseconds: 200));
//     return _messages[roomId] ?? [];
//   }
//
//   @override
//   Future<ChatMessageEntity> sendMessage({
//     required int roomId,
//     required String content,
//   }) async {
//     await Future.delayed(const Duration(milliseconds: 100));
//
//     final message = ChatMessageEntity(
//       id: _messageIdCounter++,
//       senderId: _currentUserId,
//       senderName: '야구러버',
//       senderProfileImg: '',
//       content: content,
//       createdAt: DateTime.now(),
//       isMe: true,
//     );
//
//     _messages[roomId] ??= [];
//     _messages[roomId]!.add(message);
//
//     return message;
//   }
//
//   @override
//   Future<List<ChatRoomMemberItemDto>> getChatRoomMembers(int roomId) async {
//     await Future.delayed(const Duration(milliseconds: 100));
//     return _members[roomId] ?? _generateMockMembers();
//   }
//
//   @override
//   Future<void> markAsRead(int roomId) async {
//     await Future.delayed(const Duration(milliseconds: 50));
//     // Mock에서는 아무것도 하지 않음
//   }
//
//   @override
//   Future<List<ChatRoomListItemDto>> getMyChatRooms({
//     int? cursor,
//     int size = 20,
//   }) async {
//     await Future.delayed(const Duration(milliseconds: 200));
//
//     return _chatRooms.values.map((room) {
//       final lastMessage = _messages[room.id]?.lastOrNull;
//       return ChatRoomListItemDto(
//         roomId: room.id,
//         roomType: 'GROUP',
//         title: room.companionTitle,
//         roomStatus: 'ACTIVE',
//         lastMessageId: lastMessage?.id,
//         lastMessageUserId: lastMessage != null ? int.tryParse(lastMessage.senderId) : null,
//         lastMessageType: 'TEXT',
//         lastMessageContent: lastMessage?.content,
//         lastMessageCreatedAt: lastMessage?.createdAt.toIso8601String(),
//         unreadCount: 0,
//       );
//     }).toList();
//   }
//
//   /// Mock 메시지 생성
//   List<ChatMessageEntity> _generateMockMessages(int roomId) {
//     final now = DateTime.now();
//     return [
//       ChatMessageEntity(
//         id: 1,
//         senderId: '1',
//         senderName: '야구팬123',
//         senderProfileImg: '',
//         content: '안녕하세요! 동행 신청해주셔서 감사합니다',
//         createdAt: now.subtract(const Duration(hours: 2)),
//         isMe: false,
//       ),
//       ChatMessageEntity(
//         id: 2,
//         senderId: '1',
//         senderName: '야구팬123',
//         senderProfileImg: '',
//         content: '경기 시작 30분 전에 1루 게이트 앞에서 만날까요?',
//         createdAt: now.subtract(const Duration(hours: 1, minutes: 55)),
//         isMe: false,
//       ),
//       ChatMessageEntity(
//         id: 3,
//         senderId: _currentUserId,
//         senderName: '야구러버',
//         senderProfileImg: '',
//         content: '네 좋아요! 그때 뵙겠습니다',
//         createdAt: now.subtract(const Duration(hours: 1, minutes: 50)),
//         isMe: true,
//       ),
//       ChatMessageEntity(
//         id: 4,
//         senderId: '1',
//         senderName: '야구팬123',
//         senderProfileImg: '',
//         content: '혹시 유니폼 입고 오시나요?',
//         createdAt: now.subtract(const Duration(minutes: 30)),
//         isMe: false,
//       ),
//     ];
//   }
//
//   /// Mock 멤버 생성
//   List<ChatRoomMemberItemDto> _generateMockMembers() {
//     return [
//       ChatRoomMemberItemDto(
//         userId: int.parse(_currentUserId),
//         role: 'HOST',
//         status: 'APPROVED',
//         nickname: '야구러버',
//         profileImageUrl: '',
//       ),
//       const ChatRoomMemberItemDto(
//         userId: 1,
//         role: 'GUEST',
//         status: 'APPROVED',
//         nickname: '야구팬123',
//         profileImageUrl: '',
//       ),
//     ];
//   }
// }
