import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../community/presentation/community_list/community_list_provider.dart';
import '../../data/repository/user_repository_provider.dart';
import '../menu/menu_provider.dart';
import 'profile_edit_state.dart';

part 'profile_edit_provider.g.dart';

@riverpod
class ProfileEditNotifier extends _$ProfileEditNotifier {
  @override
  ProfileEditState build({
    String? initialNickname,
    String? initialComment,
    String? initialProfileImageUrl,
  }) {
    return ProfileEditState(
      nickname: initialNickname ?? '',
      comment: initialComment ?? '',
      profileImageUrl: initialProfileImageUrl,
    );
  }

  void updateNickname(String value) {
    state = state.copyWith(nickname: value);
  }

  void updateComment(String value) {
    state = state.copyWith(comment: value);
  }

  Future<bool> saveProfile() async {
    if (state.isSaving) return false;

    state = state.copyWith(isSaving: true, errorMessage: null, saveSuccess: false);

    try {
      final repository = ref.read(userRepositoryProvider);
      await repository.editProfile(
        nickname: state.nickname.isEmpty ? null : state.nickname,
        comment: state.comment.isEmpty ? null : state.comment,
      );

      await ref.read(menuNotifierProvider.notifier).refresh();
      ref.read(communityListNotifierProvider.notifier).loadPosts(refresh: true);

      state = state.copyWith(isSaving: false, saveSuccess: true);
      return true;
    } catch (e) {
      state = state.copyWith(
        isSaving: false,
        errorMessage: '프로필 저장에 실패했습니다.',
      );
      return false;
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

  Future<void> uploadProfileImage(XFile image) async {
    if (state.isUploadingImage) return;

    state = state.copyWith(
      localImagePath: image.path,
      isUploadingImage: true,
      errorMessage: null,
    );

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

      state = state.copyWith(
        profileImageUrl: updated.url ?? state.profileImageUrl,
        localImagePath: null,
        isUploadingImage: false,
      );
    } catch (e) {
      String message = '이미지 업로드에 실패했습니다.';
      if (e is DioException) {
        final status = e.response?.statusCode;
        if (status != null) {
          message = '이미지 업로드 실패 (HTTP $status)';
        }
      }
      state = state.copyWith(
        localImagePath: null,
        isUploadingImage: false,
        errorMessage: message,
      );
    }
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }
}
