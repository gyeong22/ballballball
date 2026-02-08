import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../data/dto/chat_room_dto.dart';
import '../provider/chat_list_provider.dart';
import 'chat_room_screen.dart';
import 'create_open_chat_screen.dart';
import 'open_chat_room_screen.dart';

/// 채팅 목록 화면 (동행채팅 + 오픈채팅 탭)
class ChatListScreen extends ConsumerStatefulWidget {
  const ChatListScreen({super.key});

  @override
  ConsumerState<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends ConsumerState<ChatListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorStyles.gray5,
      appBar: AppBar(
        backgroundColor: AppColorStyles.white,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          '채팅',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColorStyles.textPrimary,
          ),
        ),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColorStyles.primary100,
          unselectedLabelColor: AppColorStyles.gray2,
          indicatorColor: AppColorStyles.primary100,
          indicatorWeight: 3,
          labelStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
          tabs: const [
            Tab(text: '동행 채팅'),
            Tab(text: '오픈 채팅'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          _CompanionChatTab(),
          _OpenChatTab(),
        ],
      ),
    );
  }
}

/// 동행 채팅 탭
class _CompanionChatTab extends ConsumerWidget {
  const _CompanionChatTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(myChatRoomsProvider);

    return state.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            Text('채팅 목록을 불러올 수 없습니다'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => ref.invalidate(myChatRoomsProvider),
              child: const Text('다시 시도'),
            ),
          ],
        ),
      ),
      data: (rooms) {
        if (rooms.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.chat_bubble_outline,
                  size: 64,
                  color: AppColorStyles.gray3,
                ),
                const SizedBox(height: 16),
                Text(
                  '참여 중인 동행 채팅이 없습니다',
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColorStyles.gray2,
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(myChatRoomsProvider);
          },
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: rooms.length,
            itemBuilder: (context, index) {
              final room = rooms[index];
              return _CompanionChatRoomCard(room: room);
            },
          ),
        );
      },
    );
  }
}

/// 동행 채팅방 카드
class _CompanionChatRoomCard extends StatelessWidget {
  final ChatRoomListItemDto room;

  const _CompanionChatRoomCard({required this.room});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => ChatRoomScreen(
              roomId: room.roomId,
              companionId: room.companionId,
              companionTitle: room.companionTitle ?? room.title,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColorStyles.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // 채팅방 아이콘
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColorStyles.primary100.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.group,
                color: AppColorStyles.primary100,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            // 채팅방 정보
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          room.companionTitle ?? room.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColorStyles.textPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (room.maxParticipants > 0) ...[
                        const SizedBox(width: 8),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.people_outline,
                              size: 14,
                              color: AppColorStyles.gray2,
                            ),
                            const SizedBox(width: 2),
                            Text(
                              '${room.memberCount}/${room.maxParticipants}',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColorStyles.gray2,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    room.lastMessageContent ?? '메시지가 없습니다',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColorStyles.gray2,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            // 읽지 않은 메시지 수
            if (room.unreadCount > 0)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  room.unreadCount > 99 ? '99+' : room.unreadCount.toString(),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// 오픈 채팅 탭
class _OpenChatTab extends ConsumerWidget {
  const _OpenChatTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(openChatRoomsProvider);

    return state.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            Text('오픈 채팅 목록을 불러올 수 없습니다'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => ref.invalidate(openChatRoomsProvider),
              child: const Text('다시 시도'),
            ),
          ],
        ),
      ),
      data: (rooms) {
        return Stack(
          children: [
            if (rooms.isEmpty)
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.forum_outlined,
                      size: 64,
                      color: AppColorStyles.gray3,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '오픈 채팅방이 없습니다',
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColorStyles.gray2,
                      ),
                    ),
                  ],
                ),
              )
            else
              RefreshIndicator(
                onRefresh: () async {
                  ref.invalidate(openChatRoomsProvider);
                },
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: rooms.length,
                  itemBuilder: (context, index) {
                    final room = rooms[index];
                    return _OpenChatRoomCard(room: room);
                  },
                ),
              ),
            // 추가 버튼
            Positioned(
              right: 16,
              bottom: 16 + MediaQuery.of(context).viewPadding.bottom,
              child: FloatingActionButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const CreateOpenChatScreen(),
                    ),
                  );
                },
                backgroundColor: AppColorStyles.primary100,
                child: const Icon(Icons.add, color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

}

/// 오픈 채팅방 카드
class _OpenChatRoomCard extends ConsumerWidget {
  final OpenChatRoomDto room;

  const _OpenChatRoomCard({required this.room});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: () async {
        // 참여 후 채팅방 입장
        try {
          await ref.read(openChatRoomsProvider.notifier).joinOpenChatRoom(room.roomId);

          if (context.mounted) {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => OpenChatRoomScreen(
                  roomId: room.roomId,
                  title: room.title,
                ),
              ),
            );
          }
        } catch (e) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('참여 실패: $e')),
            );
          }
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColorStyles.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // 오픈채팅 아이콘
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.purple.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.forum,
                color: Colors.purple,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            // 채팅방 정보
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    room.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColorStyles.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (room.description != null && room.description!.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      room.description!,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColorStyles.gray2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: AppColorStyles.gray3,
            ),
          ],
        ),
      ),
    );
  }
}
