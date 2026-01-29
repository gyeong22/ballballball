// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_post_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CommunityPostDto _$CommunityPostDtoFromJson(Map<String, dynamic> json) {
  return _CommunityPostDto.fromJson(json);
}

/// @nodoc
mixin _$CommunityPostDto {
  int get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  List<String> get images => throw _privateConstructorUsedError;
  CommunityUserDto get author => throw _privateConstructorUsedError;
  int get viewCount => throw _privateConstructorUsedError;
  int get commentCount => throw _privateConstructorUsedError;
  int get likeCount => throw _privateConstructorUsedError;
  int get dislikeCount => throw _privateConstructorUsedError;
  String? get myReaction => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  String get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommunityPostDtoCopyWith<CommunityPostDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommunityPostDtoCopyWith<$Res> {
  factory $CommunityPostDtoCopyWith(
          CommunityPostDto value, $Res Function(CommunityPostDto) then) =
      _$CommunityPostDtoCopyWithImpl<$Res, CommunityPostDto>;
  @useResult
  $Res call(
      {int id,
      String title,
      String content,
      String category,
      List<String> images,
      CommunityUserDto author,
      int viewCount,
      int commentCount,
      int likeCount,
      int dislikeCount,
      String? myReaction,
      String createdAt,
      String updatedAt});

  $CommunityUserDtoCopyWith<$Res> get author;
}

/// @nodoc
class _$CommunityPostDtoCopyWithImpl<$Res, $Val extends CommunityPostDto>
    implements $CommunityPostDtoCopyWith<$Res> {
  _$CommunityPostDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? content = null,
    Object? category = null,
    Object? images = null,
    Object? author = null,
    Object? viewCount = null,
    Object? commentCount = null,
    Object? likeCount = null,
    Object? dislikeCount = null,
    Object? myReaction = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
      author: null == author
          ? _value.author
          : author // ignore: cast_nullable_to_non_nullable
              as CommunityUserDto,
      viewCount: null == viewCount
          ? _value.viewCount
          : viewCount // ignore: cast_nullable_to_non_nullable
              as int,
      commentCount: null == commentCount
          ? _value.commentCount
          : commentCount // ignore: cast_nullable_to_non_nullable
              as int,
      likeCount: null == likeCount
          ? _value.likeCount
          : likeCount // ignore: cast_nullable_to_non_nullable
              as int,
      dislikeCount: null == dislikeCount
          ? _value.dislikeCount
          : dislikeCount // ignore: cast_nullable_to_non_nullable
              as int,
      myReaction: freezed == myReaction
          ? _value.myReaction
          : myReaction // ignore: cast_nullable_to_non_nullable
              as String?,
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
abstract class _$$CommunityPostDtoImplCopyWith<$Res>
    implements $CommunityPostDtoCopyWith<$Res> {
  factory _$$CommunityPostDtoImplCopyWith(_$CommunityPostDtoImpl value,
          $Res Function(_$CommunityPostDtoImpl) then) =
      __$$CommunityPostDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String title,
      String content,
      String category,
      List<String> images,
      CommunityUserDto author,
      int viewCount,
      int commentCount,
      int likeCount,
      int dislikeCount,
      String? myReaction,
      String createdAt,
      String updatedAt});

  @override
  $CommunityUserDtoCopyWith<$Res> get author;
}

/// @nodoc
class __$$CommunityPostDtoImplCopyWithImpl<$Res>
    extends _$CommunityPostDtoCopyWithImpl<$Res, _$CommunityPostDtoImpl>
    implements _$$CommunityPostDtoImplCopyWith<$Res> {
  __$$CommunityPostDtoImplCopyWithImpl(_$CommunityPostDtoImpl _value,
      $Res Function(_$CommunityPostDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? content = null,
    Object? category = null,
    Object? images = null,
    Object? author = null,
    Object? viewCount = null,
    Object? commentCount = null,
    Object? likeCount = null,
    Object? dislikeCount = null,
    Object? myReaction = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$CommunityPostDtoImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
      author: null == author
          ? _value.author
          : author // ignore: cast_nullable_to_non_nullable
              as CommunityUserDto,
      viewCount: null == viewCount
          ? _value.viewCount
          : viewCount // ignore: cast_nullable_to_non_nullable
              as int,
      commentCount: null == commentCount
          ? _value.commentCount
          : commentCount // ignore: cast_nullable_to_non_nullable
              as int,
      likeCount: null == likeCount
          ? _value.likeCount
          : likeCount // ignore: cast_nullable_to_non_nullable
              as int,
      dislikeCount: null == dislikeCount
          ? _value.dislikeCount
          : dislikeCount // ignore: cast_nullable_to_non_nullable
              as int,
      myReaction: freezed == myReaction
          ? _value.myReaction
          : myReaction // ignore: cast_nullable_to_non_nullable
              as String?,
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
class _$CommunityPostDtoImpl implements _CommunityPostDto {
  const _$CommunityPostDtoImpl(
      {this.id = 0,
      this.title = '',
      this.content = '',
      this.category = '',
      final List<String> images = const [],
      this.author = const CommunityUserDto(),
      this.viewCount = 0,
      this.commentCount = 0,
      this.likeCount = 0,
      this.dislikeCount = 0,
      this.myReaction,
      this.createdAt = '',
      this.updatedAt = ''})
      : _images = images;

  factory _$CommunityPostDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommunityPostDtoImplFromJson(json);

  @override
  @JsonKey()
  final int id;
  @override
  @JsonKey()
  final String title;
  @override
  @JsonKey()
  final String content;
  @override
  @JsonKey()
  final String category;
  final List<String> _images;
  @override
  @JsonKey()
  List<String> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  @JsonKey()
  final CommunityUserDto author;
  @override
  @JsonKey()
  final int viewCount;
  @override
  @JsonKey()
  final int commentCount;
  @override
  @JsonKey()
  final int likeCount;
  @override
  @JsonKey()
  final int dislikeCount;
  @override
  final String? myReaction;
  @override
  @JsonKey()
  final String createdAt;
  @override
  @JsonKey()
  final String updatedAt;

  @override
  String toString() {
    return 'CommunityPostDto(id: $id, title: $title, content: $content, category: $category, images: $images, author: $author, viewCount: $viewCount, commentCount: $commentCount, likeCount: $likeCount, dislikeCount: $dislikeCount, myReaction: $myReaction, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommunityPostDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.category, category) ||
                other.category == category) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.author, author) || other.author == author) &&
            (identical(other.viewCount, viewCount) ||
                other.viewCount == viewCount) &&
            (identical(other.commentCount, commentCount) ||
                other.commentCount == commentCount) &&
            (identical(other.likeCount, likeCount) ||
                other.likeCount == likeCount) &&
            (identical(other.dislikeCount, dislikeCount) ||
                other.dislikeCount == dislikeCount) &&
            (identical(other.myReaction, myReaction) ||
                other.myReaction == myReaction) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      content,
      category,
      const DeepCollectionEquality().hash(_images),
      author,
      viewCount,
      commentCount,
      likeCount,
      dislikeCount,
      myReaction,
      createdAt,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommunityPostDtoImplCopyWith<_$CommunityPostDtoImpl> get copyWith =>
      __$$CommunityPostDtoImplCopyWithImpl<_$CommunityPostDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommunityPostDtoImplToJson(
      this,
    );
  }
}

abstract class _CommunityPostDto implements CommunityPostDto {
  const factory _CommunityPostDto(
      {final int id,
      final String title,
      final String content,
      final String category,
      final List<String> images,
      final CommunityUserDto author,
      final int viewCount,
      final int commentCount,
      final int likeCount,
      final int dislikeCount,
      final String? myReaction,
      final String createdAt,
      final String updatedAt}) = _$CommunityPostDtoImpl;

  factory _CommunityPostDto.fromJson(Map<String, dynamic> json) =
      _$CommunityPostDtoImpl.fromJson;

  @override
  int get id;
  @override
  String get title;
  @override
  String get content;
  @override
  String get category;
  @override
  List<String> get images;
  @override
  CommunityUserDto get author;
  @override
  int get viewCount;
  @override
  int get commentCount;
  @override
  int get likeCount;
  @override
  int get dislikeCount;
  @override
  String? get myReaction;
  @override
  String get createdAt;
  @override
  String get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$CommunityPostDtoImplCopyWith<_$CommunityPostDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
