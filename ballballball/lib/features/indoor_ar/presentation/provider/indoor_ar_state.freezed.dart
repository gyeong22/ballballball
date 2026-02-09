// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'indoor_ar_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$IndoorArState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
            IndoorLocalizeEntity? localize,
            IndoorRouteEntity? route,
            int? mapId,
            List<IndoorPoiEntity> pois,
            List<IndoorLandmarkEntity> landmarks)
        loaded,
    required TResult Function(String message) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
            IndoorLocalizeEntity? localize,
            IndoorRouteEntity? route,
            int? mapId,
            List<IndoorPoiEntity> pois,
            List<IndoorLandmarkEntity> landmarks)?
        loaded,
    TResult? Function(String message)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
            IndoorLocalizeEntity? localize,
            IndoorRouteEntity? route,
            int? mapId,
            List<IndoorPoiEntity> pois,
            List<IndoorLandmarkEntity> landmarks)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(IndoorArInitial value) initial,
    required TResult Function(IndoorArLoading value) loading,
    required TResult Function(IndoorArLoaded value) loaded,
    required TResult Function(IndoorArError value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(IndoorArInitial value)? initial,
    TResult? Function(IndoorArLoading value)? loading,
    TResult? Function(IndoorArLoaded value)? loaded,
    TResult? Function(IndoorArError value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(IndoorArInitial value)? initial,
    TResult Function(IndoorArLoading value)? loading,
    TResult Function(IndoorArLoaded value)? loaded,
    TResult Function(IndoorArError value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IndoorArStateCopyWith<$Res> {
  factory $IndoorArStateCopyWith(
          IndoorArState value, $Res Function(IndoorArState) then) =
      _$IndoorArStateCopyWithImpl<$Res, IndoorArState>;
}

/// @nodoc
class _$IndoorArStateCopyWithImpl<$Res, $Val extends IndoorArState>
    implements $IndoorArStateCopyWith<$Res> {
  _$IndoorArStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$IndoorArInitialImplCopyWith<$Res> {
  factory _$$IndoorArInitialImplCopyWith(_$IndoorArInitialImpl value,
          $Res Function(_$IndoorArInitialImpl) then) =
      __$$IndoorArInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$IndoorArInitialImplCopyWithImpl<$Res>
    extends _$IndoorArStateCopyWithImpl<$Res, _$IndoorArInitialImpl>
    implements _$$IndoorArInitialImplCopyWith<$Res> {
  __$$IndoorArInitialImplCopyWithImpl(
      _$IndoorArInitialImpl _value, $Res Function(_$IndoorArInitialImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$IndoorArInitialImpl implements IndoorArInitial {
  const _$IndoorArInitialImpl();

  @override
  String toString() {
    return 'IndoorArState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$IndoorArInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
            IndoorLocalizeEntity? localize,
            IndoorRouteEntity? route,
            int? mapId,
            List<IndoorPoiEntity> pois,
            List<IndoorLandmarkEntity> landmarks)
        loaded,
    required TResult Function(String message) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
            IndoorLocalizeEntity? localize,
            IndoorRouteEntity? route,
            int? mapId,
            List<IndoorPoiEntity> pois,
            List<IndoorLandmarkEntity> landmarks)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
            IndoorLocalizeEntity? localize,
            IndoorRouteEntity? route,
            int? mapId,
            List<IndoorPoiEntity> pois,
            List<IndoorLandmarkEntity> landmarks)?
        loaded,
    TResult Function(String message)? error,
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
    required TResult Function(IndoorArInitial value) initial,
    required TResult Function(IndoorArLoading value) loading,
    required TResult Function(IndoorArLoaded value) loaded,
    required TResult Function(IndoorArError value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(IndoorArInitial value)? initial,
    TResult? Function(IndoorArLoading value)? loading,
    TResult? Function(IndoorArLoaded value)? loaded,
    TResult? Function(IndoorArError value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(IndoorArInitial value)? initial,
    TResult Function(IndoorArLoading value)? loading,
    TResult Function(IndoorArLoaded value)? loaded,
    TResult Function(IndoorArError value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class IndoorArInitial implements IndoorArState {
  const factory IndoorArInitial() = _$IndoorArInitialImpl;
}

/// @nodoc
abstract class _$$IndoorArLoadingImplCopyWith<$Res> {
  factory _$$IndoorArLoadingImplCopyWith(_$IndoorArLoadingImpl value,
          $Res Function(_$IndoorArLoadingImpl) then) =
      __$$IndoorArLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$IndoorArLoadingImplCopyWithImpl<$Res>
    extends _$IndoorArStateCopyWithImpl<$Res, _$IndoorArLoadingImpl>
    implements _$$IndoorArLoadingImplCopyWith<$Res> {
  __$$IndoorArLoadingImplCopyWithImpl(
      _$IndoorArLoadingImpl _value, $Res Function(_$IndoorArLoadingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$IndoorArLoadingImpl implements IndoorArLoading {
  const _$IndoorArLoadingImpl();

  @override
  String toString() {
    return 'IndoorArState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$IndoorArLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
            IndoorLocalizeEntity? localize,
            IndoorRouteEntity? route,
            int? mapId,
            List<IndoorPoiEntity> pois,
            List<IndoorLandmarkEntity> landmarks)
        loaded,
    required TResult Function(String message) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
            IndoorLocalizeEntity? localize,
            IndoorRouteEntity? route,
            int? mapId,
            List<IndoorPoiEntity> pois,
            List<IndoorLandmarkEntity> landmarks)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
            IndoorLocalizeEntity? localize,
            IndoorRouteEntity? route,
            int? mapId,
            List<IndoorPoiEntity> pois,
            List<IndoorLandmarkEntity> landmarks)?
        loaded,
    TResult Function(String message)? error,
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
    required TResult Function(IndoorArInitial value) initial,
    required TResult Function(IndoorArLoading value) loading,
    required TResult Function(IndoorArLoaded value) loaded,
    required TResult Function(IndoorArError value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(IndoorArInitial value)? initial,
    TResult? Function(IndoorArLoading value)? loading,
    TResult? Function(IndoorArLoaded value)? loaded,
    TResult? Function(IndoorArError value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(IndoorArInitial value)? initial,
    TResult Function(IndoorArLoading value)? loading,
    TResult Function(IndoorArLoaded value)? loaded,
    TResult Function(IndoorArError value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class IndoorArLoading implements IndoorArState {
  const factory IndoorArLoading() = _$IndoorArLoadingImpl;
}

/// @nodoc
abstract class _$$IndoorArLoadedImplCopyWith<$Res> {
  factory _$$IndoorArLoadedImplCopyWith(_$IndoorArLoadedImpl value,
          $Res Function(_$IndoorArLoadedImpl) then) =
      __$$IndoorArLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {IndoorLocalizeEntity? localize,
      IndoorRouteEntity? route,
      int? mapId,
      List<IndoorPoiEntity> pois,
      List<IndoorLandmarkEntity> landmarks});
}

/// @nodoc
class __$$IndoorArLoadedImplCopyWithImpl<$Res>
    extends _$IndoorArStateCopyWithImpl<$Res, _$IndoorArLoadedImpl>
    implements _$$IndoorArLoadedImplCopyWith<$Res> {
  __$$IndoorArLoadedImplCopyWithImpl(
      _$IndoorArLoadedImpl _value, $Res Function(_$IndoorArLoadedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? localize = freezed,
    Object? route = freezed,
    Object? mapId = freezed,
    Object? pois = null,
    Object? landmarks = null,
  }) {
    return _then(_$IndoorArLoadedImpl(
      localize: freezed == localize
          ? _value.localize
          : localize // ignore: cast_nullable_to_non_nullable
              as IndoorLocalizeEntity?,
      route: freezed == route
          ? _value.route
          : route // ignore: cast_nullable_to_non_nullable
              as IndoorRouteEntity?,
      mapId: freezed == mapId
          ? _value.mapId
          : mapId // ignore: cast_nullable_to_non_nullable
              as int?,
      pois: null == pois
          ? _value._pois
          : pois // ignore: cast_nullable_to_non_nullable
              as List<IndoorPoiEntity>,
      landmarks: null == landmarks
          ? _value._landmarks
          : landmarks // ignore: cast_nullable_to_non_nullable
              as List<IndoorLandmarkEntity>,
    ));
  }
}

/// @nodoc

class _$IndoorArLoadedImpl implements IndoorArLoaded {
  const _$IndoorArLoadedImpl(
      {this.localize,
      this.route,
      this.mapId,
      final List<IndoorPoiEntity> pois = const [],
      final List<IndoorLandmarkEntity> landmarks = const []})
      : _pois = pois,
        _landmarks = landmarks;

  @override
  final IndoorLocalizeEntity? localize;
  @override
  final IndoorRouteEntity? route;
  @override
  final int? mapId;
  final List<IndoorPoiEntity> _pois;
  @override
  @JsonKey()
  List<IndoorPoiEntity> get pois {
    if (_pois is EqualUnmodifiableListView) return _pois;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pois);
  }

  final List<IndoorLandmarkEntity> _landmarks;
  @override
  @JsonKey()
  List<IndoorLandmarkEntity> get landmarks {
    if (_landmarks is EqualUnmodifiableListView) return _landmarks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_landmarks);
  }

  @override
  String toString() {
    return 'IndoorArState.loaded(localize: $localize, route: $route, mapId: $mapId, pois: $pois, landmarks: $landmarks)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IndoorArLoadedImpl &&
            (identical(other.localize, localize) ||
                other.localize == localize) &&
            (identical(other.route, route) || other.route == route) &&
            (identical(other.mapId, mapId) || other.mapId == mapId) &&
            const DeepCollectionEquality().equals(other._pois, _pois) &&
            const DeepCollectionEquality()
                .equals(other._landmarks, _landmarks));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      localize,
      route,
      mapId,
      const DeepCollectionEquality().hash(_pois),
      const DeepCollectionEquality().hash(_landmarks));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IndoorArLoadedImplCopyWith<_$IndoorArLoadedImpl> get copyWith =>
      __$$IndoorArLoadedImplCopyWithImpl<_$IndoorArLoadedImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
            IndoorLocalizeEntity? localize,
            IndoorRouteEntity? route,
            int? mapId,
            List<IndoorPoiEntity> pois,
            List<IndoorLandmarkEntity> landmarks)
        loaded,
    required TResult Function(String message) error,
  }) {
    return loaded(localize, route, mapId, pois, landmarks);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
            IndoorLocalizeEntity? localize,
            IndoorRouteEntity? route,
            int? mapId,
            List<IndoorPoiEntity> pois,
            List<IndoorLandmarkEntity> landmarks)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    return loaded?.call(localize, route, mapId, pois, landmarks);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
            IndoorLocalizeEntity? localize,
            IndoorRouteEntity? route,
            int? mapId,
            List<IndoorPoiEntity> pois,
            List<IndoorLandmarkEntity> landmarks)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(localize, route, mapId, pois, landmarks);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(IndoorArInitial value) initial,
    required TResult Function(IndoorArLoading value) loading,
    required TResult Function(IndoorArLoaded value) loaded,
    required TResult Function(IndoorArError value) error,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(IndoorArInitial value)? initial,
    TResult? Function(IndoorArLoading value)? loading,
    TResult? Function(IndoorArLoaded value)? loaded,
    TResult? Function(IndoorArError value)? error,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(IndoorArInitial value)? initial,
    TResult Function(IndoorArLoading value)? loading,
    TResult Function(IndoorArLoaded value)? loaded,
    TResult Function(IndoorArError value)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class IndoorArLoaded implements IndoorArState {
  const factory IndoorArLoaded(
      {final IndoorLocalizeEntity? localize,
      final IndoorRouteEntity? route,
      final int? mapId,
      final List<IndoorPoiEntity> pois,
      final List<IndoorLandmarkEntity> landmarks}) = _$IndoorArLoadedImpl;

  IndoorLocalizeEntity? get localize;
  IndoorRouteEntity? get route;
  int? get mapId;
  List<IndoorPoiEntity> get pois;
  List<IndoorLandmarkEntity> get landmarks;
  @JsonKey(ignore: true)
  _$$IndoorArLoadedImplCopyWith<_$IndoorArLoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$IndoorArErrorImplCopyWith<$Res> {
  factory _$$IndoorArErrorImplCopyWith(
          _$IndoorArErrorImpl value, $Res Function(_$IndoorArErrorImpl) then) =
      __$$IndoorArErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$IndoorArErrorImplCopyWithImpl<$Res>
    extends _$IndoorArStateCopyWithImpl<$Res, _$IndoorArErrorImpl>
    implements _$$IndoorArErrorImplCopyWith<$Res> {
  __$$IndoorArErrorImplCopyWithImpl(
      _$IndoorArErrorImpl _value, $Res Function(_$IndoorArErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$IndoorArErrorImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$IndoorArErrorImpl implements IndoorArError {
  const _$IndoorArErrorImpl({required this.message});

  @override
  final String message;

  @override
  String toString() {
    return 'IndoorArState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IndoorArErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IndoorArErrorImplCopyWith<_$IndoorArErrorImpl> get copyWith =>
      __$$IndoorArErrorImplCopyWithImpl<_$IndoorArErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
            IndoorLocalizeEntity? localize,
            IndoorRouteEntity? route,
            int? mapId,
            List<IndoorPoiEntity> pois,
            List<IndoorLandmarkEntity> landmarks)
        loaded,
    required TResult Function(String message) error,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
            IndoorLocalizeEntity? localize,
            IndoorRouteEntity? route,
            int? mapId,
            List<IndoorPoiEntity> pois,
            List<IndoorLandmarkEntity> landmarks)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
            IndoorLocalizeEntity? localize,
            IndoorRouteEntity? route,
            int? mapId,
            List<IndoorPoiEntity> pois,
            List<IndoorLandmarkEntity> landmarks)?
        loaded,
    TResult Function(String message)? error,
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
    required TResult Function(IndoorArInitial value) initial,
    required TResult Function(IndoorArLoading value) loading,
    required TResult Function(IndoorArLoaded value) loaded,
    required TResult Function(IndoorArError value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(IndoorArInitial value)? initial,
    TResult? Function(IndoorArLoading value)? loading,
    TResult? Function(IndoorArLoaded value)? loaded,
    TResult? Function(IndoorArError value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(IndoorArInitial value)? initial,
    TResult Function(IndoorArLoading value)? loading,
    TResult Function(IndoorArLoaded value)? loaded,
    TResult Function(IndoorArError value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class IndoorArError implements IndoorArState {
  const factory IndoorArError({required final String message}) =
      _$IndoorArErrorImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$IndoorArErrorImplCopyWith<_$IndoorArErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
