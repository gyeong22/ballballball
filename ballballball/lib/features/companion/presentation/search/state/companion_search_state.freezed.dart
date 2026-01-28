// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'companion_search_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CompanionSearchState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<String> recentSearches) initial,
    required TResult Function() searching,
    required TResult Function(
            String query,
            List<CompanionEntity> results,
            bool hasMore,
            int currentPage,
            bool isLoadingMore,
            List<String> recentSearches)
        loaded,
    required TResult Function(String query, List<String> recentSearches) empty,
    required TResult Function(String message, List<String> recentSearches)
        error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<String> recentSearches)? initial,
    TResult? Function()? searching,
    TResult? Function(String query, List<CompanionEntity> results, bool hasMore,
            int currentPage, bool isLoadingMore, List<String> recentSearches)?
        loaded,
    TResult? Function(String query, List<String> recentSearches)? empty,
    TResult? Function(String message, List<String> recentSearches)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<String> recentSearches)? initial,
    TResult Function()? searching,
    TResult Function(String query, List<CompanionEntity> results, bool hasMore,
            int currentPage, bool isLoadingMore, List<String> recentSearches)?
        loaded,
    TResult Function(String query, List<String> recentSearches)? empty,
    TResult Function(String message, List<String> recentSearches)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Searching value) searching,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Empty value) empty,
    required TResult Function(_Error value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Searching value)? searching,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Empty value)? empty,
    TResult? Function(_Error value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Searching value)? searching,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Empty value)? empty,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompanionSearchStateCopyWith<$Res> {
  factory $CompanionSearchStateCopyWith(CompanionSearchState value,
          $Res Function(CompanionSearchState) then) =
      _$CompanionSearchStateCopyWithImpl<$Res, CompanionSearchState>;
}

/// @nodoc
class _$CompanionSearchStateCopyWithImpl<$Res,
        $Val extends CompanionSearchState>
    implements $CompanionSearchStateCopyWith<$Res> {
  _$CompanionSearchStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$InitialImplCopyWith<$Res> {
  factory _$$InitialImplCopyWith(
          _$InitialImpl value, $Res Function(_$InitialImpl) then) =
      __$$InitialImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<String> recentSearches});
}

/// @nodoc
class __$$InitialImplCopyWithImpl<$Res>
    extends _$CompanionSearchStateCopyWithImpl<$Res, _$InitialImpl>
    implements _$$InitialImplCopyWith<$Res> {
  __$$InitialImplCopyWithImpl(
      _$InitialImpl _value, $Res Function(_$InitialImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? recentSearches = null,
  }) {
    return _then(_$InitialImpl(
      recentSearches: null == recentSearches
          ? _value._recentSearches
          : recentSearches // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc

class _$InitialImpl implements _Initial {
  const _$InitialImpl({final List<String> recentSearches = const []})
      : _recentSearches = recentSearches;

  final List<String> _recentSearches;
  @override
  @JsonKey()
  List<String> get recentSearches {
    if (_recentSearches is EqualUnmodifiableListView) return _recentSearches;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recentSearches);
  }

  @override
  String toString() {
    return 'CompanionSearchState.initial(recentSearches: $recentSearches)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InitialImpl &&
            const DeepCollectionEquality()
                .equals(other._recentSearches, _recentSearches));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_recentSearches));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$InitialImplCopyWith<_$InitialImpl> get copyWith =>
      __$$InitialImplCopyWithImpl<_$InitialImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<String> recentSearches) initial,
    required TResult Function() searching,
    required TResult Function(
            String query,
            List<CompanionEntity> results,
            bool hasMore,
            int currentPage,
            bool isLoadingMore,
            List<String> recentSearches)
        loaded,
    required TResult Function(String query, List<String> recentSearches) empty,
    required TResult Function(String message, List<String> recentSearches)
        error,
  }) {
    return initial(recentSearches);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<String> recentSearches)? initial,
    TResult? Function()? searching,
    TResult? Function(String query, List<CompanionEntity> results, bool hasMore,
            int currentPage, bool isLoadingMore, List<String> recentSearches)?
        loaded,
    TResult? Function(String query, List<String> recentSearches)? empty,
    TResult? Function(String message, List<String> recentSearches)? error,
  }) {
    return initial?.call(recentSearches);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<String> recentSearches)? initial,
    TResult Function()? searching,
    TResult Function(String query, List<CompanionEntity> results, bool hasMore,
            int currentPage, bool isLoadingMore, List<String> recentSearches)?
        loaded,
    TResult Function(String query, List<String> recentSearches)? empty,
    TResult Function(String message, List<String> recentSearches)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(recentSearches);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Searching value) searching,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Empty value) empty,
    required TResult Function(_Error value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Searching value)? searching,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Empty value)? empty,
    TResult? Function(_Error value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Searching value)? searching,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Empty value)? empty,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class _Initial implements CompanionSearchState {
  const factory _Initial({final List<String> recentSearches}) = _$InitialImpl;

  List<String> get recentSearches;
  @JsonKey(ignore: true)
  _$$InitialImplCopyWith<_$InitialImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SearchingImplCopyWith<$Res> {
  factory _$$SearchingImplCopyWith(
          _$SearchingImpl value, $Res Function(_$SearchingImpl) then) =
      __$$SearchingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SearchingImplCopyWithImpl<$Res>
    extends _$CompanionSearchStateCopyWithImpl<$Res, _$SearchingImpl>
    implements _$$SearchingImplCopyWith<$Res> {
  __$$SearchingImplCopyWithImpl(
      _$SearchingImpl _value, $Res Function(_$SearchingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$SearchingImpl implements _Searching {
  const _$SearchingImpl();

  @override
  String toString() {
    return 'CompanionSearchState.searching()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$SearchingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<String> recentSearches) initial,
    required TResult Function() searching,
    required TResult Function(
            String query,
            List<CompanionEntity> results,
            bool hasMore,
            int currentPage,
            bool isLoadingMore,
            List<String> recentSearches)
        loaded,
    required TResult Function(String query, List<String> recentSearches) empty,
    required TResult Function(String message, List<String> recentSearches)
        error,
  }) {
    return searching();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<String> recentSearches)? initial,
    TResult? Function()? searching,
    TResult? Function(String query, List<CompanionEntity> results, bool hasMore,
            int currentPage, bool isLoadingMore, List<String> recentSearches)?
        loaded,
    TResult? Function(String query, List<String> recentSearches)? empty,
    TResult? Function(String message, List<String> recentSearches)? error,
  }) {
    return searching?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<String> recentSearches)? initial,
    TResult Function()? searching,
    TResult Function(String query, List<CompanionEntity> results, bool hasMore,
            int currentPage, bool isLoadingMore, List<String> recentSearches)?
        loaded,
    TResult Function(String query, List<String> recentSearches)? empty,
    TResult Function(String message, List<String> recentSearches)? error,
    required TResult orElse(),
  }) {
    if (searching != null) {
      return searching();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Searching value) searching,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Empty value) empty,
    required TResult Function(_Error value) error,
  }) {
    return searching(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Searching value)? searching,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Empty value)? empty,
    TResult? Function(_Error value)? error,
  }) {
    return searching?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Searching value)? searching,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Empty value)? empty,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (searching != null) {
      return searching(this);
    }
    return orElse();
  }
}

abstract class _Searching implements CompanionSearchState {
  const factory _Searching() = _$SearchingImpl;
}

/// @nodoc
abstract class _$$LoadedImplCopyWith<$Res> {
  factory _$$LoadedImplCopyWith(
          _$LoadedImpl value, $Res Function(_$LoadedImpl) then) =
      __$$LoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {String query,
      List<CompanionEntity> results,
      bool hasMore,
      int currentPage,
      bool isLoadingMore,
      List<String> recentSearches});
}

/// @nodoc
class __$$LoadedImplCopyWithImpl<$Res>
    extends _$CompanionSearchStateCopyWithImpl<$Res, _$LoadedImpl>
    implements _$$LoadedImplCopyWith<$Res> {
  __$$LoadedImplCopyWithImpl(
      _$LoadedImpl _value, $Res Function(_$LoadedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = null,
    Object? results = null,
    Object? hasMore = null,
    Object? currentPage = null,
    Object? isLoadingMore = null,
    Object? recentSearches = null,
  }) {
    return _then(_$LoadedImpl(
      query: null == query
          ? _value.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
      results: null == results
          ? _value._results
          : results // ignore: cast_nullable_to_non_nullable
              as List<CompanionEntity>,
      hasMore: null == hasMore
          ? _value.hasMore
          : hasMore // ignore: cast_nullable_to_non_nullable
              as bool,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      isLoadingMore: null == isLoadingMore
          ? _value.isLoadingMore
          : isLoadingMore // ignore: cast_nullable_to_non_nullable
              as bool,
      recentSearches: null == recentSearches
          ? _value._recentSearches
          : recentSearches // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc

class _$LoadedImpl implements _Loaded {
  const _$LoadedImpl(
      {required this.query,
      required final List<CompanionEntity> results,
      required this.hasMore,
      required this.currentPage,
      this.isLoadingMore = false,
      final List<String> recentSearches = const []})
      : _results = results,
        _recentSearches = recentSearches;

  @override
  final String query;
  final List<CompanionEntity> _results;
  @override
  List<CompanionEntity> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  @override
  final bool hasMore;
  @override
  final int currentPage;
  @override
  @JsonKey()
  final bool isLoadingMore;
  final List<String> _recentSearches;
  @override
  @JsonKey()
  List<String> get recentSearches {
    if (_recentSearches is EqualUnmodifiableListView) return _recentSearches;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recentSearches);
  }

  @override
  String toString() {
    return 'CompanionSearchState.loaded(query: $query, results: $results, hasMore: $hasMore, currentPage: $currentPage, isLoadingMore: $isLoadingMore, recentSearches: $recentSearches)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoadedImpl &&
            (identical(other.query, query) || other.query == query) &&
            const DeepCollectionEquality().equals(other._results, _results) &&
            (identical(other.hasMore, hasMore) || other.hasMore == hasMore) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.isLoadingMore, isLoadingMore) ||
                other.isLoadingMore == isLoadingMore) &&
            const DeepCollectionEquality()
                .equals(other._recentSearches, _recentSearches));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      query,
      const DeepCollectionEquality().hash(_results),
      hasMore,
      currentPage,
      isLoadingMore,
      const DeepCollectionEquality().hash(_recentSearches));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoadedImplCopyWith<_$LoadedImpl> get copyWith =>
      __$$LoadedImplCopyWithImpl<_$LoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<String> recentSearches) initial,
    required TResult Function() searching,
    required TResult Function(
            String query,
            List<CompanionEntity> results,
            bool hasMore,
            int currentPage,
            bool isLoadingMore,
            List<String> recentSearches)
        loaded,
    required TResult Function(String query, List<String> recentSearches) empty,
    required TResult Function(String message, List<String> recentSearches)
        error,
  }) {
    return loaded(
        query, results, hasMore, currentPage, isLoadingMore, recentSearches);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<String> recentSearches)? initial,
    TResult? Function()? searching,
    TResult? Function(String query, List<CompanionEntity> results, bool hasMore,
            int currentPage, bool isLoadingMore, List<String> recentSearches)?
        loaded,
    TResult? Function(String query, List<String> recentSearches)? empty,
    TResult? Function(String message, List<String> recentSearches)? error,
  }) {
    return loaded?.call(
        query, results, hasMore, currentPage, isLoadingMore, recentSearches);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<String> recentSearches)? initial,
    TResult Function()? searching,
    TResult Function(String query, List<CompanionEntity> results, bool hasMore,
            int currentPage, bool isLoadingMore, List<String> recentSearches)?
        loaded,
    TResult Function(String query, List<String> recentSearches)? empty,
    TResult Function(String message, List<String> recentSearches)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(
          query, results, hasMore, currentPage, isLoadingMore, recentSearches);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Searching value) searching,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Empty value) empty,
    required TResult Function(_Error value) error,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Searching value)? searching,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Empty value)? empty,
    TResult? Function(_Error value)? error,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Searching value)? searching,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Empty value)? empty,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class _Loaded implements CompanionSearchState {
  const factory _Loaded(
      {required final String query,
      required final List<CompanionEntity> results,
      required final bool hasMore,
      required final int currentPage,
      final bool isLoadingMore,
      final List<String> recentSearches}) = _$LoadedImpl;

  String get query;
  List<CompanionEntity> get results;
  bool get hasMore;
  int get currentPage;
  bool get isLoadingMore;
  List<String> get recentSearches;
  @JsonKey(ignore: true)
  _$$LoadedImplCopyWith<_$LoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$EmptyImplCopyWith<$Res> {
  factory _$$EmptyImplCopyWith(
          _$EmptyImpl value, $Res Function(_$EmptyImpl) then) =
      __$$EmptyImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String query, List<String> recentSearches});
}

/// @nodoc
class __$$EmptyImplCopyWithImpl<$Res>
    extends _$CompanionSearchStateCopyWithImpl<$Res, _$EmptyImpl>
    implements _$$EmptyImplCopyWith<$Res> {
  __$$EmptyImplCopyWithImpl(
      _$EmptyImpl _value, $Res Function(_$EmptyImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? query = null,
    Object? recentSearches = null,
  }) {
    return _then(_$EmptyImpl(
      query: null == query
          ? _value.query
          : query // ignore: cast_nullable_to_non_nullable
              as String,
      recentSearches: null == recentSearches
          ? _value._recentSearches
          : recentSearches // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc

class _$EmptyImpl implements _Empty {
  const _$EmptyImpl(
      {required this.query, final List<String> recentSearches = const []})
      : _recentSearches = recentSearches;

  @override
  final String query;
  final List<String> _recentSearches;
  @override
  @JsonKey()
  List<String> get recentSearches {
    if (_recentSearches is EqualUnmodifiableListView) return _recentSearches;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recentSearches);
  }

  @override
  String toString() {
    return 'CompanionSearchState.empty(query: $query, recentSearches: $recentSearches)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EmptyImpl &&
            (identical(other.query, query) || other.query == query) &&
            const DeepCollectionEquality()
                .equals(other._recentSearches, _recentSearches));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, query, const DeepCollectionEquality().hash(_recentSearches));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EmptyImplCopyWith<_$EmptyImpl> get copyWith =>
      __$$EmptyImplCopyWithImpl<_$EmptyImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<String> recentSearches) initial,
    required TResult Function() searching,
    required TResult Function(
            String query,
            List<CompanionEntity> results,
            bool hasMore,
            int currentPage,
            bool isLoadingMore,
            List<String> recentSearches)
        loaded,
    required TResult Function(String query, List<String> recentSearches) empty,
    required TResult Function(String message, List<String> recentSearches)
        error,
  }) {
    return empty(query, recentSearches);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<String> recentSearches)? initial,
    TResult? Function()? searching,
    TResult? Function(String query, List<CompanionEntity> results, bool hasMore,
            int currentPage, bool isLoadingMore, List<String> recentSearches)?
        loaded,
    TResult? Function(String query, List<String> recentSearches)? empty,
    TResult? Function(String message, List<String> recentSearches)? error,
  }) {
    return empty?.call(query, recentSearches);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<String> recentSearches)? initial,
    TResult Function()? searching,
    TResult Function(String query, List<CompanionEntity> results, bool hasMore,
            int currentPage, bool isLoadingMore, List<String> recentSearches)?
        loaded,
    TResult Function(String query, List<String> recentSearches)? empty,
    TResult Function(String message, List<String> recentSearches)? error,
    required TResult orElse(),
  }) {
    if (empty != null) {
      return empty(query, recentSearches);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Searching value) searching,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Empty value) empty,
    required TResult Function(_Error value) error,
  }) {
    return empty(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Searching value)? searching,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Empty value)? empty,
    TResult? Function(_Error value)? error,
  }) {
    return empty?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Searching value)? searching,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Empty value)? empty,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (empty != null) {
      return empty(this);
    }
    return orElse();
  }
}

abstract class _Empty implements CompanionSearchState {
  const factory _Empty(
      {required final String query,
      final List<String> recentSearches}) = _$EmptyImpl;

  String get query;
  List<String> get recentSearches;
  @JsonKey(ignore: true)
  _$$EmptyImplCopyWith<_$EmptyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ErrorImplCopyWith<$Res> {
  factory _$$ErrorImplCopyWith(
          _$ErrorImpl value, $Res Function(_$ErrorImpl) then) =
      __$$ErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message, List<String> recentSearches});
}

/// @nodoc
class __$$ErrorImplCopyWithImpl<$Res>
    extends _$CompanionSearchStateCopyWithImpl<$Res, _$ErrorImpl>
    implements _$$ErrorImplCopyWith<$Res> {
  __$$ErrorImplCopyWithImpl(
      _$ErrorImpl _value, $Res Function(_$ErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? recentSearches = null,
  }) {
    return _then(_$ErrorImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      recentSearches: null == recentSearches
          ? _value._recentSearches
          : recentSearches // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc

class _$ErrorImpl implements _Error {
  const _$ErrorImpl(
      {required this.message, final List<String> recentSearches = const []})
      : _recentSearches = recentSearches;

  @override
  final String message;
  final List<String> _recentSearches;
  @override
  @JsonKey()
  List<String> get recentSearches {
    if (_recentSearches is EqualUnmodifiableListView) return _recentSearches;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recentSearches);
  }

  @override
  String toString() {
    return 'CompanionSearchState.error(message: $message, recentSearches: $recentSearches)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ErrorImpl &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality()
                .equals(other._recentSearches, _recentSearches));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message,
      const DeepCollectionEquality().hash(_recentSearches));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      __$$ErrorImplCopyWithImpl<_$ErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<String> recentSearches) initial,
    required TResult Function() searching,
    required TResult Function(
            String query,
            List<CompanionEntity> results,
            bool hasMore,
            int currentPage,
            bool isLoadingMore,
            List<String> recentSearches)
        loaded,
    required TResult Function(String query, List<String> recentSearches) empty,
    required TResult Function(String message, List<String> recentSearches)
        error,
  }) {
    return error(message, recentSearches);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<String> recentSearches)? initial,
    TResult? Function()? searching,
    TResult? Function(String query, List<CompanionEntity> results, bool hasMore,
            int currentPage, bool isLoadingMore, List<String> recentSearches)?
        loaded,
    TResult? Function(String query, List<String> recentSearches)? empty,
    TResult? Function(String message, List<String> recentSearches)? error,
  }) {
    return error?.call(message, recentSearches);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<String> recentSearches)? initial,
    TResult Function()? searching,
    TResult Function(String query, List<CompanionEntity> results, bool hasMore,
            int currentPage, bool isLoadingMore, List<String> recentSearches)?
        loaded,
    TResult Function(String query, List<String> recentSearches)? empty,
    TResult Function(String message, List<String> recentSearches)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message, recentSearches);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Initial value) initial,
    required TResult Function(_Searching value) searching,
    required TResult Function(_Loaded value) loaded,
    required TResult Function(_Empty value) empty,
    required TResult Function(_Error value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Initial value)? initial,
    TResult? Function(_Searching value)? searching,
    TResult? Function(_Loaded value)? loaded,
    TResult? Function(_Empty value)? empty,
    TResult? Function(_Error value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Initial value)? initial,
    TResult Function(_Searching value)? searching,
    TResult Function(_Loaded value)? loaded,
    TResult Function(_Empty value)? empty,
    TResult Function(_Error value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class _Error implements CompanionSearchState {
  const factory _Error(
      {required final String message,
      final List<String> recentSearches}) = _$ErrorImpl;

  String get message;
  List<String> get recentSearches;
  @JsonKey(ignore: true)
  _$$ErrorImplCopyWith<_$ErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
