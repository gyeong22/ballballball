import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../domain/entity/chat_message_entity.dart';
import '../provider/open_chat_room_provider.dart';

/// 오픈 채팅방 화면
class OpenChatRoomScreen extends ConsumerStatefulWidget {
  final int roomId;
  final String title;

  const OpenChatRoomScreen({
    super.key,
    required this.roomId,
    required this.title,
  });

  @override
  ConsumerState<OpenChatRoomScreen> createState() => _OpenChatRoomScreenState();
}

class _OpenChatRoomScreenState extends ConsumerState<OpenChatRoomScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(openChatRoomNotifierProvider(widget.roomId));

    return Scaffold(
      backgroundColor: AppColorStyles.gray5,
      appBar: AppBar(
        backgroundColor: AppColorStyles.white,
        surfaceTintColor: Colors.transparent,
        title: Text(
          widget.title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColorStyles.textPrimary,
          ),
        ),
        centerTitle: true,
      ),
      body: state.when(
        initial: () => const SizedBox.shrink(),
        loading: () => const Center(child: CircularProgressIndicator()),
        loaded: (messages, isSending) => Column(
          children: [
            Expanded(
              child: _buildMessageList(messages),
            ),
            _buildInputArea(isSending),
          ],
        ),
        error: (message) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text(message),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => ref
                    .read(openChatRoomNotifierProvider(widget.roomId).notifier)
                    .refresh(),
                child: const Text('다시 시도'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMessageList(List<ChatMessageEntity> messages) {
    if (messages.isEmpty) {
      return Center(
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
              '아직 메시지가 없습니다\n첫 인사를 건네보세요!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: AppColorStyles.gray2,
                height: 1.5,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: messages.length,
      itemBuilder: (context, index) {
        final message = messages[index];
        final showDate = index == 0 ||
            !_isSameDay(
              messages[index - 1].createdAt,
              message.createdAt,
            );

        return Column(
          children: [
            if (showDate) _buildDateDivider(message.createdAt),
            _buildMessageBubble(message),
          ],
        );
      },
    );
  }

  Widget _buildDateDivider(DateTime date) {
    final now = DateTime.now();
    final isToday = _isSameDay(now, date);
    final isYesterday = _isSameDay(now.subtract(const Duration(days: 1)), date);

    String dateText;
    if (isToday) {
      dateText = '오늘';
    } else if (isYesterday) {
      dateText = '어제';
    } else {
      dateText = '${date.month}월 ${date.day}일';
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          Expanded(child: Divider(color: AppColorStyles.gray4)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              dateText,
              style: TextStyle(
                fontSize: 12,
                color: AppColorStyles.gray3,
              ),
            ),
          ),
          Expanded(child: Divider(color: AppColorStyles.gray4)),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessageEntity message) {
    final isMe = message.isMe;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment:
            isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMe) ...[
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColorStyles.gray4,
                shape: BoxShape.circle,
              ),
              child: message.senderProfileImg.isNotEmpty
                  ? ClipOval(
                      child: Image.network(
                        message.senderProfileImg,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Icon(
                          Icons.person,
                          size: 20,
                          color: AppColorStyles.gray2,
                        ),
                      ),
                    )
                  : Icon(
                      Icons.person,
                      size: 20,
                      color: AppColorStyles.gray2,
                    ),
            ),
            const SizedBox(width: 8),
          ],
          if (!isMe)
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    message.senderName,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColorStyles.gray2,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(child: _buildBubble(message.content, isMe)),
                      const SizedBox(width: 6),
                      Text(
                        message.timeDisplay,
                        style: TextStyle(
                          fontSize: 11,
                          color: AppColorStyles.gray3,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          if (isMe) ...[
            Text(
              message.timeDisplay,
              style: TextStyle(
                fontSize: 11,
                color: AppColorStyles.gray3,
              ),
            ),
            const SizedBox(width: 6),
            Flexible(child: _buildBubble(message.content, isMe)),
          ],
        ],
      ),
    );
  }

  Widget _buildBubble(String content, bool isMe) {
    return Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.65,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: isMe ? Colors.purple : AppColorStyles.white,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(16),
          topRight: const Radius.circular(16),
          bottomLeft: Radius.circular(isMe ? 16 : 4),
          bottomRight: Radius.circular(isMe ? 4 : 16),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        content,
        style: TextStyle(
          fontSize: 15,
          color: isMe ? AppColorStyles.white : AppColorStyles.textPrimary,
          height: 1.4,
        ),
      ),
    );
  }

  Widget _buildInputArea(bool isSending) {
    return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 12,
        bottom: 12 + MediaQuery.of(context).viewPadding.bottom,
      ),
      decoration: BoxDecoration(
        color: AppColorStyles.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppColorStyles.gray5,
                borderRadius: BorderRadius.circular(24),
              ),
              child: TextField(
                controller: _messageController,
                enabled: !isSending,
                maxLines: 4,
                minLines: 1,
                style: const TextStyle(
                  fontSize: 15,
                  color: AppColorStyles.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: '메시지를 입력하세요',
                  hintStyle: TextStyle(color: AppColorStyles.gray3),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                ),
                onSubmitted: (_) => _handleSend(),
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: isSending ? null : _handleSend,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isSending ? AppColorStyles.gray4 : Colors.purple,
                shape: BoxShape.circle,
              ),
              child: isSending
                  ? const Padding(
                      padding: EdgeInsets.all(12),
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColorStyles.white,
                      ),
                    )
                  : const Icon(
                      Icons.send_rounded,
                      color: AppColorStyles.white,
                      size: 22,
                    ),
            ),
          ),
        ],
      ),
    );
  }

  void _handleSend() async {
    final content = _messageController.text;
    if (content.trim().isEmpty) return;

    final success = await ref
        .read(openChatRoomNotifierProvider(widget.roomId).notifier)
        .sendMessage(content);

    if (success) {
      _messageController.clear();
      _scrollToBottom();
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
