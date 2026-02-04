import 'package:flutter/material.dart';

import '../../../../core/theme/app_color_styles.dart';

/// 프로필 수정 화면
class ProfileEditScreen extends StatefulWidget {
  final String? profileImageUrl;
  final String? initialNickname;
  final String? initialComment;
  final Future<void> Function(String nickname, String comment)? onSave;
  final VoidCallback? onChangePhoto;

  const ProfileEditScreen({
    super.key,
    this.profileImageUrl,
    this.initialNickname,
    this.initialComment,
    this.onSave,
    this.onChangePhoto,
  });

  @override
  State<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  late final TextEditingController _nicknameController;
  late final TextEditingController _commentController;

  @override
  void initState() {
    super.initState();
    _nicknameController =
        TextEditingController(text: widget.initialNickname ?? '');
    _commentController =
        TextEditingController(text: widget.initialComment ?? '');
  }

  @override
  void dispose() {
    _nicknameController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    final nickname = _nicknameController.text.trim();
    final comment = _commentController.text.trim();

    if (widget.onSave != null) {
      await widget.onSave!(nickname, comment);
    }

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorStyles.white,
      appBar: AppBar(
        backgroundColor: AppColorStyles.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColorStyles.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          '프로필수정',
          style: TextStyle(
            fontFamily: 'Gothic A1',
            fontWeight: FontWeight.w500,
            fontSize: 16,
            color: AppColorStyles.black,
          ),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: _handleSave,
            child: const Text(
              '완료',
              style: TextStyle(
                fontFamily: 'KBO Dia Gothic',
                fontWeight: FontWeight.w300,
                fontSize: 16,
                color: AppColorStyles.black,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Center(
              child: SizedBox(
                width: 96,
                height: 92,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 96,
                      height: 92,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF9F9F9),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.25),
                            blurRadius: 4,
                            offset: const Offset(0, 4),
                          ),
                        ],
                        image: widget.profileImageUrl != null
                            ? DecorationImage(
                                image: NetworkImage(widget.profileImageUrl!),
                                fit: BoxFit.cover,
                              )
                            : null,
                      ),
                      child: widget.profileImageUrl == null
                          ? const Icon(
                              Icons.person,
                              color: AppColorStyles.gray3,
                              size: 36,
                            )
                          : null,
                    ),
                    Positioned(
                      right: -2,
                      bottom: -2,
                      child: InkWell(
                        onTap: widget.onChangePhoto,
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          width: 25,
                          height: 25,
                          decoration: BoxDecoration(
                            color: AppColorStyles.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFFE5E5E5),
                              width: 0.2,
                            ),
                          ),
                          child: const Icon(
                            Icons.photo_camera_outlined,
                            size: 14,
                            color: Color(0xFF727272),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              '닉네임',
              style: TextStyle(
                fontFamily: 'Gothic A1',
                fontWeight: FontWeight.w500,
                fontSize: 16,
                color: Color(0xFF121212),
              ),
            ),
            const SizedBox(height: 8),
            _ProfileTextField(
              controller: _nicknameController,
              hintText: '닉네임을 입력해주세요',
            ),
            const SizedBox(height: 18),
            const Text(
              '내소개',
              style: TextStyle(
                fontFamily: 'Gothic A1',
                fontWeight: FontWeight.w500,
                fontSize: 16,
                color: Color(0xFF121212),
              ),
            ),
            const SizedBox(height: 8),
            _ProfileTextField(
              controller: _commentController,
              hintText: '자기소개를 입력해주세요',
              maxLines: 2,
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _ProfileTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final int maxLines;

  const _ProfileTextField({
    required this.controller,
    required this.hintText,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(
          fontFamily: 'Gothic A1',
          fontWeight: FontWeight.w500,
          fontSize: 16,
          color: AppColorStyles.black,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColorStyles.gray4, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColorStyles.gray4, width: 1.5),
        ),
      ),
      style: const TextStyle(
        fontFamily: 'Gothic A1',
        fontWeight: FontWeight.w500,
        fontSize: 16,
        color: AppColorStyles.black,
      ),
    );
  }
}
