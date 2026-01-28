// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_setup_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ProfileSetupState {
  bool get isLoading => throw _privateConstructorUsedError;
  String get nickname => throw _privateConstructorUsedError;
  TeamEntity? get favoriteTeam => throw _privateConstructorUsedError;
  BaseballLevelEntity? get baseballLevel => throw _privateConstructorUsedError;
  bool get isNicknameChecked => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ProfileSetupStateCopyWith<ProfileSetupState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileSetupStateCopyWith<$Res> {
  factory $ProfileSetupStateCopyWith(
          ProfileSetupState value, $Res Function(ProfileSetupState) then) =
      _$ProfileSetupStateCopyWithImpl<$Res, ProfileSetupState>;
  @useResult
  $Res call(
      {bool isLoading,
      String nickname,
      TeamEntity? favoriteTeam,
      BaseballLevelEntity? baseballLevel,
      bool isNicknameChecked,
      String? errorMessage});
}

/// @nodoc
class _$ProfileSetupStateCopyWithImpl<$Res, $Val extends ProfileSetupState>
    implements $ProfileSetupStateCopyWith<$Res> {
  _$ProfileSetupStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? nickname = null,
    Object? favoriteTeam = freezed,
    Object? baseballLevel = freezed,
    Object? isNicknameChecked = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_value.copyWith(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      nickname: null == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String,
      favoriteTeam: freezed == favoriteTeam
          ? _value.favoriteTeam
          : favoriteTeam // ignore: cast_nullable_to_non_nullable
              as TeamEntity?,
      baseballLevel: freezed == baseballLevel
          ? _value.baseballLevel
          : baseballLevel // ignore: cast_nullable_to_non_nullable
              as BaseballLevelEntity?,
      isNicknameChecked: null == isNicknameChecked
          ? _value.isNicknameChecked
          : isNicknameChecked // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProfileSetupStateImplCopyWith<$Res>
    implements $ProfileSetupStateCopyWith<$Res> {
  factory _$$ProfileSetupStateImplCopyWith(_$ProfileSetupStateImpl value,
          $Res Function(_$ProfileSetupStateImpl) then) =
      __$$ProfileSetupStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      String nickname,
      TeamEntity? favoriteTeam,
      BaseballLevelEntity? baseballLevel,
      bool isNicknameChecked,
      String? errorMessage});
}

/// @nodoc
class __$$ProfileSetupStateImplCopyWithImpl<$Res>
    extends _$ProfileSetupStateCopyWithImpl<$Res, _$ProfileSetupStateImpl>
    implements _$$ProfileSetupStateImplCopyWith<$Res> {
  __$$ProfileSetupStateImplCopyWithImpl(_$ProfileSetupStateImpl _value,
      $Res Function(_$ProfileSetupStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? nickname = null,
    Object? favoriteTeam = freezed,
    Object? baseballLevel = freezed,
    Object? isNicknameChecked = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_$ProfileSetupStateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      nickname: null == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String,
      favoriteTeam: freezed == favoriteTeam
          ? _value.favoriteTeam
          : favoriteTeam // ignore: cast_nullable_to_non_nullable
              as TeamEntity?,
      baseballLevel: freezed == baseballLevel
          ? _value.baseballLevel
          : baseballLevel // ignore: cast_nullable_to_non_nullable
              as BaseballLevelEntity?,
      isNicknameChecked: null == isNicknameChecked
          ? _value.isNicknameChecked
          : isNicknameChecked // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$ProfileSetupStateImpl implements _ProfileSetupState {
  const _$ProfileSetupStateImpl(
      {this.isLoading = false,
      this.nickname = '',
      this.favoriteTeam,
      this.baseballLevel,
      this.isNicknameChecked = false,
      this.errorMessage});

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final String nickname;
  @override
  final TeamEntity? favoriteTeam;
  @override
  final BaseballLevelEntity? baseballLevel;
  @override
  @JsonKey()
  final bool isNicknameChecked;
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'ProfileSetupState(isLoading: $isLoading, nickname: $nickname, favoriteTeam: $favoriteTeam, baseballLevel: $baseballLevel, isNicknameChecked: $isNicknameChecked, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfileSetupStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.favoriteTeam, favoriteTeam) ||
                other.favoriteTeam == favoriteTeam) &&
            (identical(other.baseballLevel, baseballLevel) ||
                other.baseballLevel == baseballLevel) &&
            (identical(other.isNicknameChecked, isNicknameChecked) ||
                other.isNicknameChecked == isNicknameChecked) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isLoading, nickname,
      favoriteTeam, baseballLevel, isNicknameChecked, errorMessage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfileSetupStateImplCopyWith<_$ProfileSetupStateImpl> get copyWith =>
      __$$ProfileSetupStateImplCopyWithImpl<_$ProfileSetupStateImpl>(
          this, _$identity);
}

abstract class _ProfileSetupState implements ProfileSetupState {
  const factory _ProfileSetupState(
      {final bool isLoading,
      final String nickname,
      final TeamEntity? favoriteTeam,
      final BaseballLevelEntity? baseballLevel,
      final bool isNicknameChecked,
      final String? errorMessage}) = _$ProfileSetupStateImpl;

  @override
  bool get isLoading;
  @override
  String get nickname;
  @override
  TeamEntity? get favoriteTeam;
  @override
  BaseballLevelEntity? get baseballLevel;
  @override
  bool get isNicknameChecked;
  @override
  String? get errorMessage;
  @override
  @JsonKey(ignore: true)
  _$$ProfileSetupStateImplCopyWith<_$ProfileSetupStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
