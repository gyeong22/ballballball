import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/app_color_styles.dart';
import '../../../community/presentation/community_list/community_list_provider.dart';
import '../../data/repository/user_repository_provider.dart';
import '../menu/menu_provider.dart';

/// 프로필 수정 화면
class ProfileEditScreen extends ConsumerStatefulWidget {
  final String? profileImageUrl;
  final String? initialNickname;
  final String? initialComment;
  final Future<void> Function(String nickname, String comment)? onSave;

  const ProfileEditScreen({
    super.key,
    this.profileImageUrl,
    this.initialNickname,
    this.initialComment,
    this.onSave,
  });

  @override
  ConsumerState<ProfileEditScreen> createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends ConsumerState<ProfileEditScreen> {
  late final TextEditingController _nicknameController;
  late final TextEditingController _commentController;
  final ImagePicker _imagePicker = ImagePicker();
  String? _currentProfileImageUrl;
  String? _localImagePath;
  bool _isUploadingImage = false;

  @override
  void initState() {
    super.initState();
    _nicknameController =
        TextEditingController(text: widget.initialNickname ?? '');
    _commentController =
        TextEditingController(text: widget.initialComment ?? '');
    _currentProfileImageUrl = widget.profileImageUrl;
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

  String _guessContentType(XFile file) {
    final mime = file.mimeType;
    if (mime != null && mime.isNotEmpty) return mime;

    final path = file.path.toLowerCase();
    if (path.endsWith('.png')) return 'image/png';
    if (path.endsWith('.webp')) return 'image/webp';
    if (path.endsWith('.gif')) return 'image/gif';
    return 'image/jpeg';
  }

  Future<void> _handleChangePhoto() async {
    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (image == null) return;

    setState(() {
      _localImagePath = image.path;
      _isUploadingImage = true;
    });

    try {
      final contentType = _guessContentType(image);
      final repository = ref.read(userRepositoryProvider);
      final presigned = await repository.getPresignedUrl(
        contentType: contentType,
        folder: 'profile',
      );

      if (presigned.uploadUrl == null || presigned.key == null) {
        throw Exception('presigned url not available');
      }

      final bytes = await image.readAsBytes();
      final uploadDio = Dio();
      await uploadDio.put(
        presigned.uploadUrl!,
        data: bytes,
        options: Options(headers: {
          'Content-Type': contentType,
        }),
      );

      final updated = await repository.updateProfileImage(
        key: presigned.key!,
      );

      await ref.read(menuNotifierProvider.notifier).refresh();
      ref.read(communityListNotifierProvider.notifier).loadPosts(refresh: true);

      if (mounted) {
        setState(() {
          _currentProfileImageUrl = updated.url ?? _currentProfileImageUrl;
          _localImagePath = null;
        });
      }
    } catch (e) {
      if (mounted) {
        String message = '이미지 업로드에 실패했습니다.';
        if (e is DioException) {
          final status = e.response?.statusCode;
          final data = e.response?.data;
          if (status != null) {
            message = '이미지 업로드 실패 (HTTP $status)';
          }
          if (data != null) {
            message = '$message$data';
          }
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)),
        );
        setState(() {
          _localImagePath = null;
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _isUploadingImage = false;
        });
      }
    }
  }

  ImageProvider? _buildProfileImageProvider() {
    if (_localImagePath != null && _localImagePath!.isNotEmpty) {
      return FileImage(File(_localImagePath!));
    }
    if (_currentProfileImageUrl != null &&
        _currentProfileImageUrl!.isNotEmpty) {
      return NetworkImage(_currentProfileImageUrl!);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final imageProvider = _buildProfileImageProvider();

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
                        onTap: _isUploadingImage ? null : _handleChangePhoto,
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
                          child: _isUploadingImage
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
