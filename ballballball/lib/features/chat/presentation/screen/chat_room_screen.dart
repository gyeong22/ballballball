import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/providers/dio_provider.dart';
import '../../../../core/theme/app_color_styles.dart';
import '../../domain/entity/chat_message_entity.dart';
import '../provider/chat_room_provider.dart';
import 'companion_settings_screen.dart';

/// 채팅방 화면
class ChatRoomScreen extends ConsumerStatefulWidget {
  final int roomId;
  final int companionId;
  final String companionTitle;

  const ChatRoomScreen({
    super.key,
    required this.roomId,
    required this.companionId,
    required this.companionTitle,
  });

  @override
  ConsumerState<ChatRoomScreen> createState() => _ChatRoomScreenState();
}

class _ChatRoomScreenState extends ConsumerState<ChatRoomScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final _imagePicker = ImagePicker();
  bool _isUploadingImage = false;

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(chatRoomNotifierProvider(widget.roomId));

    return Scaffold(
      backgroundColor: AppColorStyles.gray5,
      appBar: AppBar(
        backgroundColor: AppColorStyles.white,
        surfaceTintColor: Colors.transparent,
        title: Column(
          children: [
            Text(
              widget.companionTitle,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColorStyles.textPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            state.maybeWhen(
              loaded: (room, messages, isSending) => Text(
                '${room.participantCount}명 참여중',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColorStyles.gray2,
                  fontWeight: FontWeight.w400,
                ),
              ),
              orElse: () => const SizedBox.shrink(),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => _showChatMenu(context),
          ),
        ],
      ),
      body: state.when(
        initial: () => const SizedBox.shrink(),
        loading: () => const Center(child: CircularProgressIndicator()),
        loaded: (room, messages, isSending) => Column(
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
                    .read(chatRoomNotifierProvider(widget.roomId).notifier)
                    .refresh(),
                child: const Text('다시 시도'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 메시지 목록
  Widget _buildMessageList(List<ChatMessageEntity> messages) {
    if (messages.isEmpty) {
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
            // 프로필 이미지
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
            Column(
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
                  children: [
                    _buildBubble(message, isMe),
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
          if (isMe) ...[
            Text(
              message.timeDisplay,
              style: TextStyle(
                fontSize: 11,
                color: AppColorStyles.gray3,
              ),
            ),
            const SizedBox(width: 6),
            _buildBubble(message, isMe),
          ],
        ],
      ),
    );
  }

  /// 말풍선
  Widget _buildBubble(ChatMessageEntity message, bool isMe) {
    // 이미지 메시지
    if (message.isImage) {
      return _buildImageBubble(message.content, isMe);
    }

    // 텍스트 메시지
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
        message.content,
        style: TextStyle(
          fontSize: 15,
          color: isMe ? AppColorStyles.white : AppColorStyles.textPrimary,
          height: 1.4,
        ),
      ),
    );
  }

  /// 이미지 말풍선
  Widget _buildImageBubble(String imageUrl, bool isMe) {
    // S3 key를 전체 URL로 변환
    final fullUrl = imageUrl.startsWith('http')
        ? imageUrl
        : 'https://ballball3-s3-bucket.s3.ap-northeast-2.amazonaws.com/$imageUrl';

    return GestureDetector(
      onTap: () => _showImagePreview(fullUrl),
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.65,
          maxHeight: 200,
        ),
        decoration: BoxDecoration(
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
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isMe ? 16 : 4),
            bottomRight: Radius.circular(isMe ? 4 : 16),
          ),
          child: Image.network(
            fullUrl,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                width: 150,
                height: 150,
                color: AppColorStyles.gray5,
                child: Center(
                  child: CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                        : null,
                    strokeWidth: 2,
                    color: AppColorStyles.primary100,
                  ),
                ),
              );
            },
            errorBuilder: (_, __, ___) => Container(
              width: 150,
              height: 150,
              color: AppColorStyles.gray5,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.broken_image_outlined,
                    size: 32,
                    color: AppColorStyles.gray3,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '이미지를 불러올 수 없습니다',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColorStyles.gray3,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// 이미지 미리보기 전체화면
  void _showImagePreview(String imageUrl) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.black,
            iconTheme: const IconThemeData(color: Colors.white),
          ),
          body: Center(
            child: InteractiveViewer(
              child: Image.network(
                imageUrl,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.broken_image_outlined,
                  size: 64,
                  color: Colors.white54,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// 입력 영역
  Widget _buildInputArea(bool isSending) {
    final isDisabled = isSending || _isUploadingImage;

    return Container(
      padding: EdgeInsets.only(
        left: 12,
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
          // 이미지 버튼
          GestureDetector(
            onTap: isDisabled ? null : _handlePickImage,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isDisabled ? AppColorStyles.gray4 : AppColorStyles.gray5,
                shape: BoxShape.circle,
              ),
              child: _isUploadingImage
                  ? const Padding(
                      padding: EdgeInsets.all(10),
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColorStyles.primary100,
                      ),
                    )
                  : Icon(
                      Icons.image_outlined,
                      color: isDisabled
                          ? AppColorStyles.gray3
                          : AppColorStyles.gray1,
                      size: 22,
                    ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppColorStyles.gray5,
                borderRadius: BorderRadius.circular(24),
              ),
              child: TextField(
                controller: _messageController,
                enabled: !isDisabled,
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
            onTap: isDisabled ? null : _handleSend,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isDisabled
                    ? AppColorStyles.gray4
                    : AppColorStyles.primary100,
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

  /// 이미지 선택 및 전송
  Future<void> _handlePickImage() async {
    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image == null) return;

    setState(() {
      _isUploadingImage = true;
    });

    try {
      final bytes = await image.readAsBytes();
      final mimeType = image.mimeType ?? 'image/jpeg';

      // 1. Presigned URL 발급
      final dio = ref.read(dioProvider);
      final presignResponse = await dio.post(
        '/api/v1/files/presign-put',
        data: {
          'contentType': mimeType,
          'folder': 'chat',
        },
      );

      final presignData = presignResponse.data['data'];
      final String key = presignData['key'];
      final String uploadUrl = presignData['uploadUrl'];

      // 2. S3에 직접 업로드
      final uploadDio = Dio();
      await uploadDio.put(
        uploadUrl,
        data: Stream.fromIterable([bytes]),
        options: Options(
          headers: {
            'Content-Type': mimeType,
            'Content-Length': bytes.length,
          },
        ),
      );

      // 3. 이미지 메시지 전송
      final success = await ref
          .read(chatRoomNotifierProvider(widget.roomId).notifier)
          .sendImageMessage(key);

      if (success) {
        // 스크롤 맨 아래로
        _scrollToBottom();
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('이미지 전송에 실패했습니다')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('이미지 업로드 실패: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isUploadingImage = false;
        });
      }
    }
  }

  /// 메시지 전송
  void _handleSend() async {
    final content = _messageController.text;
    if (content.trim().isEmpty) return;

    final success = await ref
        .read(chatRoomNotifierProvider(widget.roomId).notifier)
        .sendMessage(content);

    if (success) {
      _messageController.clear();
      _scrollToBottom();
    }
  }

  /// 스크롤 맨 아래로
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

  /// 동행 설정 화면으로 이동
  void _showChatMenu(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CompanionSettingsScreen(
          roomId: widget.roomId,
          companionId: widget.companionId,
          companionTitle: widget.companionTitle,
        ),
      ),
    );
  }

  /// 같은 날인지 확인
  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
