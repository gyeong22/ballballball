import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_edit_state.freezed.dart';

@freezed
class ProfileEditState with _$ProfileEditState {
  const factory ProfileEditState({
    @Default('') String nickname,
    @Default('') String comment,
    String? profileImageUrl,
    String? localImagePath,
    @Default(false) bool isUploadingImage,
    @Default(false) bool isSaving,
    @Default(false) bool isCheckingNickname,
    @Default(false) bool isNicknameChecked,
    String? errorMessage,
    @Default(false) bool saveSuccess,
  }) = _ProfileEditState;
}
