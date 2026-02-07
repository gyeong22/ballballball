// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member_select_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$DutchpayMember {
  int get userId => throw _privateConstructorUsedError;
  String get nickname => throw _privateConstructorUsedError;
  String? get profileImageUrl => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $DutchpayMemberCopyWith<DutchpayMember> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DutchpayMemberCopyWith<$Res> {
  factory $DutchpayMemberCopyWith(
          DutchpayMember value, $Res Function(DutchpayMember) then) =
      _$DutchpayMemberCopyWithImpl<$Res, DutchpayMember>;
  @useResult
  $Res call({int userId, String nickname, String? profileImageUrl});
}

/// @nodoc
class _$DutchpayMemberCopyWithImpl<$Res, $Val extends DutchpayMember>
    implements $DutchpayMemberCopyWith<$Res> {
  _$DutchpayMemberCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? nickname = null,
    Object? profileImageUrl = freezed,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      nickname: null == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String,
      profileImageUrl: freezed == profileImageUrl
          ? _value.profileImageUrl
          : profileImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DutchpayMemberImplCopyWith<$Res>
    implements $DutchpayMemberCopyWith<$Res> {
  factory _$$DutchpayMemberImplCopyWith(_$DutchpayMemberImpl value,
          $Res Function(_$DutchpayMemberImpl) then) =
      __$$DutchpayMemberImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int userId, String nickname, String? profileImageUrl});
}

/// @nodoc
class __$$DutchpayMemberImplCopyWithImpl<$Res>
    extends _$DutchpayMemberCopyWithImpl<$Res, _$DutchpayMemberImpl>
    implements _$$DutchpayMemberImplCopyWith<$Res> {
  __$$DutchpayMemberImplCopyWithImpl(
      _$DutchpayMemberImpl _value, $Res Function(_$DutchpayMemberImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? nickname = null,
    Object? profileImageUrl = freezed,
  }) {
    return _then(_$DutchpayMemberImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      nickname: null == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String,
      profileImageUrl: freezed == profileImageUrl
          ? _value.profileImageUrl
          : profileImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$DutchpayMemberImpl implements _DutchpayMember {
  const _$DutchpayMemberImpl(
      {required this.userId, required this.nickname, this.profileImageUrl});

  @override
  final int userId;
  @override
  final String nickname;
  @override
  final String? profileImageUrl;

  @override
  String toString() {
    return 'DutchpayMember(userId: $userId, nickname: $nickname, profileImageUrl: $profileImageUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DutchpayMemberImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.profileImageUrl, profileImageUrl) ||
                other.profileImageUrl == profileImageUrl));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, nickname, profileImageUrl);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DutchpayMemberImplCopyWith<_$DutchpayMemberImpl> get copyWith =>
      __$$DutchpayMemberImplCopyWithImpl<_$DutchpayMemberImpl>(
          this, _$identity);
}

abstract class _DutchpayMember implements DutchpayMember {
  const factory _DutchpayMember(
      {required final int userId,
      required final String nickname,
      final String? profileImageUrl}) = _$DutchpayMemberImpl;

  @override
  int get userId;
  @override
  String get nickname;
  @override
  String? get profileImageUrl;
  @override
  @JsonKey(ignore: true)
  _$$DutchpayMemberImplCopyWith<_$DutchpayMemberImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$MemberSelectState {
  List<DutchpayMember> get allMembers => throw _privateConstructorUsedError;
  List<int> get selectedUserIds => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $MemberSelectStateCopyWith<MemberSelectState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MemberSelectStateCopyWith<$Res> {
  factory $MemberSelectStateCopyWith(
          MemberSelectState value, $Res Function(MemberSelectState) then) =
      _$MemberSelectStateCopyWithImpl<$Res, MemberSelectState>;
  @useResult
  $Res call({List<DutchpayMember> allMembers, List<int> selectedUserIds});
}

/// @nodoc
class _$MemberSelectStateCopyWithImpl<$Res, $Val extends MemberSelectState>
    implements $MemberSelectStateCopyWith<$Res> {
  _$MemberSelectStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? allMembers = null,
    Object? selectedUserIds = null,
  }) {
    return _then(_value.copyWith(
      allMembers: null == allMembers
          ? _value.allMembers
          : allMembers // ignore: cast_nullable_to_non_nullable
              as List<DutchpayMember>,
      selectedUserIds: null == selectedUserIds
          ? _value.selectedUserIds
          : selectedUserIds // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MemberSelectStateImplCopyWith<$Res>
    implements $MemberSelectStateCopyWith<$Res> {
  factory _$$MemberSelectStateImplCopyWith(_$MemberSelectStateImpl value,
          $Res Function(_$MemberSelectStateImpl) then) =
      __$$MemberSelectStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<DutchpayMember> allMembers, List<int> selectedUserIds});
}

/// @nodoc
class __$$MemberSelectStateImplCopyWithImpl<$Res>
    extends _$MemberSelectStateCopyWithImpl<$Res, _$MemberSelectStateImpl>
    implements _$$MemberSelectStateImplCopyWith<$Res> {
  __$$MemberSelectStateImplCopyWithImpl(_$MemberSelectStateImpl _value,
      $Res Function(_$MemberSelectStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? allMembers = null,
    Object? selectedUserIds = null,
  }) {
    return _then(_$MemberSelectStateImpl(
      allMembers: null == allMembers
          ? _value._allMembers
          : allMembers // ignore: cast_nullable_to_non_nullable
              as List<DutchpayMember>,
      selectedUserIds: null == selectedUserIds
          ? _value._selectedUserIds
          : selectedUserIds // ignore: cast_nullable_to_non_nullable
              as List<int>,
    ));
  }
}

/// @nodoc

class _$MemberSelectStateImpl extends _MemberSelectState {
  const _$MemberSelectStateImpl(
      {final List<DutchpayMember> allMembers = const [],
      final List<int> selectedUserIds = const []})
      : _allMembers = allMembers,
        _selectedUserIds = selectedUserIds,
        super._();

  final List<DutchpayMember> _allMembers;
  @override
  @JsonKey()
  List<DutchpayMember> get allMembers {
    if (_allMembers is EqualUnmodifiableListView) return _allMembers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_allMembers);
  }

  final List<int> _selectedUserIds;
  @override
  @JsonKey()
  List<int> get selectedUserIds {
    if (_selectedUserIds is EqualUnmodifiableListView) return _selectedUserIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_selectedUserIds);
  }

  @override
  String toString() {
    return 'MemberSelectState(allMembers: $allMembers, selectedUserIds: $selectedUserIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MemberSelectStateImpl &&
            const DeepCollectionEquality()
                .equals(other._allMembers, _allMembers) &&
            const DeepCollectionEquality()
                .equals(other._selectedUserIds, _selectedUserIds));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_allMembers),
      const DeepCollectionEquality().hash(_selectedUserIds));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MemberSelectStateImplCopyWith<_$MemberSelectStateImpl> get copyWith =>
      __$$MemberSelectStateImplCopyWithImpl<_$MemberSelectStateImpl>(
          this, _$identity);
}

abstract class _MemberSelectState extends MemberSelectState {
  const factory _MemberSelectState(
      {final List<DutchpayMember> allMembers,
      final List<int> selectedUserIds}) = _$MemberSelectStateImpl;
  const _MemberSelectState._() : super._();

  @override
  List<DutchpayMember> get allMembers;
  @override
  List<int> get selectedUserIds;
  @override
  @JsonKey(ignore: true)
  _$$MemberSelectStateImplCopyWith<_$MemberSelectStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
