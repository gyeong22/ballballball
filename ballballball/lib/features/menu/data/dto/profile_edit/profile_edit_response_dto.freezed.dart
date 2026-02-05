// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_edit_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProfileEditResponseDto _$ProfileEditResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _ProfileEditResponseDto.fromJson(json);
}

/// @nodoc
mixin _$ProfileEditResponseDto {
  String? get profileImageUrl => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  String? get comment => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProfileEditResponseDtoCopyWith<ProfileEditResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileEditResponseDtoCopyWith<$Res> {
  factory $ProfileEditResponseDtoCopyWith(ProfileEditResponseDto value,
          $Res Function(ProfileEditResponseDto) then) =
      _$ProfileEditResponseDtoCopyWithImpl<$Res, ProfileEditResponseDto>;
  @useResult
  $Res call({String? profileImageUrl, String? nickname, String? comment});
}

/// @nodoc
class _$ProfileEditResponseDtoCopyWithImpl<$Res,
        $Val extends ProfileEditResponseDto>
    implements $ProfileEditResponseDtoCopyWith<$Res> {
  _$ProfileEditResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profileImageUrl = freezed,
    Object? nickname = freezed,
    Object? comment = freezed,
  }) {
    return _then(_value.copyWith(
      profileImageUrl: freezed == profileImageUrl
          ? _value.profileImageUrl
          : profileImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      comment: freezed == comment
          ? _value.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProfileEditResponseDtoImplCopyWith<$Res>
    implements $ProfileEditResponseDtoCopyWith<$Res> {
  factory _$$ProfileEditResponseDtoImplCopyWith(
          _$ProfileEditResponseDtoImpl value,
          $Res Function(_$ProfileEditResponseDtoImpl) then) =
      __$$ProfileEditResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? profileImageUrl, String? nickname, String? comment});
}

/// @nodoc
class __$$ProfileEditResponseDtoImplCopyWithImpl<$Res>
    extends _$ProfileEditResponseDtoCopyWithImpl<$Res,
        _$ProfileEditResponseDtoImpl>
    implements _$$ProfileEditResponseDtoImplCopyWith<$Res> {
  __$$ProfileEditResponseDtoImplCopyWithImpl(
      _$ProfileEditResponseDtoImpl _value,
      $Res Function(_$ProfileEditResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profileImageUrl = freezed,
    Object? nickname = freezed,
    Object? comment = freezed,
  }) {
    return _then(_$ProfileEditResponseDtoImpl(
      profileImageUrl: freezed == profileImageUrl
          ? _value.profileImageUrl
          : profileImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      comment: freezed == comment
          ? _value.comment
          : comment // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProfileEditResponseDtoImpl implements _ProfileEditResponseDto {
  const _$ProfileEditResponseDtoImpl(
      {this.profileImageUrl, this.nickname, this.comment});

  factory _$ProfileEditResponseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProfileEditResponseDtoImplFromJson(json);

  @override
  final String? profileImageUrl;
  @override
  final String? nickname;
  @override
  final String? comment;

  @override
  String toString() {
    return 'ProfileEditResponseDto(profileImageUrl: $profileImageUrl, nickname: $nickname, comment: $comment)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfileEditResponseDtoImpl &&
            (identical(other.profileImageUrl, profileImageUrl) ||
                other.profileImageUrl == profileImageUrl) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.comment, comment) || other.comment == comment));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, profileImageUrl, nickname, comment);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfileEditResponseDtoImplCopyWith<_$ProfileEditResponseDtoImpl>
      get copyWith => __$$ProfileEditResponseDtoImplCopyWithImpl<
          _$ProfileEditResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfileEditResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _ProfileEditResponseDto implements ProfileEditResponseDto {
  const factory _ProfileEditResponseDto(
      {final String? profileImageUrl,
      final String? nickname,
      final String? comment}) = _$ProfileEditResponseDtoImpl;

  factory _ProfileEditResponseDto.fromJson(Map<String, dynamic> json) =
      _$ProfileEditResponseDtoImpl.fromJson;

  @override
  String? get profileImageUrl;
  @override
  String? get nickname;
  @override
  String? get comment;
  @override
  @JsonKey(ignore: true)
  _$$ProfileEditResponseDtoImplCopyWith<_$ProfileEditResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
