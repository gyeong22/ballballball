// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CommunityListState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isLoadingMore => throw _privateConstructorUsedError;
  bool get isInitialized => throw _privateConstructorUsedError;
  List<CommunityPostEntity> get posts => throw _privateConstructorUsedError;
  String? get nextCursor => throw _privateConstructorUsedError;
  bool get hasMore => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;
  PostSort get sort => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $CommunityListStateCopyWith<CommunityListState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommunityListStateCopyWith<$Res> {
  factory $CommunityListStateCopyWith(
          CommunityListState value, $Res Function(CommunityListState) then) =
      _$CommunityListStateCopyWithImpl<$Res, CommunityListState>;
  @useResult
  $Res call(
      {bool isLoading,
      bool isLoadingMore,
      bool isInitialized,
      List<CommunityPostEntity> posts,
      String? nextCursor,
      bool hasMore,
      String? errorMessage,
      PostSort sort});
}

/// @nodoc
class _$CommunityListStateCopyWithImpl<$Res, $Val extends CommunityListState>
    implements $CommunityListStateCopyWith<$Res> {
  _$CommunityListStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isLoadingMore = null,
    Object? isInitialized = null,
    Object? posts = null,
    Object? nextCursor = freezed,
    Object? hasMore = null,
    Object? errorMessage = freezed,
    Object? sort = null,
  }) {
    return _then(_value.copyWith(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingMore: null == isLoadingMore
          ? _value.isLoadingMore
          : isLoadingMore // ignore: cast_nullable_to_non_nullable
              as bool,
      isInitialized: null == isInitialized
          ? _value.isInitialized
          : isInitialized // ignore: cast_nullable_to_non_nullable
              as bool,
      posts: null == posts
          ? _value.posts
          : posts // ignore: cast_nullable_to_non_nullable
              as List<CommunityPostEntity>,
      nextCursor: freezed == nextCursor
          ? _value.nextCursor
          : nextCursor // ignore: cast_nullable_to_non_nullable
              as String?,
      hasMore: null == hasMore
          ? _value.hasMore
          : hasMore // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      sort: null == sort
          ? _value.sort
          : sort // ignore: cast_nullable_to_non_nullable
              as PostSort,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommunityListStateImplCopyWith<$Res>
    implements $CommunityListStateCopyWith<$Res> {
  factory _$$CommunityListStateImplCopyWith(_$CommunityListStateImpl value,
          $Res Function(_$CommunityListStateImpl) then) =
      __$$CommunityListStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isLoadingMore,
      bool isInitialized,
      List<CommunityPostEntity> posts,
      String? nextCursor,
      bool hasMore,
      String? errorMessage,
      PostSort sort});
}

/// @nodoc
class __$$CommunityListStateImplCopyWithImpl<$Res>
    extends _$CommunityListStateCopyWithImpl<$Res, _$CommunityListStateImpl>
    implements _$$CommunityListStateImplCopyWith<$Res> {
  __$$CommunityListStateImplCopyWithImpl(_$CommunityListStateImpl _value,
      $Res Function(_$CommunityListStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isLoadingMore = null,
    Object? isInitialized = null,
    Object? posts = null,
    Object? nextCursor = freezed,
    Object? hasMore = null,
    Object? errorMessage = freezed,
    Object? sort = null,
  }) {
    return _then(_$CommunityListStateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingMore: null == isLoadingMore
          ? _value.isLoadingMore
          : isLoadingMore // ignore: cast_nullable_to_non_nullable
              as bool,
      isInitialized: null == isInitialized
          ? _value.isInitialized
          : isInitialized // ignore: cast_nullable_to_non_nullable
              as bool,
      posts: null == posts
          ? _value._posts
          : posts // ignore: cast_nullable_to_non_nullable
              as List<CommunityPostEntity>,
      nextCursor: freezed == nextCursor
          ? _value.nextCursor
          : nextCursor // ignore: cast_nullable_to_non_nullable
              as String?,
      hasMore: null == hasMore
          ? _value.hasMore
          : hasMore // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      sort: null == sort
          ? _value.sort
          : sort // ignore: cast_nullable_to_non_nullable
              as PostSort,
    ));
  }
}

/// @nodoc

class _$CommunityListStateImpl implements _CommunityListState {
  const _$CommunityListStateImpl(
      {this.isLoading = false,
      this.isLoadingMore = false,
      this.isInitialized = false,
      final List<CommunityPostEntity> posts = const [],
      this.nextCursor,
      this.hasMore = true,
      this.errorMessage,
      this.sort = PostSort.latest})
      : _posts = posts;

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isLoadingMore;
  @override
  @JsonKey()
  final bool isInitialized;
  final List<CommunityPostEntity> _posts;
  @override
  @JsonKey()
  List<CommunityPostEntity> get posts {
    if (_posts is EqualUnmodifiableListView) return _posts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_posts);
  }

  @override
  final String? nextCursor;
  @override
  @JsonKey()
  final bool hasMore;
  @override
  final String? errorMessage;
  @override
  @JsonKey()
  final PostSort sort;

  @override
  String toString() {
    return 'CommunityListState(isLoading: $isLoading, isLoadingMore: $isLoadingMore, isInitialized: $isInitialized, posts: $posts, nextCursor: $nextCursor, hasMore: $hasMore, errorMessage: $errorMessage, sort: $sort)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommunityListStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isLoadingMore, isLoadingMore) ||
                other.isLoadingMore == isLoadingMore) &&
            (identical(other.isInitialized, isInitialized) ||
                other.isInitialized == isInitialized) &&
            const DeepCollectionEquality().equals(other._posts, _posts) &&
            (identical(other.nextCursor, nextCursor) ||
                other.nextCursor == nextCursor) &&
            (identical(other.hasMore, hasMore) || other.hasMore == hasMore) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.sort, sort) || other.sort == sort));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isLoadingMore,
      isInitialized,
      const DeepCollectionEquality().hash(_posts),
      nextCursor,
      hasMore,
      errorMessage,
      sort);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommunityListStateImplCopyWith<_$CommunityListStateImpl> get copyWith =>
      __$$CommunityListStateImplCopyWithImpl<_$CommunityListStateImpl>(
          this, _$identity);
}

abstract class _CommunityListState implements CommunityListState {
  const factory _CommunityListState(
      {final bool isLoading,
      final bool isLoadingMore,
      final bool isInitialized,
      final List<CommunityPostEntity> posts,
      final String? nextCursor,
      final bool hasMore,
      final String? errorMessage,
      final PostSort sort}) = _$CommunityListStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isLoadingMore;
  @override
  bool get isInitialized;
  @override
  List<CommunityPostEntity> get posts;
  @override
  String? get nextCursor;
  @override
  bool get hasMore;
  @override
  String? get errorMessage;
  @override
  PostSort get sort;
  @override
  @JsonKey(ignore: true)
  _$$CommunityListStateImplCopyWith<_$CommunityListStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
