// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CommunityDetailState {
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isLoadingCommentsMore => throw _privateConstructorUsedError;
  CommunityPostEntity? get post => throw _privateConstructorUsedError;
  List<CommunityCommentEntity> get comments =>
      throw _privateConstructorUsedError;
  String? get commentsNextCursor => throw _privateConstructorUsedError;
  bool get commentsHasMore => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $CommunityDetailStateCopyWith<CommunityDetailState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommunityDetailStateCopyWith<$Res> {
  factory $CommunityDetailStateCopyWith(CommunityDetailState value,
          $Res Function(CommunityDetailState) then) =
      _$CommunityDetailStateCopyWithImpl<$Res, CommunityDetailState>;
  @useResult
  $Res call(
      {bool isLoading,
      bool isLoadingCommentsMore,
      CommunityPostEntity? post,
      List<CommunityCommentEntity> comments,
      String? commentsNextCursor,
      bool commentsHasMore,
      String? errorMessage});
}

/// @nodoc
class _$CommunityDetailStateCopyWithImpl<$Res,
        $Val extends CommunityDetailState>
    implements $CommunityDetailStateCopyWith<$Res> {
  _$CommunityDetailStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isLoadingCommentsMore = null,
    Object? post = freezed,
    Object? comments = null,
    Object? commentsNextCursor = freezed,
    Object? commentsHasMore = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_value.copyWith(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingCommentsMore: null == isLoadingCommentsMore
          ? _value.isLoadingCommentsMore
          : isLoadingCommentsMore // ignore: cast_nullable_to_non_nullable
              as bool,
      post: freezed == post
          ? _value.post
          : post // ignore: cast_nullable_to_non_nullable
              as CommunityPostEntity?,
      comments: null == comments
          ? _value.comments
          : comments // ignore: cast_nullable_to_non_nullable
              as List<CommunityCommentEntity>,
      commentsNextCursor: freezed == commentsNextCursor
          ? _value.commentsNextCursor
          : commentsNextCursor // ignore: cast_nullable_to_non_nullable
              as String?,
      commentsHasMore: null == commentsHasMore
          ? _value.commentsHasMore
          : commentsHasMore // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommunityDetailStateImplCopyWith<$Res>
    implements $CommunityDetailStateCopyWith<$Res> {
  factory _$$CommunityDetailStateImplCopyWith(_$CommunityDetailStateImpl value,
          $Res Function(_$CommunityDetailStateImpl) then) =
      __$$CommunityDetailStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool isLoading,
      bool isLoadingCommentsMore,
      CommunityPostEntity? post,
      List<CommunityCommentEntity> comments,
      String? commentsNextCursor,
      bool commentsHasMore,
      String? errorMessage});
}

/// @nodoc
class __$$CommunityDetailStateImplCopyWithImpl<$Res>
    extends _$CommunityDetailStateCopyWithImpl<$Res, _$CommunityDetailStateImpl>
    implements _$$CommunityDetailStateImplCopyWith<$Res> {
  __$$CommunityDetailStateImplCopyWithImpl(_$CommunityDetailStateImpl _value,
      $Res Function(_$CommunityDetailStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? isLoadingCommentsMore = null,
    Object? post = freezed,
    Object? comments = null,
    Object? commentsNextCursor = freezed,
    Object? commentsHasMore = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_$CommunityDetailStateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isLoadingCommentsMore: null == isLoadingCommentsMore
          ? _value.isLoadingCommentsMore
          : isLoadingCommentsMore // ignore: cast_nullable_to_non_nullable
              as bool,
      post: freezed == post
          ? _value.post
          : post // ignore: cast_nullable_to_non_nullable
              as CommunityPostEntity?,
      comments: null == comments
          ? _value._comments
          : comments // ignore: cast_nullable_to_non_nullable
              as List<CommunityCommentEntity>,
      commentsNextCursor: freezed == commentsNextCursor
          ? _value.commentsNextCursor
          : commentsNextCursor // ignore: cast_nullable_to_non_nullable
              as String?,
      commentsHasMore: null == commentsHasMore
          ? _value.commentsHasMore
          : commentsHasMore // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$CommunityDetailStateImpl implements _CommunityDetailState {
  const _$CommunityDetailStateImpl(
      {this.isLoading = false,
      this.isLoadingCommentsMore = false,
      this.post,
      final List<CommunityCommentEntity> comments = const [],
      this.commentsNextCursor,
      this.commentsHasMore = false,
      this.errorMessage})
      : _comments = comments;

  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isLoadingCommentsMore;
  @override
  final CommunityPostEntity? post;
  final List<CommunityCommentEntity> _comments;
  @override
  @JsonKey()
  List<CommunityCommentEntity> get comments {
    if (_comments is EqualUnmodifiableListView) return _comments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_comments);
  }

  @override
  final String? commentsNextCursor;
  @override
  @JsonKey()
  final bool commentsHasMore;
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'CommunityDetailState(isLoading: $isLoading, isLoadingCommentsMore: $isLoadingCommentsMore, post: $post, comments: $comments, commentsNextCursor: $commentsNextCursor, commentsHasMore: $commentsHasMore, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommunityDetailStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isLoadingCommentsMore, isLoadingCommentsMore) ||
                other.isLoadingCommentsMore == isLoadingCommentsMore) &&
            (identical(other.post, post) || other.post == post) &&
            const DeepCollectionEquality().equals(other._comments, _comments) &&
            (identical(other.commentsNextCursor, commentsNextCursor) ||
                other.commentsNextCursor == commentsNextCursor) &&
            (identical(other.commentsHasMore, commentsHasMore) ||
                other.commentsHasMore == commentsHasMore) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      isLoading,
      isLoadingCommentsMore,
      post,
      const DeepCollectionEquality().hash(_comments),
      commentsNextCursor,
      commentsHasMore,
      errorMessage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommunityDetailStateImplCopyWith<_$CommunityDetailStateImpl>
      get copyWith =>
          __$$CommunityDetailStateImplCopyWithImpl<_$CommunityDetailStateImpl>(
              this, _$identity);
}

abstract class _CommunityDetailState implements CommunityDetailState {
  const factory _CommunityDetailState(
      {final bool isLoading,
      final bool isLoadingCommentsMore,
      final CommunityPostEntity? post,
      final List<CommunityCommentEntity> comments,
      final String? commentsNextCursor,
      final bool commentsHasMore,
      final String? errorMessage}) = _$CommunityDetailStateImpl;

  @override
  bool get isLoading;
  @override
  bool get isLoadingCommentsMore;
  @override
  CommunityPostEntity? get post;
  @override
  List<CommunityCommentEntity> get comments;
  @override
  String? get commentsNextCursor;
  @override
  bool get commentsHasMore;
  @override
  String? get errorMessage;
  @override
  @JsonKey(ignore: true)
  _$$CommunityDetailStateImplCopyWith<_$CommunityDetailStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}
