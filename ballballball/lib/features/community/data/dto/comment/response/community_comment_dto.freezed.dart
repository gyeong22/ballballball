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
  int get commentId => throw _privateConstructorUsedError;
  int get postId => throw _privateConstructorUsedError;
  CommunityUserDto get author => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  int get likeCount => throw _privateConstructorUsedError;
  @JsonKey(name: 'likedByMe')
  bool get isLiked => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  String get updatedAt => throw _privateConstructorUsedError;
  String? get editedAt => throw _privateConstructorUsedError;
  bool get edited => throw _privateConstructorUsedError;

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
      {int commentId,
      int postId,
      CommunityUserDto author,
      String content,
      String status,
      int likeCount,
      @JsonKey(name: 'likedByMe') bool isLiked,
      String createdAt,
      String updatedAt,
      String? editedAt,
      bool edited});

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
    Object? commentId = null,
    Object? postId = null,
    Object? author = null,
    Object? content = null,
    Object? status = null,
    Object? likeCount = null,
    Object? isLiked = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? editedAt = freezed,
    Object? edited = null,
  }) {
    return _then(_value.copyWith(
      commentId: null == commentId
          ? _value.commentId
          : commentId // ignore: cast_nullable_to_non_nullable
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
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      likeCount: null == likeCount
          ? _value.likeCount
          : likeCount // ignore: cast_nullable_to_non_nullable
              as int,
      isLiked: null == isLiked
          ? _value.isLiked
          : isLiked // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
      editedAt: freezed == editedAt
          ? _value.editedAt
          : editedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      edited: null == edited
          ? _value.edited
          : edited // ignore: cast_nullable_to_non_nullable
              as bool,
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
      {int commentId,
      int postId,
      CommunityUserDto author,
      String content,
      String status,
      int likeCount,
      @JsonKey(name: 'likedByMe') bool isLiked,
      String createdAt,
      String updatedAt,
      String? editedAt,
      bool edited});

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
    Object? commentId = null,
    Object? postId = null,
    Object? author = null,
    Object? content = null,
    Object? status = null,
    Object? likeCount = null,
    Object? isLiked = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? editedAt = freezed,
    Object? edited = null,
  }) {
    return _then(_$CommunityCommentDtoImpl(
      commentId: null == commentId
          ? _value.commentId
          : commentId // ignore: cast_nullable_to_non_nullable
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
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      likeCount: null == likeCount
          ? _value.likeCount
          : likeCount // ignore: cast_nullable_to_non_nullable
              as int,
      isLiked: null == isLiked
          ? _value.isLiked
          : isLiked // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String,
      editedAt: freezed == editedAt
          ? _value.editedAt
          : editedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      edited: null == edited
          ? _value.edited
          : edited // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CommunityCommentDtoImpl implements _CommunityCommentDto {
  const _$CommunityCommentDtoImpl(
      {this.commentId = 0,
      this.postId = 0,
      this.author = const CommunityUserDto(),
      this.content = '',
      this.status = 'ACTIVE',
      this.likeCount = 0,
      @JsonKey(name: 'likedByMe') this.isLiked = false,
      this.createdAt = '',
      this.updatedAt = '',
      this.editedAt,
      this.edited = false});

  factory _$CommunityCommentDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommunityCommentDtoImplFromJson(json);

  @override
  @JsonKey()
  final int commentId;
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
  final String status;
  @override
  @JsonKey()
  final int likeCount;
  @override
  @JsonKey(name: 'likedByMe')
  final bool isLiked;
  @override
  @JsonKey()
  final String createdAt;
  @override
  @JsonKey()
  final String updatedAt;
  @override
  final String? editedAt;
  @override
  @JsonKey()
  final bool edited;

  @override
  String toString() {
    return 'CommunityCommentDto(commentId: $commentId, postId: $postId, author: $author, content: $content, status: $status, likeCount: $likeCount, isLiked: $isLiked, createdAt: $createdAt, updatedAt: $updatedAt, editedAt: $editedAt, edited: $edited)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommunityCommentDtoImpl &&
            (identical(other.commentId, commentId) ||
                other.commentId == commentId) &&
            (identical(other.postId, postId) || other.postId == postId) &&
            (identical(other.author, author) || other.author == author) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.likeCount, likeCount) ||
                other.likeCount == likeCount) &&
            (identical(other.isLiked, isLiked) || other.isLiked == isLiked) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.editedAt, editedAt) ||
                other.editedAt == editedAt) &&
            (identical(other.edited, edited) || other.edited == edited));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      commentId,
      postId,
      author,
      content,
      status,
      likeCount,
      isLiked,
      createdAt,
      updatedAt,
      editedAt,
      edited);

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
      {final int commentId,
      final int postId,
      final CommunityUserDto author,
      final String content,
      final String status,
      final int likeCount,
      @JsonKey(name: 'likedByMe') final bool isLiked,
      final String createdAt,
      final String updatedAt,
      final String? editedAt,
      final bool edited}) = _$CommunityCommentDtoImpl;

  factory _CommunityCommentDto.fromJson(Map<String, dynamic> json) =
      _$CommunityCommentDtoImpl.fromJson;

  @override
  int get commentId;
  @override
  int get postId;
  @override
  CommunityUserDto get author;
  @override
  String get content;
  @override
  String get status;
  @override
  int get likeCount;
  @override
  @JsonKey(name: 'likedByMe')
  bool get isLiked;
  @override
  String get createdAt;
  @override
  String get updatedAt;
  @override
  String? get editedAt;
  @override
  bool get edited;
  @override
  @JsonKey(ignore: true)
  _$$CommunityCommentDtoImplCopyWith<_$CommunityCommentDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
