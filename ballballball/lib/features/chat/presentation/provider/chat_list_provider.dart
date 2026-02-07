import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/data_source/chat_data_source_provider.dart';
import '../../data/dto/chat_room_dto.dart';

part 'chat_list_provider.g.dart';

/// 내 채팅방 목록 Provider
@riverpod
Future<List<ChatRoomListItemDto>> myChatRooms(MyChatRoomsRef ref) async {
  final dataSource = ref.read(chatDataSourceProvider);
  return dataSource.getMyChatRooms();
}

/// 읽지 않은 채팅 메시지 총 수 Provider
@riverpod
Future<int> unreadChatCount(UnreadChatCountRef ref) async {
  final rooms = await ref.watch(myChatRoomsProvider.future);
  return rooms.fold<int>(0, (sum, room) => sum + room.unreadCount);
}

/// 오픈 채팅방 목록 Provider (AsyncNotifier로 생성/참여 기능 포함)
@riverpod
class OpenChatRooms extends _$OpenChatRooms {
  @override
  Future<List<OpenChatRoomDto>> build() async {
    final dataSource = ref.read(chatDataSourceProvider);
    return dataSource.getOpenChatRooms();
  }

  /// 오픈 채팅방 생성
  Future<void> createOpenChatRoom({
    required String title,
    String? description,
  }) async {
    final dataSource = ref.read(chatDataSourceProvider);
    await dataSource.createOpenChatRoom(
      title: title,
      description: description,
    );

    // 목록 갱신
    ref.invalidateSelf();
  }

  /// 오픈 채팅방 참여
  Future<void> joinOpenChatRoom(int roomId) async {
    final dataSource = ref.read(chatDataSourceProvider);
    await dataSource.joinOpenChatRoom(roomId);
  }
}
