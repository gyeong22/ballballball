import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../../core/theme/app_fonts.dart';
import '../provider/chat_list_provider.dart';

/// 오픈 채팅방 만들기 화면
class CreateOpenChatScreen extends ConsumerStatefulWidget {
  const CreateOpenChatScreen({super.key});

  @override
  ConsumerState<CreateOpenChatScreen> createState() =>
      _CreateOpenChatScreenState();
}

class _CreateOpenChatScreenState extends ConsumerState<CreateOpenChatScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  bool _isCreating = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        title: Text(
          '오픈 채팅방 만들기',
          style: PretendardTextStyle.bold(
            fontSize: 18,
            color: AppColorStyles.textPrimary,
          ),
        ),
        centerTitle: true,
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 아이콘
              Center(
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFBFE6FF), Color(0xFFE9D9FF)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Icon(
                    Icons.forum_rounded,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // 채팅방 이름
              Text(
                '채팅방 이름',
                style: PretendardTextStyle.semiBold(
                  fontSize: 15,
                  color: AppColorStyles.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _titleController,
                maxLength: 30,
                style: PretendardTextStyle.regular(
                  fontSize: 15,
                  color: AppColorStyles.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: '채팅방 이름을 입력하세요',
                  hintStyle: PretendardTextStyle.regular(
                    fontSize: 15,
                    color: AppColorStyles.gray3,
                  ),
                  filled: true,
                  fillColor: AppColorStyles.gray5,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(
                      color: AppColorStyles.primary100,
                      width: 1.5,
                    ),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  counterStyle: TextStyle(
                    fontSize: 12,
                    color: AppColorStyles.gray3,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // 설명
              Text(
                '설명 (선택)',
                style: PretendardTextStyle.semiBold(
                  fontSize: 15,
                  color: AppColorStyles.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _descriptionController,
                maxLines: 4,
                maxLength: 100,
                style: PretendardTextStyle.regular(
                  fontSize: 15,
                  color: AppColorStyles.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: '채팅방에 대한 설명을 입력하세요',
                  hintStyle: PretendardTextStyle.regular(
                    fontSize: 15,
                    color: AppColorStyles.gray3,
                  ),
                  filled: true,
                  fillColor: AppColorStyles.gray5,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(
                      color: AppColorStyles.primary100,
                      width: 1.5,
                    ),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  counterStyle: TextStyle(
                    fontSize: 12,
                    color: AppColorStyles.gray3,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 12),
          child: SizedBox(
            height: 52,
            child: ElevatedButton(
              onPressed: _isCreating ? null : _handleCreate,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColorStyles.primary100,
                disabledBackgroundColor: AppColorStyles.gray4,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: _isCreating
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Text(
                      '만들기',
                      style: PretendardTextStyle.semiBold(
                        fontSize: 16,
                        color: Colors.white,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleCreate() async {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('채팅방 이름을 입력해주세요')),
      );
      return;
    }

    setState(() => _isCreating = true);

    try {
      await ref.read(openChatRoomsProvider.notifier).createOpenChatRoom(
            title: title,
            description: _descriptionController.text.trim(),
          );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('오픈 채팅방이 생성되었습니다')),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isCreating = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('생성 실패: $e')),
        );
      }
    }
  }
}
