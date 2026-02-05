import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/dio_provider.dart';
import '../../../auth/data/profile_setup/data_source/profile_setup_data_source_impl.dart';
import '../../../community/presentation/community_list/community_list_provider.dart';
import '../../../companion/presentation/companion_list/companion_list_provider.dart';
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
    final trimmed = value.trim();
    final currentTrimmed = state.nickname.trim();

    String? error;
    if (trimmed.isNotEmpty && (trimmed.length < 2 || trimmed.length > 12)) {
      error = '닉네임은 2~12자로 입력해주세요.';
    }

    // 닉네임이 실제로 변경된 경우에만 isNicknameChecked를 false로 리셋
    state = state.copyWith(
      nickname: value,
      isNicknameChecked: trimmed == currentTrimmed ? state.isNicknameChecked : false,
      errorMessage: error,
    );
  }

  void updateComment(String value) {
    state = state.copyWith(comment: value);
  }

  Future<void> checkNickname(String initialNickname) async {
    final nickname = state.nickname.trim();

    // 닉네임이 비어있는 경우
    if (nickname.isEmpty) {
      state = state.copyWith(
        isNicknameChecked: false,
        errorMessage: '닉네임을 입력해주세요.',
      );
      return;
    }

    // 닉네임 길이 검증
    if (nickname.length < 2 || nickname.length > 12) {
      state = state.copyWith(
        isNicknameChecked: false,
        errorMessage: '닉네임은 2~12자로 입력해주세요.',
      );
      return;
    }

    // 원래 닉네임과 같으면 중복 체크 생략
    if (nickname == initialNickname) {
      state = state.copyWith(
        isCheckingNickname: false,
        isNicknameChecked: true,
        errorMessage: null,
      );
      return;
    }

    // API 호출하여 중복 확인
    state = state.copyWith(isCheckingNickname: true, errorMessage: null);
    try {
      final dataSource = ProfileSetupDataSourceImpl(ref.read(dioProvider));
      final response = await dataSource.fetchNicknameAvailability(nickname);
      final isAvailable = response.data.available;

      state = state.copyWith(
        isCheckingNickname: false,
        isNicknameChecked: isAvailable,
        errorMessage: isAvailable ? null : '이미 사용중인 닉네임입니다.',
      );
    } catch (e) {
      state = state.copyWith(
        isCheckingNickname: false,
        isNicknameChecked: false,
        errorMessage: '닉네임 확인에 실패했습니다.',
      );
    }
  }

  Future<bool> saveProfile(String? initialNickname) async {
    if (state.isSaving) return false;

    final currentNickname = state.nickname.trim();
    final initial = initialNickname?.trim() ?? '';

    // 닉네임이 실제로 변경되었는데 중복 확인을 안 한 경우
    if (currentNickname.isNotEmpty && currentNickname != initial && !state.isNicknameChecked) {
      state = state.copyWith(
        errorMessage: '닉네임 중복 확인을 해주세요.',
      );
      return false;
    }

    state = state.copyWith(isSaving: true, errorMessage: null, saveSuccess: false);

    try {
      final repository = ref.read(userRepositoryProvider);
      await repository.editProfile(
        nickname: state.nickname.isEmpty ? null : state.nickname,
        comment: state.comment.isEmpty ? null : state.comment,
      );

      await ref.read(menuNotifierProvider.notifier).refresh();
      ref.read(communityListNotifierProvider.notifier).loadPosts(refresh: true);
      ref.read(companionListNotifierProvider.notifier).refresh();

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
