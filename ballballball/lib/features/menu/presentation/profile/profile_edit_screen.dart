import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/app_color_styles.dart';
import 'extensions/profile_edit_state_extension.dart';
import 'profile_edit_provider.dart';
import 'widgets/comment_input_section.dart';
import 'widgets/nickname_input_section.dart';
import 'widgets/profile_image_section.dart';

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

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(
      profileEditNotifierProvider(
        initialNickname: widget.initialNickname,
        initialComment: widget.initialComment,
        initialProfileImageUrl: widget.profileImageUrl,
      ),
    );

    // Listen to error messages (non-nickname errors only)
    ref.listen(
      profileEditNotifierProvider(
        initialNickname: widget.initialNickname,
        initialComment: widget.initialComment,
        initialProfileImageUrl: widget.profileImageUrl,
      ),
      (previous, next) {
        if (next.errorMessage != null && next.errorMessage != previous?.errorMessage) {
          // 닉네임 관련 에러는 입력 필드 아래에만 표시하고 스낵바에는 표시하지 않음
          if (next.getNicknameError() == null) {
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
            ProfileImageSection(
              imageProvider: state.getProfileImageProvider(),
              isUploading: state.isUploadingImage,
              onChangePhoto: _handleChangePhoto,
            ),
            const SizedBox(height: 24),
            NicknameInputSection(
              controller: _nicknameController,
              isCheckingNickname: state.isCheckingNickname,
              errorMessage: state.getNicknameError(),
              successMessage: state.getNicknameSuccess(widget.initialNickname),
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
              onCheckNickname: () {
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
            ),
            const SizedBox(height: 18),
            CommentInputSection(
              controller: _commentController,
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
