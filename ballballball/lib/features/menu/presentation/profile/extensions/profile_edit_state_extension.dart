import 'dart:io';

import 'package:flutter/material.dart';

import '../profile_edit_state.dart';

extension ProfileEditStateExtension on ProfileEditState {
  /// 닉네임 에러 메시지 추출
  String? getNicknameError() {
    const nicknameErrors = {
      '이미 사용중인 닉네임입니다.',
      '닉네임 중복 확인을 해주세요.',
      '닉네임을 입력해주세요.',
      '닉네임은 2~12자로 입력해주세요.',
      '닉네임 확인에 실패했습니다.',
    };
    return nicknameErrors.contains(errorMessage) ? errorMessage : null;
  }

  /// 닉네임 성공 메시지
  String? getNicknameSuccess(String? initialNickname) {
    if (isNicknameChecked &&
        errorMessage == null &&
        nickname.trim().isNotEmpty) {
      return '사용 가능한 닉네임입니다.';
    }
    return null;
  }

  /// 프로필 이미지 Provider 생성
  ImageProvider? getProfileImageProvider() {
    if (localImagePath != null && localImagePath!.isNotEmpty) {
      return FileImage(File(localImagePath!));
    }
    if (profileImageUrl != null && profileImageUrl!.isNotEmpty) {
      return NetworkImage(profileImageUrl!);
    }
    return null;
  }
}
