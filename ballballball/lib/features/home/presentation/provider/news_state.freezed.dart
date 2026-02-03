// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'news_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$NewsState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<NewsEntity> newsList) loaded,
    required TResult Function(String message) error,
    required TResult Function() empty,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<NewsEntity> newsList)? loaded,
    TResult? Function(String message)? error,
    TResult? Function()? empty,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<NewsEntity> newsList)? loaded,
    TResult Function(String message)? error,
    TResult Function()? empty,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NewsStateInitial value) initial,
    required TResult Function(NewsStateLoading value) loading,
    required TResult Function(NewsStateLoaded value) loaded,
    required TResult Function(NewsStateError value) error,
    required TResult Function(NewsStateEmpty value) empty,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NewsStateInitial value)? initial,
    TResult? Function(NewsStateLoading value)? loading,
    TResult? Function(NewsStateLoaded value)? loaded,
    TResult? Function(NewsStateError value)? error,
    TResult? Function(NewsStateEmpty value)? empty,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NewsStateInitial value)? initial,
    TResult Function(NewsStateLoading value)? loading,
    TResult Function(NewsStateLoaded value)? loaded,
    TResult Function(NewsStateError value)? error,
    TResult Function(NewsStateEmpty value)? empty,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NewsStateCopyWith<$Res> {
  factory $NewsStateCopyWith(NewsState value, $Res Function(NewsState) then) =
      _$NewsStateCopyWithImpl<$Res, NewsState>;
}

/// @nodoc
class _$NewsStateCopyWithImpl<$Res, $Val extends NewsState>
    implements $NewsStateCopyWith<$Res> {
  _$NewsStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$NewsStateInitialImplCopyWith<$Res> {
  factory _$$NewsStateInitialImplCopyWith(_$NewsStateInitialImpl value,
          $Res Function(_$NewsStateInitialImpl) then) =
      __$$NewsStateInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$NewsStateInitialImplCopyWithImpl<$Res>
    extends _$NewsStateCopyWithImpl<$Res, _$NewsStateInitialImpl>
    implements _$$NewsStateInitialImplCopyWith<$Res> {
  __$$NewsStateInitialImplCopyWithImpl(_$NewsStateInitialImpl _value,
      $Res Function(_$NewsStateInitialImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$NewsStateInitialImpl implements NewsStateInitial {
  const _$NewsStateInitialImpl();

  @override
  String toString() {
    return 'NewsState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$NewsStateInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<NewsEntity> newsList) loaded,
    required TResult Function(String message) error,
    required TResult Function() empty,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<NewsEntity> newsList)? loaded,
    TResult? Function(String message)? error,
    TResult? Function()? empty,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<NewsEntity> newsList)? loaded,
    TResult Function(String message)? error,
    TResult Function()? empty,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NewsStateInitial value) initial,
    required TResult Function(NewsStateLoading value) loading,
    required TResult Function(NewsStateLoaded value) loaded,
    required TResult Function(NewsStateError value) error,
    required TResult Function(NewsStateEmpty value) empty,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NewsStateInitial value)? initial,
    TResult? Function(NewsStateLoading value)? loading,
    TResult? Function(NewsStateLoaded value)? loaded,
    TResult? Function(NewsStateError value)? error,
    TResult? Function(NewsStateEmpty value)? empty,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NewsStateInitial value)? initial,
    TResult Function(NewsStateLoading value)? loading,
    TResult Function(NewsStateLoaded value)? loaded,
    TResult Function(NewsStateError value)? error,
    TResult Function(NewsStateEmpty value)? empty,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class NewsStateInitial implements NewsState {
  const factory NewsStateInitial() = _$NewsStateInitialImpl;
}

/// @nodoc
abstract class _$$NewsStateLoadingImplCopyWith<$Res> {
  factory _$$NewsStateLoadingImplCopyWith(_$NewsStateLoadingImpl value,
          $Res Function(_$NewsStateLoadingImpl) then) =
      __$$NewsStateLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$NewsStateLoadingImplCopyWithImpl<$Res>
    extends _$NewsStateCopyWithImpl<$Res, _$NewsStateLoadingImpl>
    implements _$$NewsStateLoadingImplCopyWith<$Res> {
  __$$NewsStateLoadingImplCopyWithImpl(_$NewsStateLoadingImpl _value,
      $Res Function(_$NewsStateLoadingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$NewsStateLoadingImpl implements NewsStateLoading {
  const _$NewsStateLoadingImpl();

  @override
  String toString() {
    return 'NewsState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$NewsStateLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<NewsEntity> newsList) loaded,
    required TResult Function(String message) error,
    required TResult Function() empty,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<NewsEntity> newsList)? loaded,
    TResult? Function(String message)? error,
    TResult? Function()? empty,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<NewsEntity> newsList)? loaded,
    TResult Function(String message)? error,
    TResult Function()? empty,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NewsStateInitial value) initial,
    required TResult Function(NewsStateLoading value) loading,
    required TResult Function(NewsStateLoaded value) loaded,
    required TResult Function(NewsStateError value) error,
    required TResult Function(NewsStateEmpty value) empty,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NewsStateInitial value)? initial,
    TResult? Function(NewsStateLoading value)? loading,
    TResult? Function(NewsStateLoaded value)? loaded,
    TResult? Function(NewsStateError value)? error,
    TResult? Function(NewsStateEmpty value)? empty,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NewsStateInitial value)? initial,
    TResult Function(NewsStateLoading value)? loading,
    TResult Function(NewsStateLoaded value)? loaded,
    TResult Function(NewsStateError value)? error,
    TResult Function(NewsStateEmpty value)? empty,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class NewsStateLoading implements NewsState {
  const factory NewsStateLoading() = _$NewsStateLoadingImpl;
}

/// @nodoc
abstract class _$$NewsStateLoadedImplCopyWith<$Res> {
  factory _$$NewsStateLoadedImplCopyWith(_$NewsStateLoadedImpl value,
          $Res Function(_$NewsStateLoadedImpl) then) =
      __$$NewsStateLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<NewsEntity> newsList});
}

/// @nodoc
class __$$NewsStateLoadedImplCopyWithImpl<$Res>
    extends _$NewsStateCopyWithImpl<$Res, _$NewsStateLoadedImpl>
    implements _$$NewsStateLoadedImplCopyWith<$Res> {
  __$$NewsStateLoadedImplCopyWithImpl(
      _$NewsStateLoadedImpl _value, $Res Function(_$NewsStateLoadedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? newsList = null,
  }) {
    return _then(_$NewsStateLoadedImpl(
      newsList: null == newsList
          ? _value._newsList
          : newsList // ignore: cast_nullable_to_non_nullable
              as List<NewsEntity>,
    ));
  }
}

/// @nodoc

class _$NewsStateLoadedImpl implements NewsStateLoaded {
  const _$NewsStateLoadedImpl({required final List<NewsEntity> newsList})
      : _newsList = newsList;

  final List<NewsEntity> _newsList;
  @override
  List<NewsEntity> get newsList {
    if (_newsList is EqualUnmodifiableListView) return _newsList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_newsList);
  }

  @override
  String toString() {
    return 'NewsState.loaded(newsList: $newsList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NewsStateLoadedImpl &&
            const DeepCollectionEquality().equals(other._newsList, _newsList));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_newsList));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NewsStateLoadedImplCopyWith<_$NewsStateLoadedImpl> get copyWith =>
      __$$NewsStateLoadedImplCopyWithImpl<_$NewsStateLoadedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<NewsEntity> newsList) loaded,
    required TResult Function(String message) error,
    required TResult Function() empty,
  }) {
    return loaded(newsList);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<NewsEntity> newsList)? loaded,
    TResult? Function(String message)? error,
    TResult? Function()? empty,
  }) {
    return loaded?.call(newsList);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<NewsEntity> newsList)? loaded,
    TResult Function(String message)? error,
    TResult Function()? empty,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(newsList);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NewsStateInitial value) initial,
    required TResult Function(NewsStateLoading value) loading,
    required TResult Function(NewsStateLoaded value) loaded,
    required TResult Function(NewsStateError value) error,
    required TResult Function(NewsStateEmpty value) empty,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NewsStateInitial value)? initial,
    TResult? Function(NewsStateLoading value)? loading,
    TResult? Function(NewsStateLoaded value)? loaded,
    TResult? Function(NewsStateError value)? error,
    TResult? Function(NewsStateEmpty value)? empty,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NewsStateInitial value)? initial,
    TResult Function(NewsStateLoading value)? loading,
    TResult Function(NewsStateLoaded value)? loaded,
    TResult Function(NewsStateError value)? error,
    TResult Function(NewsStateEmpty value)? empty,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class NewsStateLoaded implements NewsState {
  const factory NewsStateLoaded({required final List<NewsEntity> newsList}) =
      _$NewsStateLoadedImpl;

  List<NewsEntity> get newsList;
  @JsonKey(ignore: true)
  _$$NewsStateLoadedImplCopyWith<_$NewsStateLoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$NewsStateErrorImplCopyWith<$Res> {
  factory _$$NewsStateErrorImplCopyWith(_$NewsStateErrorImpl value,
          $Res Function(_$NewsStateErrorImpl) then) =
      __$$NewsStateErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$NewsStateErrorImplCopyWithImpl<$Res>
    extends _$NewsStateCopyWithImpl<$Res, _$NewsStateErrorImpl>
    implements _$$NewsStateErrorImplCopyWith<$Res> {
  __$$NewsStateErrorImplCopyWithImpl(
      _$NewsStateErrorImpl _value, $Res Function(_$NewsStateErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$NewsStateErrorImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$NewsStateErrorImpl implements NewsStateError {
  const _$NewsStateErrorImpl({required this.message});

  @override
  final String message;

  @override
  String toString() {
    return 'NewsState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NewsStateErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NewsStateErrorImplCopyWith<_$NewsStateErrorImpl> get copyWith =>
      __$$NewsStateErrorImplCopyWithImpl<_$NewsStateErrorImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<NewsEntity> newsList) loaded,
    required TResult Function(String message) error,
    required TResult Function() empty,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<NewsEntity> newsList)? loaded,
    TResult? Function(String message)? error,
    TResult? Function()? empty,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<NewsEntity> newsList)? loaded,
    TResult Function(String message)? error,
    TResult Function()? empty,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NewsStateInitial value) initial,
    required TResult Function(NewsStateLoading value) loading,
    required TResult Function(NewsStateLoaded value) loaded,
    required TResult Function(NewsStateError value) error,
    required TResult Function(NewsStateEmpty value) empty,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NewsStateInitial value)? initial,
    TResult? Function(NewsStateLoading value)? loading,
    TResult? Function(NewsStateLoaded value)? loaded,
    TResult? Function(NewsStateError value)? error,
    TResult? Function(NewsStateEmpty value)? empty,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NewsStateInitial value)? initial,
    TResult Function(NewsStateLoading value)? loading,
    TResult Function(NewsStateLoaded value)? loaded,
    TResult Function(NewsStateError value)? error,
    TResult Function(NewsStateEmpty value)? empty,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class NewsStateError implements NewsState {
  const factory NewsStateError({required final String message}) =
      _$NewsStateErrorImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$NewsStateErrorImplCopyWith<_$NewsStateErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$NewsStateEmptyImplCopyWith<$Res> {
  factory _$$NewsStateEmptyImplCopyWith(_$NewsStateEmptyImpl value,
          $Res Function(_$NewsStateEmptyImpl) then) =
      __$$NewsStateEmptyImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$NewsStateEmptyImplCopyWithImpl<$Res>
    extends _$NewsStateCopyWithImpl<$Res, _$NewsStateEmptyImpl>
    implements _$$NewsStateEmptyImplCopyWith<$Res> {
  __$$NewsStateEmptyImplCopyWithImpl(
      _$NewsStateEmptyImpl _value, $Res Function(_$NewsStateEmptyImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$NewsStateEmptyImpl implements NewsStateEmpty {
  const _$NewsStateEmptyImpl();

  @override
  String toString() {
    return 'NewsState.empty()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$NewsStateEmptyImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<NewsEntity> newsList) loaded,
    required TResult Function(String message) error,
    required TResult Function() empty,
  }) {
    return empty();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<NewsEntity> newsList)? loaded,
    TResult? Function(String message)? error,
    TResult? Function()? empty,
  }) {
    return empty?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<NewsEntity> newsList)? loaded,
    TResult Function(String message)? error,
    TResult Function()? empty,
    required TResult orElse(),
  }) {
    if (empty != null) {
      return empty();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NewsStateInitial value) initial,
    required TResult Function(NewsStateLoading value) loading,
    required TResult Function(NewsStateLoaded value) loaded,
    required TResult Function(NewsStateError value) error,
    required TResult Function(NewsStateEmpty value) empty,
  }) {
    return empty(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NewsStateInitial value)? initial,
    TResult? Function(NewsStateLoading value)? loading,
    TResult? Function(NewsStateLoaded value)? loaded,
    TResult? Function(NewsStateError value)? error,
    TResult? Function(NewsStateEmpty value)? empty,
  }) {
    return empty?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NewsStateInitial value)? initial,
    TResult Function(NewsStateLoading value)? loading,
    TResult Function(NewsStateLoaded value)? loaded,
    TResult Function(NewsStateError value)? error,
    TResult Function(NewsStateEmpty value)? empty,
    required TResult orElse(),
  }) {
    if (empty != null) {
      return empty(this);
    }
    return orElse();
  }
}

abstract class NewsStateEmpty implements NewsState {
  const factory NewsStateEmpty() = _$NewsStateEmptyImpl;
}
