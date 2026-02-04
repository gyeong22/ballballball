import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../provider/chatbot_provider.dart';
import '../state/chatbot_state.dart';

/// AI 챗봇 화면
class AiChatbotScreen extends ConsumerStatefulWidget {
  const AiChatbotScreen({super.key});

  @override
  ConsumerState<AiChatbotScreen> createState() => _AiChatbotScreenState();
}

class _AiChatbotScreenState extends ConsumerState<AiChatbotScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  bool _hasScrolledToBottom = false;

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  /// 스크롤을 맨 아래로 이동
  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(chatbotNotifierProvider);

    return Scaffold(
      backgroundColor: AppColorStyles.gray5,
      appBar: AppBar(
        backgroundColor: AppColorStyles.white,
        surfaceTintColor: Colors.transparent,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/ballball_bet_front.png',
              width: 32,
              height: 32,
            ),
            const SizedBox(width: 8),
            const Text(
              '뽈뽈이',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColorStyles.textPrimary,
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: state.when(
        initial: () => const SizedBox.shrink(),
        loading: () => const Center(child: CircularProgressIndicator()),
        loaded: (roomId, messages, isSending) {
          // 메시지 로드 후 최초 1회 스크롤 맨 아래로
          if (messages.isNotEmpty && !_hasScrolledToBottom) {
            _hasScrolledToBottom = true;
            _scrollToBottom();
          }
          return Column(
            children: [
              Expanded(
                child: _buildMessageList(messages),
              ),
              _buildInputArea(isSending),
            ],
          );
        },
        error: (message) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text(message),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => ref.read(chatbotNotifierProvider.notifier).refresh(),
                child: const Text('다시 시도'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 메시지 목록
  Widget _buildMessageList(List<ChatbotMessage> messages) {
    if (messages.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/ballball_bet_front.png',
              width: 100,
              height: 100,
            ),
            const SizedBox(height: 16),
            Text(
              '안녕! 나는 뽈뽈이야!\n야구에 대해 궁금한 거 물어봐~',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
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

  /// 날짜 구분선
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

  /// 메시지 버블
  Widget _buildMessageBubble(ChatbotMessage message) {
    final isMe = message.isMe;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMe) ...[
            // 챗봇 프로필 이미지
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColorStyles.primary100.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/ballball_bet_front.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 8),
          ],
          if (!isMe)
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '뽈뽈이',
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

  /// 말풍선
  Widget _buildBubble(String content, bool isMe) {
    return Container(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.65,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: isMe ? AppColorStyles.primary100 : AppColorStyles.white,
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

  /// 입력 영역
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
                  hintText: '야구에 대해 물어보세요',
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
                color: isSending ? AppColorStyles.gray4 : AppColorStyles.primary100,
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

  /// 메시지 전송
  void _handleSend() async {
    final content = _messageController.text;
    if (content.trim().isEmpty) return;

    final success = await ref.read(chatbotNotifierProvider.notifier).sendMessage(content);

    if (success) {
      _messageController.clear();
      // 스크롤 맨 아래로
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
  }

  /// 같은 날인지 확인
  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
