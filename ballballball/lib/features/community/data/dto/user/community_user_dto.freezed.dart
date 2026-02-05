// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_user_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CommunityUserDto _$CommunityUserDtoFromJson(Map<String, dynamic> json) {
  return _CommunityUserDto.fromJson(json);
}

/// @nodoc
mixin _$CommunityUserDto {
  int get userId => throw _privateConstructorUsedError;
  String get nickname => throw _privateConstructorUsedError;
  @JsonKey(name: 'profileImg', readValue: _readProfileImageKey)
  String? get profileImageKey => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommunityUserDtoCopyWith<CommunityUserDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommunityUserDtoCopyWith<$Res> {
  factory $CommunityUserDtoCopyWith(
          CommunityUserDto value, $Res Function(CommunityUserDto) then) =
      _$CommunityUserDtoCopyWithImpl<$Res, CommunityUserDto>;
  @useResult
  $Res call(
      {int userId,
      String nickname,
      @JsonKey(name: 'profileImg', readValue: _readProfileImageKey)
      String? profileImageKey});
}

/// @nodoc
class _$CommunityUserDtoCopyWithImpl<$Res, $Val extends CommunityUserDto>
    implements $CommunityUserDtoCopyWith<$Res> {
  _$CommunityUserDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? nickname = null,
    Object? profileImageKey = freezed,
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
      profileImageKey: freezed == profileImageKey
          ? _value.profileImageKey
          : profileImageKey // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommunityUserDtoImplCopyWith<$Res>
    implements $CommunityUserDtoCopyWith<$Res> {
  factory _$$CommunityUserDtoImplCopyWith(_$CommunityUserDtoImpl value,
          $Res Function(_$CommunityUserDtoImpl) then) =
      __$$CommunityUserDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int userId,
      String nickname,
      @JsonKey(name: 'profileImg', readValue: _readProfileImageKey)
      String? profileImageKey});
}

/// @nodoc
class __$$CommunityUserDtoImplCopyWithImpl<$Res>
    extends _$CommunityUserDtoCopyWithImpl<$Res, _$CommunityUserDtoImpl>
    implements _$$CommunityUserDtoImplCopyWith<$Res> {
  __$$CommunityUserDtoImplCopyWithImpl(_$CommunityUserDtoImpl _value,
      $Res Function(_$CommunityUserDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? nickname = null,
    Object? profileImageKey = freezed,
  }) {
    return _then(_$CommunityUserDtoImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      nickname: null == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String,
      profileImageKey: freezed == profileImageKey
          ? _value.profileImageKey
          : profileImageKey // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CommunityUserDtoImpl implements _CommunityUserDto {
  const _$CommunityUserDtoImpl(
      {this.userId = 0,
      this.nickname = '',
      @JsonKey(name: 'profileImg', readValue: _readProfileImageKey)
      this.profileImageKey});

  factory _$CommunityUserDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommunityUserDtoImplFromJson(json);

  @override
  @JsonKey()
  final int userId;
  @override
  @JsonKey()
  final String nickname;
  @override
  @JsonKey(name: 'profileImg', readValue: _readProfileImageKey)
  final String? profileImageKey;

  @override
  String toString() {
    return 'CommunityUserDto(userId: $userId, nickname: $nickname, profileImageKey: $profileImageKey)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommunityUserDtoImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.profileImageKey, profileImageKey) ||
                other.profileImageKey == profileImageKey));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, nickname, profileImageKey);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommunityUserDtoImplCopyWith<_$CommunityUserDtoImpl> get copyWith =>
      __$$CommunityUserDtoImplCopyWithImpl<_$CommunityUserDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommunityUserDtoImplToJson(
      this,
    );
  }
}

abstract class _CommunityUserDto implements CommunityUserDto {
  const factory _CommunityUserDto(
      {final int userId,
      final String nickname,
      @JsonKey(name: 'profileImg', readValue: _readProfileImageKey)
      final String? profileImageKey}) = _$CommunityUserDtoImpl;

  factory _CommunityUserDto.fromJson(Map<String, dynamic> json) =
      _$CommunityUserDtoImpl.fromJson;

  @override
  int get userId;
  @override
  String get nickname;
  @override
  @JsonKey(name: 'profileImg', readValue: _readProfileImageKey)
  String? get profileImageKey;
  @override
  @JsonKey(ignore: true)
  _$$CommunityUserDtoImplCopyWith<_$CommunityUserDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
