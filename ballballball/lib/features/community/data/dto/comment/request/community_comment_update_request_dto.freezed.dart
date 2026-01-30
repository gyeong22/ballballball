// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_comment_update_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CommunityCommentUpdateRequestDto _$CommunityCommentUpdateRequestDtoFromJson(
    Map<String, dynamic> json) {
  return _CommunityCommentUpdateRequestDto.fromJson(json);
}

/// @nodoc
mixin _$CommunityCommentUpdateRequestDto {
  String get content => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommunityCommentUpdateRequestDtoCopyWith<CommunityCommentUpdateRequestDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommunityCommentUpdateRequestDtoCopyWith<$Res> {
  factory $CommunityCommentUpdateRequestDtoCopyWith(
          CommunityCommentUpdateRequestDto value,
          $Res Function(CommunityCommentUpdateRequestDto) then) =
      _$CommunityCommentUpdateRequestDtoCopyWithImpl<$Res,
          CommunityCommentUpdateRequestDto>;
  @useResult
  $Res call({String content});
}

/// @nodoc
class _$CommunityCommentUpdateRequestDtoCopyWithImpl<$Res,
        $Val extends CommunityCommentUpdateRequestDto>
    implements $CommunityCommentUpdateRequestDtoCopyWith<$Res> {
  _$CommunityCommentUpdateRequestDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? content = null,
  }) {
    return _then(_value.copyWith(
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommunityCommentUpdateRequestDtoImplCopyWith<$Res>
    implements $CommunityCommentUpdateRequestDtoCopyWith<$Res> {
  factory _$$CommunityCommentUpdateRequestDtoImplCopyWith(
          _$CommunityCommentUpdateRequestDtoImpl value,
          $Res Function(_$CommunityCommentUpdateRequestDtoImpl) then) =
      __$$CommunityCommentUpdateRequestDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String content});
}

/// @nodoc
class __$$CommunityCommentUpdateRequestDtoImplCopyWithImpl<$Res>
    extends _$CommunityCommentUpdateRequestDtoCopyWithImpl<$Res,
        _$CommunityCommentUpdateRequestDtoImpl>
    implements _$$CommunityCommentUpdateRequestDtoImplCopyWith<$Res> {
  __$$CommunityCommentUpdateRequestDtoImplCopyWithImpl(
      _$CommunityCommentUpdateRequestDtoImpl _value,
      $Res Function(_$CommunityCommentUpdateRequestDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? content = null,
  }) {
    return _then(_$CommunityCommentUpdateRequestDtoImpl(
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CommunityCommentUpdateRequestDtoImpl
    implements _CommunityCommentUpdateRequestDto {
  const _$CommunityCommentUpdateRequestDtoImpl({required this.content});

  factory _$CommunityCommentUpdateRequestDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CommunityCommentUpdateRequestDtoImplFromJson(json);

  @override
  final String content;

  @override
  String toString() {
    return 'CommunityCommentUpdateRequestDto(content: $content)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommunityCommentUpdateRequestDtoImpl &&
            (identical(other.content, content) || other.content == content));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, content);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommunityCommentUpdateRequestDtoImplCopyWith<
          _$CommunityCommentUpdateRequestDtoImpl>
      get copyWith => __$$CommunityCommentUpdateRequestDtoImplCopyWithImpl<
          _$CommunityCommentUpdateRequestDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommunityCommentUpdateRequestDtoImplToJson(
      this,
    );
  }
}

abstract class _CommunityCommentUpdateRequestDto
    implements CommunityCommentUpdateRequestDto {
  const factory _CommunityCommentUpdateRequestDto(
      {required final String content}) = _$CommunityCommentUpdateRequestDtoImpl;

  factory _CommunityCommentUpdateRequestDto.fromJson(
          Map<String, dynamic> json) =
      _$CommunityCommentUpdateRequestDtoImpl.fromJson;

  @override
  String get content;
  @override
  @JsonKey(ignore: true)
  _$$CommunityCommentUpdateRequestDtoImplCopyWith<
          _$CommunityCommentUpdateRequestDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
