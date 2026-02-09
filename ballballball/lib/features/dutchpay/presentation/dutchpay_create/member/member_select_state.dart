import 'package:freezed_annotation/freezed_annotation.dart';

part 'member_select_state.freezed.dart';

/// 인원선택 화면에서 사용하는 멤버 모델
@freezed
class DutchpayMember with _$DutchpayMember {
  const factory DutchpayMember({
    required int userId,
    required String nickname,
    String? profileImageUrl,
  }) = _DutchpayMember;
}

/// 인원선택 화면 State
@freezed
class MemberSelectState with _$MemberSelectState {
  const factory MemberSelectState({
    @Default([]) List<DutchpayMember> allMembers,
    @Default([]) List<int> selectedUserIds,
  }) = _MemberSelectState;

  const MemberSelectState._();

  /// 선택된 멤버 리스트
  List<DutchpayMember> get members =>
      allMembers.where((m) => selectedUserIds.contains(m.userId)).toList();
}
