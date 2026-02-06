// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_post_list_item_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CommunityPostListItemDto _$CommunityPostListItemDtoFromJson(
    Map<String, dynamic> json) {
  return _CommunityPostListItemDto.fromJson(json);
}

/// @nodoc
mixin _$CommunityPostListItemDto {
  int get postId => throw _privateConstructorUsedError;
  CommunityPostCategoryDto get category => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get preview => throw _privateConstructorUsedError;
  CommunityUserDto get author => throw _privateConstructorUsedError;
  String? get thumbnailUrl => throw _privateConstructorUsedError;
  CommunityPostStatsDto get stats => throw _privateConstructorUsedError;
  String? get myReaction => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  String get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommunityPostListItemDtoCopyWith<CommunityPostListItemDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommunityPostListItemDtoCopyWith<$Res> {
  factory $CommunityPostListItemDtoCopyWith(CommunityPostListItemDto value,
          $Res Function(CommunityPostListItemDto) then) =
      _$CommunityPostListItemDtoCopyWithImpl<$Res, CommunityPostListItemDto>;
  @useResult
  $Res call(
      {int postId,
      CommunityPostCategoryDto category,
      String title,
      String preview,
      CommunityUserDto author,
      String? thumbnailUrl,
      CommunityPostStatsDto stats,
      String? myReaction,
      String createdAt,
      String updatedAt});

  $CommunityPostCategoryDtoCopyWith<$Res> get category;
  $CommunityUserDtoCopyWith<$Res> get author;
  $CommunityPostStatsDtoCopyWith<$Res> get stats;
}

/// @nodoc
class _$CommunityPostListItemDtoCopyWithImpl<$Res,
        $Val extends CommunityPostListItemDto>
    implements $CommunityPostListItemDtoCopyWith<$Res> {
  _$CommunityPostListItemDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? postId = null,
    Object? category = null,
    Object? title = null,
    Object? preview = null,
    Object? author = null,
    Object? thumbnailUrl = freezed,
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
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as CommunityPostCategoryDto,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      preview: null == preview
          ? _value.preview
          : preview // ignore: cast_nullable_to_non_nullable
              as String,
      author: null == author
          ? _value.author
          : author // ignore: cast_nullable_to_non_nullable
              as CommunityUserDto,
      thumbnailUrl: freezed == thumbnailUrl
          ? _value.thumbnailUrl
          : thumbnailUrl // ignore: cast_nullable_to_non_nullable
              as String?,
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
  $CommunityPostCategoryDtoCopyWith<$Res> get category {
    return $CommunityPostCategoryDtoCopyWith<$Res>(_value.category, (value) {
      return _then(_value.copyWith(category: value) as $Val);
    });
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
  $CommunityPostStatsDtoCopyWith<$Res> get stats {
    return $CommunityPostStatsDtoCopyWith<$Res>(_value.stats, (value) {
      return _then(_value.copyWith(stats: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CommunityPostListItemDtoImplCopyWith<$Res>
    implements $CommunityPostListItemDtoCopyWith<$Res> {
  factory _$$CommunityPostListItemDtoImplCopyWith(
          _$CommunityPostListItemDtoImpl value,
          $Res Function(_$CommunityPostListItemDtoImpl) then) =
      __$$CommunityPostListItemDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int postId,
      CommunityPostCategoryDto category,
      String title,
      String preview,
      CommunityUserDto author,
      String? thumbnailUrl,
      CommunityPostStatsDto stats,
      String? myReaction,
      String createdAt,
      String updatedAt});

  @override
  $CommunityPostCategoryDtoCopyWith<$Res> get category;
  @override
  $CommunityUserDtoCopyWith<$Res> get author;
  @override
  $CommunityPostStatsDtoCopyWith<$Res> get stats;
}

/// @nodoc
class __$$CommunityPostListItemDtoImplCopyWithImpl<$Res>
    extends _$CommunityPostListItemDtoCopyWithImpl<$Res,
        _$CommunityPostListItemDtoImpl>
    implements _$$CommunityPostListItemDtoImplCopyWith<$Res> {
  __$$CommunityPostListItemDtoImplCopyWithImpl(
      _$CommunityPostListItemDtoImpl _value,
      $Res Function(_$CommunityPostListItemDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? postId = null,
    Object? category = null,
    Object? title = null,
    Object? preview = null,
    Object? author = null,
    Object? thumbnailUrl = freezed,
    Object? stats = null,
    Object? myReaction = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$CommunityPostListItemDtoImpl(
      postId: null == postId
          ? _value.postId
          : postId // ignore: cast_nullable_to_non_nullable
              as int,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as CommunityPostCategoryDto,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      preview: null == preview
          ? _value.preview
          : preview // ignore: cast_nullable_to_non_nullable
              as String,
      author: null == author
          ? _value.author
          : author // ignore: cast_nullable_to_non_nullable
              as CommunityUserDto,
      thumbnailUrl: freezed == thumbnailUrl
          ? _value.thumbnailUrl
          : thumbnailUrl // ignore: cast_nullable_to_non_nullable
              as String?,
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
class _$CommunityPostListItemDtoImpl implements _CommunityPostListItemDto {
  const _$CommunityPostListItemDtoImpl(
      {this.postId = 0,
      this.category = const CommunityPostCategoryDto(),
      this.title = '',
      this.preview = '',
      this.author = const CommunityUserDto(),
      this.thumbnailUrl,
      this.stats = const CommunityPostStatsDto(),
      this.myReaction,
      this.createdAt = '',
      this.updatedAt = ''});

  factory _$CommunityPostListItemDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommunityPostListItemDtoImplFromJson(json);

  @override
  @JsonKey()
  final int postId;
  @override
  @JsonKey()
  final CommunityPostCategoryDto category;
  @override
  @JsonKey()
  final String title;
  @override
  @JsonKey()
  final String preview;
  @override
  @JsonKey()
  final CommunityUserDto author;
  @override
  final String? thumbnailUrl;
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
    return 'CommunityPostListItemDto(postId: $postId, category: $category, title: $title, preview: $preview, author: $author, thumbnailUrl: $thumbnailUrl, stats: $stats, myReaction: $myReaction, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommunityPostListItemDtoImpl &&
            (identical(other.postId, postId) || other.postId == postId) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.preview, preview) || other.preview == preview) &&
            (identical(other.author, author) || other.author == author) &&
            (identical(other.thumbnailUrl, thumbnailUrl) ||
                other.thumbnailUrl == thumbnailUrl) &&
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
  int get hashCode => Object.hash(runtimeType, postId, category, title, preview,
      author, thumbnailUrl, stats, myReaction, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommunityPostListItemDtoImplCopyWith<_$CommunityPostListItemDtoImpl>
      get copyWith => __$$CommunityPostListItemDtoImplCopyWithImpl<
          _$CommunityPostListItemDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommunityPostListItemDtoImplToJson(
      this,
    );
  }
}

abstract class _CommunityPostListItemDto implements CommunityPostListItemDto {
  const factory _CommunityPostListItemDto(
      {final int postId,
      final CommunityPostCategoryDto category,
      final String title,
      final String preview,
      final CommunityUserDto author,
      final String? thumbnailUrl,
      final CommunityPostStatsDto stats,
      final String? myReaction,
      final String createdAt,
      final String updatedAt}) = _$CommunityPostListItemDtoImpl;

  factory _CommunityPostListItemDto.fromJson(Map<String, dynamic> json) =
      _$CommunityPostListItemDtoImpl.fromJson;

  @override
  int get postId;
  @override
  CommunityPostCategoryDto get category;
  @override
  String get title;
  @override
  String get preview;
  @override
  CommunityUserDto get author;
  @override
  String? get thumbnailUrl;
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
  _$$CommunityPostListItemDtoImplCopyWith<_$CommunityPostListItemDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
