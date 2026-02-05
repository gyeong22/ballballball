import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/app_color_styles.dart';
import 'profile_edit_provider.dart';
import 'profile_edit_state.dart';

class ProfileEditScreen extends ConsumerStatefulWidget {
  final String? profileImageUrl;
  final String? initialNickname;
  final String? initialComment;

  const ProfileEditScreen({
    super.key,
    this.profileImageUrl,
    this.initialNickname,
    this.initialComment,
  });

  @override
  ConsumerState<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends ConsumerState<ProfileEditScreen> {
  late final TextEditingController _nicknameController;
  late final TextEditingController _commentController;
  final ImagePicker _imagePicker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _nicknameController = TextEditingController(text: widget.initialNickname ?? '');
    _commentController = TextEditingController(text: widget.initialComment ?? '');
  }

  @override
  void dispose() {
    _nicknameController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    final notifier = ref.read(
      profileEditNotifierProvider(
        initialNickname: widget.initialNickname,
        initialComment: widget.initialComment,
        initialProfileImageUrl: widget.profileImageUrl,
      ).notifier,
    );

    notifier.updateNickname(_nicknameController.text.trim());
    notifier.updateComment(_commentController.text.trim());

    final success = await notifier.saveProfile(widget.initialNickname);
    if (success && mounted) {
      Navigator.pop(context);
    }
  }

  Future<void> _handleChangePhoto() async {
    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (image == null) return;

    ref
        .read(
          profileEditNotifierProvider(
            initialNickname: widget.initialNickname,
            initialComment: widget.initialComment,
            initialProfileImageUrl: widget.profileImageUrl,
          ).notifier,
        )
        .uploadProfileImage(image);
  }

  ImageProvider? _buildProfileImageProvider(String? profileImageUrl, String? localImagePath) {
    if (localImagePath != null && localImagePath.isNotEmpty) {
      return FileImage(File(localImagePath));
    }
    if (profileImageUrl != null && profileImageUrl.isNotEmpty) {
      return NetworkImage(profileImageUrl);
    }
    return null;
  }

  String? _getNicknameError(ProfileEditState state) {
    const nicknameErrors = {
      '이미 사용중인 닉네임입니다.',
      '닉네임 중복 확인을 해주세요.',
      '닉네임을 입력해주세요.',
      '닉네임은 2~12자로 입력해주세요.',
      '닉네임 확인에 실패했습니다.',
    };
    return nicknameErrors.contains(state.errorMessage) ? state.errorMessage : null;
  }

  String? _getNicknameSuccess(ProfileEditState state, String? initialNickname) {
    if (state.isNicknameChecked &&
        state.errorMessage == null &&
        state.nickname.trim().isNotEmpty) {
      return '사용 가능한 닉네임입니다.';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(
      profileEditNotifierProvider(
        initialNickname: widget.initialNickname,
        initialComment: widget.initialComment,
        initialProfileImageUrl: widget.profileImageUrl,
      ),
    );

    final imageProvider = _buildProfileImageProvider(
      state.profileImageUrl,
      state.localImagePath,
    );

    ref.listen(
      profileEditNotifierProvider(
        initialNickname: widget.initialNickname,
        initialComment: widget.initialComment,
        initialProfileImageUrl: widget.profileImageUrl,
      ),
      (previous, next) {
        if (next.errorMessage != null && next.errorMessage != previous?.errorMessage) {
          // 닉네임 관련 에러는 입력 필드 아래에만 표시하고 스낵바에는 표시하지 않음
          if (_getNicknameError(next) == null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(next.errorMessage!)),
            );
          }
        }
      },
    );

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
            onPressed: state.isSaving ? null : _handleSave,
            child: state.isSaving
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text(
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
                        image: imageProvider != null
                            ? DecorationImage(
                                image: imageProvider,
                                fit: BoxFit.cover,
                              )
                            : null,
                      ),
                      child: imageProvider == null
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
                        onTap: state.isUploadingImage ? null : _handleChangePhoto,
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
                          child: state.isUploadingImage
                              ? const Padding(
                                  padding: EdgeInsets.all(4),
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(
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
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _ProfileTextField(
                    controller: _nicknameController,
                    hintText: '닉네임을 입력해주세요',
                    maxLength: 12,
                    onChanged: (value) {
                      ref
                          .read(
                            profileEditNotifierProvider(
                              initialNickname: widget.initialNickname,
                              initialComment: widget.initialComment,
                              initialProfileImageUrl: widget.profileImageUrl,
                            ).notifier,
                          )
                          .updateNickname(value);
                    },
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 74,
                  height: 56,
                  child: OutlinedButton(
                    onPressed: state.isCheckingNickname
                        ? null
                        : () {
                            ref
                                .read(
                                  profileEditNotifierProvider(
                                    initialNickname: widget.initialNickname,
                                    initialComment: widget.initialComment,
                                    initialProfileImageUrl: widget.profileImageUrl,
                                  ).notifier,
                                )
                                .checkNickname(widget.initialNickname ?? '');
                          },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF0096E9),
                      side: const BorderSide(color: Color(0xFF0096E9)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                      padding: EdgeInsets.zero,
                    ),
                    child: state.isCheckingNickname
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text(
                            '확인',
                            style: TextStyle(
                              fontFamily: 'KBO Dia Gothic',
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              color: Color(0xFF0096E9),
                            ),
                          ),
                  ),
                ),
              ],
            ),
            if (_getNicknameError(state) != null) ...[
              const SizedBox(height: 4),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  _getNicknameError(state)!,
                  style: const TextStyle(
                    fontFamily: 'KBO Dia Gothic',
                    fontWeight: FontWeight.w300,
                    fontSize: 12,
                    color: Colors.red,
                  ),
                ),
              ),
            ],
            if (_getNicknameSuccess(state, widget.initialNickname) != null) ...[
              const SizedBox(height: 4),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  _getNicknameSuccess(state, widget.initialNickname)!,
                  style: const TextStyle(
                    fontFamily: 'KBO Dia Gothic',
                    fontWeight: FontWeight.w300,
                    fontSize: 12,
                    color: Color(0xFF0096E9),
                  ),
                ),
              ),
            ],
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
  final int? maxLength;
  final ValueChanged<String>? onChanged;

  const _ProfileTextField({
    required this.controller,
    required this.hintText,
    this.maxLines = 1,
    this.maxLength,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      maxLength: maxLength,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(
          fontFamily: 'Gothic A1',
          fontWeight: FontWeight.w500,
          fontSize: 16,
          color: AppColorStyles.black,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColorStyles.gray4, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColorStyles.gray4, width: 1.5),
        ),
        counterText: '', // maxLength 카운터 숨기기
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
