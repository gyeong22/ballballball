// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_summary_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserSummaryDto _$UserSummaryDtoFromJson(Map<String, dynamic> json) {
  return _UserSummaryDto.fromJson(json);
}

/// @nodoc
mixin _$UserSummaryDto {
  int? get userId => throw _privateConstructorUsedError;
  String? get profileImg => throw _privateConstructorUsedError;
  String? get nickname => throw _privateConstructorUsedError;
  String? get ageRange => throw _privateConstructorUsedError;
  String? get gender => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserSummaryDtoCopyWith<UserSummaryDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserSummaryDtoCopyWith<$Res> {
  factory $UserSummaryDtoCopyWith(
          UserSummaryDto value, $Res Function(UserSummaryDto) then) =
      _$UserSummaryDtoCopyWithImpl<$Res, UserSummaryDto>;
  @useResult
  $Res call(
      {int? userId,
      String? profileImg,
      String? nickname,
      String? ageRange,
      String? gender});
}

/// @nodoc
class _$UserSummaryDtoCopyWithImpl<$Res, $Val extends UserSummaryDto>
    implements $UserSummaryDtoCopyWith<$Res> {
  _$UserSummaryDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? profileImg = freezed,
    Object? nickname = freezed,
    Object? ageRange = freezed,
    Object? gender = freezed,
  }) {
    return _then(_value.copyWith(
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int?,
      profileImg: freezed == profileImg
          ? _value.profileImg
          : profileImg // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      ageRange: freezed == ageRange
          ? _value.ageRange
          : ageRange // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserSummaryDtoImplCopyWith<$Res>
    implements $UserSummaryDtoCopyWith<$Res> {
  factory _$$UserSummaryDtoImplCopyWith(_$UserSummaryDtoImpl value,
          $Res Function(_$UserSummaryDtoImpl) then) =
      __$$UserSummaryDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? userId,
      String? profileImg,
      String? nickname,
      String? ageRange,
      String? gender});
}

/// @nodoc
class __$$UserSummaryDtoImplCopyWithImpl<$Res>
    extends _$UserSummaryDtoCopyWithImpl<$Res, _$UserSummaryDtoImpl>
    implements _$$UserSummaryDtoImplCopyWith<$Res> {
  __$$UserSummaryDtoImplCopyWithImpl(
      _$UserSummaryDtoImpl _value, $Res Function(_$UserSummaryDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? profileImg = freezed,
    Object? nickname = freezed,
    Object? ageRange = freezed,
    Object? gender = freezed,
  }) {
    return _then(_$UserSummaryDtoImpl(
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int?,
      profileImg: freezed == profileImg
          ? _value.profileImg
          : profileImg // ignore: cast_nullable_to_non_nullable
              as String?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      ageRange: freezed == ageRange
          ? _value.ageRange
          : ageRange // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserSummaryDtoImpl implements _UserSummaryDto {
  const _$UserSummaryDtoImpl(
      {this.userId,
      this.profileImg,
      this.nickname,
      this.ageRange,
      this.gender});

  factory _$UserSummaryDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserSummaryDtoImplFromJson(json);

  @override
  final int? userId;
  @override
  final String? profileImg;
  @override
  final String? nickname;
  @override
  final String? ageRange;
  @override
  final String? gender;

  @override
  String toString() {
    return 'UserSummaryDto(userId: $userId, profileImg: $profileImg, nickname: $nickname, ageRange: $ageRange, gender: $gender)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserSummaryDtoImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.profileImg, profileImg) ||
                other.profileImg == profileImg) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.ageRange, ageRange) ||
                other.ageRange == ageRange) &&
            (identical(other.gender, gender) || other.gender == gender));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, profileImg, nickname, ageRange, gender);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserSummaryDtoImplCopyWith<_$UserSummaryDtoImpl> get copyWith =>
      __$$UserSummaryDtoImplCopyWithImpl<_$UserSummaryDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserSummaryDtoImplToJson(
      this,
    );
  }
}

abstract class _UserSummaryDto implements UserSummaryDto {
  const factory _UserSummaryDto(
      {final int? userId,
      final String? profileImg,
      final String? nickname,
      final String? ageRange,
      final String? gender}) = _$UserSummaryDtoImpl;

  factory _UserSummaryDto.fromJson(Map<String, dynamic> json) =
      _$UserSummaryDtoImpl.fromJson;

  @override
  int? get userId;
  @override
  String? get profileImg;
  @override
  String? get nickname;
  @override
  String? get ageRange;
  @override
  String? get gender;
  @override
  @JsonKey(ignore: true)
  _$$UserSummaryDtoImplCopyWith<_$UserSummaryDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
