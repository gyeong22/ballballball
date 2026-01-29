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
  int get postId => throw _privateConstructorUsedError;
  CommunityUserDto get author => throw _privateConstructorUsedError;
  CommunityPostCategoryDto get category => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  List<CommunityPostMediaDto> get media => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  CommunityPostStatsDto get stats => throw _privateConstructorUsedError;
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
      {int postId,
      CommunityUserDto author,
      CommunityPostCategoryDto category,
      String title,
      String content,
      List<CommunityPostMediaDto> media,
      String status,
      CommunityPostStatsDto stats,
      String? myReaction,
      String createdAt,
      String updatedAt});

  $CommunityUserDtoCopyWith<$Res> get author;
  $CommunityPostCategoryDtoCopyWith<$Res> get category;
  $CommunityPostStatsDtoCopyWith<$Res> get stats;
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
    Object? postId = null,
    Object? author = null,
    Object? category = null,
    Object? title = null,
    Object? content = null,
    Object? media = null,
    Object? status = null,
    Object? stats = null,
    Object? myReaction = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_value.copyWith(
      postId: null == postId
          ? _value.postId
          : postId // ignore: cast_nullable_to_non_nullable
              as int,
      author: null == author
          ? _value.author
          : author // ignore: cast_nullable_to_non_nullable
              as CommunityUserDto,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as CommunityPostCategoryDto,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      media: null == media
          ? _value.media
          : media // ignore: cast_nullable_to_non_nullable
              as List<CommunityPostMediaDto>,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      stats: null == stats
          ? _value.stats
          : stats // ignore: cast_nullable_to_non_nullable
              as CommunityPostStatsDto,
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

  @override
  @pragma('vm:prefer-inline')
  $CommunityPostCategoryDtoCopyWith<$Res> get category {
    return $CommunityPostCategoryDtoCopyWith<$Res>(_value.category, (value) {
      return _then(_value.copyWith(category: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $CommunityPostStatsDtoCopyWith<$Res> get stats {
    return $CommunityPostStatsDtoCopyWith<$Res>(_value.stats, (value) {
      return _then(_value.copyWith(stats: value) as $Val);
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
      {int postId,
      CommunityUserDto author,
      CommunityPostCategoryDto category,
      String title,
      String content,
      List<CommunityPostMediaDto> media,
      String status,
      CommunityPostStatsDto stats,
      String? myReaction,
      String createdAt,
      String updatedAt});

  @override
  $CommunityUserDtoCopyWith<$Res> get author;
  @override
  $CommunityPostCategoryDtoCopyWith<$Res> get category;
  @override
  $CommunityPostStatsDtoCopyWith<$Res> get stats;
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
    Object? postId = null,
    Object? author = null,
    Object? category = null,
    Object? title = null,
    Object? content = null,
    Object? media = null,
    Object? status = null,
    Object? stats = null,
    Object? myReaction = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$CommunityPostDtoImpl(
      postId: null == postId
          ? _value.postId
          : postId // ignore: cast_nullable_to_non_nullable
              as int,
      author: null == author
          ? _value.author
          : author // ignore: cast_nullable_to_non_nullable
              as CommunityUserDto,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as CommunityPostCategoryDto,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      media: null == media
          ? _value._images
          : media // ignore: cast_nullable_to_non_nullable
              as List<CommunityPostMediaDto>,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      stats: null == stats
          ? _value.stats
          : stats // ignore: cast_nullable_to_non_nullable
              as CommunityPostStatsDto,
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
      {this.postId = 0,
      this.author = const CommunityUserDto(),
      this.category = const CommunityPostCategoryDto(),
      this.title = '',
      this.content = '',
      final List<CommunityPostMediaDto> media = const [],
      this.status = 'ACTIVE',
      this.stats = const CommunityPostStatsDto(),
      this.myReaction,
      this.createdAt = '',
      this.updatedAt = ''})
      : _images = media;

  factory _$CommunityPostDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommunityPostDtoImplFromJson(json);

  @override
  @JsonKey()
  final int postId;
  @override
  @JsonKey()
  final CommunityUserDto author;
  @override
  @JsonKey()
  final CommunityPostCategoryDto category;
  @override
  @JsonKey()
  final String title;
  @override
  @JsonKey()
  final String content;
  final List<CommunityPostMediaDto> _images;
  @override
  @JsonKey()
  List<CommunityPostMediaDto> get media {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final CommunityPostStatsDto stats;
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
    return 'CommunityPostDto(postId: $postId, author: $author, category: $category, title: $title, content: $content, media: $media, status: $status, stats: $stats, myReaction: $myReaction, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommunityPostDtoImpl &&
            (identical(other.postId, postId) || other.postId == postId) &&
            (identical(other.author, author) || other.author == author) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.content, content) || other.content == content) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.stats, stats) || other.stats == stats) &&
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
      postId,
      author,
      category,
      title,
      content,
      const DeepCollectionEquality().hash(_images),
      status,
      stats,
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
      {final int postId,
      final CommunityUserDto author,
      final CommunityPostCategoryDto category,
      final String title,
      final String content,
      final List<CommunityPostMediaDto> media,
      final String status,
      final CommunityPostStatsDto stats,
      final String? myReaction,
      final String createdAt,
      final String updatedAt}) = _$CommunityPostDtoImpl;

  factory _CommunityPostDto.fromJson(Map<String, dynamic> json) =
      _$CommunityPostDtoImpl.fromJson;

  @override
  int get postId;
  @override
  CommunityUserDto get author;
  @override
  CommunityPostCategoryDto get category;
  @override
  String get title;
  @override
  String get content;
  @override
  List<CommunityPostMediaDto> get media;
  @override
  String get status;
  @override
  CommunityPostStatsDto get stats;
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
