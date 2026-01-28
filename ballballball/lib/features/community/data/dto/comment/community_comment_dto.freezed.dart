// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_comment_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CommunityCommentDto _$CommunityCommentDtoFromJson(Map<String, dynamic> json) {
  return _CommunityCommentDto.fromJson(json);
}

/// @nodoc
mixin _$CommunityCommentDto {
  int get id => throw _privateConstructorUsedError;
  int get postId => throw _privateConstructorUsedError;
  CommunityUserDto get author => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  int get likeCount => throw _privateConstructorUsedError;
  bool get isLiked => throw _privateConstructorUsedError;
  int? get parentCommentId => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  String get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommunityCommentDtoCopyWith<CommunityCommentDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommunityCommentDtoCopyWith<$Res> {
  factory $CommunityCommentDtoCopyWith(
          CommunityCommentDto value, $Res Function(CommunityCommentDto) then) =
      _$CommunityCommentDtoCopyWithImpl<$Res, CommunityCommentDto>;
  @useResult
  $Res call(
      {int id,
      int postId,
      CommunityUserDto author,
      String content,
      int likeCount,
      bool isLiked,
      int? parentCommentId,
      String createdAt,
      String updatedAt});

  $CommunityUserDtoCopyWith<$Res> get author;
}

/// @nodoc
class _$CommunityCommentDtoCopyWithImpl<$Res, $Val extends CommunityCommentDto>
    implements $CommunityCommentDtoCopyWith<$Res> {
  _$CommunityCommentDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? postId = null,
    Object? author = null,
    Object? content = null,
    Object? likeCount = null,
    Object? isLiked = null,
    Object? parentCommentId = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      postId: null == postId
          ? _value.postId
          : postId // ignore: cast_nullable_to_non_nullable
              as int,
      author: null == author
          ? _value.author
          : author // ignore: cast_nullable_to_non_nullable
              as CommunityUserDto,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      likeCount: null == likeCount
          ? _value.likeCount
          : likeCount // ignore: cast_nullable_to_non_nullable
              as int,
      isLiked: null == isLiked
          ? _value.isLiked
          : isLiked // ignore: cast_nullable_to_non_nullable
              as bool,
      parentCommentId: freezed == parentCommentId
          ? _value.parentCommentId
          : parentCommentId // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $CommunityUserDtoCopyWith<$Res> get author {
    return $CommunityUserDtoCopyWith<$Res>(_value.author, (value) {
      return _then(_value.copyWith(author: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CommunityCommentDtoImplCopyWith<$Res>
    implements $CommunityCommentDtoCopyWith<$Res> {
  factory _$$CommunityCommentDtoImplCopyWith(_$CommunityCommentDtoImpl value,
          $Res Function(_$CommunityCommentDtoImpl) then) =
      __$$CommunityCommentDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int postId,
      CommunityUserDto author,
      String content,
      int likeCount,
      bool isLiked,
      int? parentCommentId,
      String createdAt,
      String updatedAt});

  @override
  $CommunityUserDtoCopyWith<$Res> get author;
}

/// @nodoc
class __$$CommunityCommentDtoImplCopyWithImpl<$Res>
    extends _$CommunityCommentDtoCopyWithImpl<$Res, _$CommunityCommentDtoImpl>
    implements _$$CommunityCommentDtoImplCopyWith<$Res> {
  __$$CommunityCommentDtoImplCopyWithImpl(_$CommunityCommentDtoImpl _value,
      $Res Function(_$CommunityCommentDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? postId = null,
    Object? author = null,
    Object? content = null,
    Object? likeCount = null,
    Object? isLiked = null,
    Object? parentCommentId = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$CommunityCommentDtoImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      postId: null == postId
          ? _value.postId
          : postId // ignore: cast_nullable_to_non_nullable
              as int,
      author: null == author
          ? _value.author
          : author // ignore: cast_nullable_to_non_nullable
              as CommunityUserDto,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      likeCount: null == likeCount
          ? _value.likeCount
          : likeCount // ignore: cast_nullable_to_non_nullable
              as int,
      isLiked: null == isLiked
          ? _value.isLiked
          : isLiked // ignore: cast_nullable_to_non_nullable
              as bool,
      parentCommentId: freezed == parentCommentId
          ? _value.parentCommentId
          : parentCommentId // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CommunityCommentDtoImpl implements _CommunityCommentDto {
  const _$CommunityCommentDtoImpl(
      {this.id = 0,
      this.postId = 0,
      this.author = const CommunityUserDto(),
      this.content = '',
      this.likeCount = 0,
      this.isLiked = false,
      this.parentCommentId,
      this.createdAt = '',
      this.updatedAt = ''});

  factory _$CommunityCommentDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommunityCommentDtoImplFromJson(json);

  @override
  @JsonKey()
  final int id;
  @override
  @JsonKey()
  final int postId;
  @override
  @JsonKey()
  final CommunityUserDto author;
  @override
  @JsonKey()
  final String content;
  @override
  @JsonKey()
  final int likeCount;
  @override
  @JsonKey()
  final bool isLiked;
  @override
  final int? parentCommentId;
  @override
  @JsonKey()
  final String createdAt;
  @override
  @JsonKey()
  final String updatedAt;

  @override
  String toString() {
    return 'CommunityCommentDto(id: $id, postId: $postId, author: $author, content: $content, likeCount: $likeCount, isLiked: $isLiked, parentCommentId: $parentCommentId, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommunityCommentDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.postId, postId) || other.postId == postId) &&
            (identical(other.author, author) || other.author == author) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.likeCount, likeCount) ||
                other.likeCount == likeCount) &&
            (identical(other.isLiked, isLiked) || other.isLiked == isLiked) &&
            (identical(other.parentCommentId, parentCommentId) ||
                other.parentCommentId == parentCommentId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, postId, author, content,
      likeCount, isLiked, parentCommentId, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommunityCommentDtoImplCopyWith<_$CommunityCommentDtoImpl> get copyWith =>
      __$$CommunityCommentDtoImplCopyWithImpl<_$CommunityCommentDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommunityCommentDtoImplToJson(
      this,
    );
  }
}

abstract class _CommunityCommentDto implements CommunityCommentDto {
  const factory _CommunityCommentDto(
      {final int id,
      final int postId,
      final CommunityUserDto author,
      final String content,
      final int likeCount,
      final bool isLiked,
      final int? parentCommentId,
      final String createdAt,
      final String updatedAt}) = _$CommunityCommentDtoImpl;

  factory _CommunityCommentDto.fromJson(Map<String, dynamic> json) =
      _$CommunityCommentDtoImpl.fromJson;

  @override
  int get id;
  @override
  int get postId;
  @override
  CommunityUserDto get author;
  @override
  String get content;
  @override
  int get likeCount;
  @override
  bool get isLiked;
  @override
  int? get parentCommentId;
  @override
  String get createdAt;
  @override
  String get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$CommunityCommentDtoImplCopyWith<_$CommunityCommentDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
