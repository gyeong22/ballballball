// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_comment_create_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CommunityCommentCreateRequestDto _$CommunityCommentCreateRequestDtoFromJson(
    Map<String, dynamic> json) {
  return _CommunityCommentCreateRequestDto.fromJson(json);
}

/// @nodoc
mixin _$CommunityCommentCreateRequestDto {
  String get content => throw _privateConstructorUsedError;
  int? get parentCommentId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommunityCommentCreateRequestDtoCopyWith<CommunityCommentCreateRequestDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommunityCommentCreateRequestDtoCopyWith<$Res> {
  factory $CommunityCommentCreateRequestDtoCopyWith(
          CommunityCommentCreateRequestDto value,
          $Res Function(CommunityCommentCreateRequestDto) then) =
      _$CommunityCommentCreateRequestDtoCopyWithImpl<$Res,
          CommunityCommentCreateRequestDto>;
  @useResult
  $Res call({String content, int? parentCommentId});
}

/// @nodoc
class _$CommunityCommentCreateRequestDtoCopyWithImpl<$Res,
        $Val extends CommunityCommentCreateRequestDto>
    implements $CommunityCommentCreateRequestDtoCopyWith<$Res> {
  _$CommunityCommentCreateRequestDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? content = null,
    Object? parentCommentId = freezed,
  }) {
    return _then(_value.copyWith(
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      parentCommentId: freezed == parentCommentId
          ? _value.parentCommentId
          : parentCommentId // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommunityCommentCreateRequestDtoImplCopyWith<$Res>
    implements $CommunityCommentCreateRequestDtoCopyWith<$Res> {
  factory _$$CommunityCommentCreateRequestDtoImplCopyWith(
          _$CommunityCommentCreateRequestDtoImpl value,
          $Res Function(_$CommunityCommentCreateRequestDtoImpl) then) =
      __$$CommunityCommentCreateRequestDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String content, int? parentCommentId});
}

/// @nodoc
class __$$CommunityCommentCreateRequestDtoImplCopyWithImpl<$Res>
    extends _$CommunityCommentCreateRequestDtoCopyWithImpl<$Res,
        _$CommunityCommentCreateRequestDtoImpl>
    implements _$$CommunityCommentCreateRequestDtoImplCopyWith<$Res> {
  __$$CommunityCommentCreateRequestDtoImplCopyWithImpl(
      _$CommunityCommentCreateRequestDtoImpl _value,
      $Res Function(_$CommunityCommentCreateRequestDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? content = null,
    Object? parentCommentId = freezed,
  }) {
    return _then(_$CommunityCommentCreateRequestDtoImpl(
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      parentCommentId: freezed == parentCommentId
          ? _value.parentCommentId
          : parentCommentId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CommunityCommentCreateRequestDtoImpl
    implements _CommunityCommentCreateRequestDto {
  const _$CommunityCommentCreateRequestDtoImpl(
      {required this.content, this.parentCommentId});

  factory _$CommunityCommentCreateRequestDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CommunityCommentCreateRequestDtoImplFromJson(json);

  @override
  final String content;
  @override
  final int? parentCommentId;

  @override
  String toString() {
    return 'CommunityCommentCreateRequestDto(content: $content, parentCommentId: $parentCommentId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommunityCommentCreateRequestDtoImpl &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.parentCommentId, parentCommentId) ||
                other.parentCommentId == parentCommentId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, content, parentCommentId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommunityCommentCreateRequestDtoImplCopyWith<
          _$CommunityCommentCreateRequestDtoImpl>
      get copyWith => __$$CommunityCommentCreateRequestDtoImplCopyWithImpl<
          _$CommunityCommentCreateRequestDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommunityCommentCreateRequestDtoImplToJson(
      this,
    );
  }
}

abstract class _CommunityCommentCreateRequestDto
    implements CommunityCommentCreateRequestDto {
  const factory _CommunityCommentCreateRequestDto(
      {required final String content,
      final int? parentCommentId}) = _$CommunityCommentCreateRequestDtoImpl;

  factory _CommunityCommentCreateRequestDto.fromJson(
          Map<String, dynamic> json) =
      _$CommunityCommentCreateRequestDtoImpl.fromJson;

  @override
  String get content;
  @override
  int? get parentCommentId;
  @override
  @JsonKey(ignore: true)
  _$$CommunityCommentCreateRequestDtoImplCopyWith<
          _$CommunityCommentCreateRequestDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
