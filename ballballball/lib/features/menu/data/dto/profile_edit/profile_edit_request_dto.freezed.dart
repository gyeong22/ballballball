// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_edit_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProfileEditRequestDto _$ProfileEditRequestDtoFromJson(
    Map<String, dynamic> json) {
  return _ProfileEditRequestDto.fromJson(json);
}

/// @nodoc
mixin _$ProfileEditRequestDto {
  String? get nickname => throw _privateConstructorUsedError;
  String? get comment => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProfileEditRequestDtoCopyWith<ProfileEditRequestDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileEditRequestDtoCopyWith<$Res> {
  factory $ProfileEditRequestDtoCopyWith(ProfileEditRequestDto value,
          $Res Function(ProfileEditRequestDto) then) =
      _$ProfileEditRequestDtoCopyWithImpl<$Res, ProfileEditRequestDto>;
  @useResult
  $Res call({String? nickname, String? comment});
}

/// @nodoc
class _$ProfileEditRequestDtoCopyWithImpl<$Res,
        $Val extends ProfileEditRequestDto>
    implements $ProfileEditRequestDtoCopyWith<$Res> {
  _$ProfileEditRequestDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nickname = freezed,
    Object? comment = freezed,
  }) {
    return _then(_value.copyWith(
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
abstract class _$$ProfileEditRequestDtoImplCopyWith<$Res>
    implements $ProfileEditRequestDtoCopyWith<$Res> {
  factory _$$ProfileEditRequestDtoImplCopyWith(
          _$ProfileEditRequestDtoImpl value,
          $Res Function(_$ProfileEditRequestDtoImpl) then) =
      __$$ProfileEditRequestDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? nickname, String? comment});
}

/// @nodoc
class __$$ProfileEditRequestDtoImplCopyWithImpl<$Res>
    extends _$ProfileEditRequestDtoCopyWithImpl<$Res,
        _$ProfileEditRequestDtoImpl>
    implements _$$ProfileEditRequestDtoImplCopyWith<$Res> {
  __$$ProfileEditRequestDtoImplCopyWithImpl(_$ProfileEditRequestDtoImpl _value,
      $Res Function(_$ProfileEditRequestDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nickname = freezed,
    Object? comment = freezed,
  }) {
    return _then(_$ProfileEditRequestDtoImpl(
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
class _$ProfileEditRequestDtoImpl implements _ProfileEditRequestDto {
  const _$ProfileEditRequestDtoImpl({this.nickname, this.comment});

  factory _$ProfileEditRequestDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProfileEditRequestDtoImplFromJson(json);

  @override
  final String? nickname;
  @override
  final String? comment;

  @override
  String toString() {
    return 'ProfileEditRequestDto(nickname: $nickname, comment: $comment)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfileEditRequestDtoImpl &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.comment, comment) || other.comment == comment));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, nickname, comment);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfileEditRequestDtoImplCopyWith<_$ProfileEditRequestDtoImpl>
      get copyWith => __$$ProfileEditRequestDtoImplCopyWithImpl<
          _$ProfileEditRequestDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfileEditRequestDtoImplToJson(
      this,
    );
  }
}

abstract class _ProfileEditRequestDto implements ProfileEditRequestDto {
  const factory _ProfileEditRequestDto(
      {final String? nickname,
      final String? comment}) = _$ProfileEditRequestDtoImpl;

  factory _ProfileEditRequestDto.fromJson(Map<String, dynamic> json) =
      _$ProfileEditRequestDtoImpl.fromJson;

  @override
  String? get nickname;
  @override
  String? get comment;
  @override
  @JsonKey(ignore: true)
  _$$ProfileEditRequestDtoImplCopyWith<_$ProfileEditRequestDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
