// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'failures.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$Failure {
  String get message => throw _privateConstructorUsedError;
  String? get code => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message, String? code) network,
    required TResult Function(String message, String? code) unauthorized,
    required TResult Function(String message, String? code) forbidden,
    required TResult Function(String message, String? code) notFound,
    required TResult Function(
            String message, String? code, Map<String, dynamic>? data)
        validation,
    required TResult Function(String message, String? code) server,
    required TResult Function(String message, String? code) timeout,
    required TResult Function(String message, String? code) business,
    required TResult Function(String message, String? code) unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message, String? code)? network,
    TResult? Function(String message, String? code)? unauthorized,
    TResult? Function(String message, String? code)? forbidden,
    TResult? Function(String message, String? code)? notFound,
    TResult? Function(String message, String? code, Map<String, dynamic>? data)?
        validation,
    TResult? Function(String message, String? code)? server,
    TResult? Function(String message, String? code)? timeout,
    TResult? Function(String message, String? code)? business,
    TResult? Function(String message, String? code)? unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message, String? code)? network,
    TResult Function(String message, String? code)? unauthorized,
    TResult Function(String message, String? code)? forbidden,
    TResult Function(String message, String? code)? notFound,
    TResult Function(String message, String? code, Map<String, dynamic>? data)?
        validation,
    TResult Function(String message, String? code)? server,
    TResult Function(String message, String? code)? timeout,
    TResult Function(String message, String? code)? business,
    TResult Function(String message, String? code)? unknown,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NetworkFailure value) network,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(ForbiddenFailure value) forbidden,
    required TResult Function(NotFoundFailure value) notFound,
    required TResult Function(ValidationFailure value) validation,
    required TResult Function(ServerFailure value) server,
    required TResult Function(TimeoutFailure value) timeout,
    required TResult Function(BusinessFailure value) business,
    required TResult Function(UnknownFailure value) unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NetworkFailure value)? network,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(ForbiddenFailure value)? forbidden,
    TResult? Function(NotFoundFailure value)? notFound,
    TResult? Function(ValidationFailure value)? validation,
    TResult? Function(ServerFailure value)? server,
    TResult? Function(TimeoutFailure value)? timeout,
    TResult? Function(BusinessFailure value)? business,
    TResult? Function(UnknownFailure value)? unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NetworkFailure value)? network,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(ForbiddenFailure value)? forbidden,
    TResult Function(NotFoundFailure value)? notFound,
    TResult Function(ValidationFailure value)? validation,
    TResult Function(ServerFailure value)? server,
    TResult Function(TimeoutFailure value)? timeout,
    TResult Function(BusinessFailure value)? business,
    TResult Function(UnknownFailure value)? unknown,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $FailureCopyWith<Failure> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FailureCopyWith<$Res> {
  factory $FailureCopyWith(Failure value, $Res Function(Failure) then) =
      _$FailureCopyWithImpl<$Res, Failure>;
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class _$FailureCopyWithImpl<$Res, $Val extends Failure>
    implements $FailureCopyWith<$Res> {
  _$FailureCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? code = freezed,
  }) {
    return _then(_value.copyWith(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NetworkFailureImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$NetworkFailureImplCopyWith(_$NetworkFailureImpl value,
          $Res Function(_$NetworkFailureImpl) then) =
      __$$NetworkFailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class __$$NetworkFailureImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$NetworkFailureImpl>
    implements _$$NetworkFailureImplCopyWith<$Res> {
  __$$NetworkFailureImplCopyWithImpl(
      _$NetworkFailureImpl _value, $Res Function(_$NetworkFailureImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? code = freezed,
  }) {
    return _then(_$NetworkFailureImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$NetworkFailureImpl implements NetworkFailure {
  const _$NetworkFailureImpl({required this.message, this.code});

  @override
  final String message;
  @override
  final String? code;

  @override
  String toString() {
    return 'Failure.network(message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NetworkFailureImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NetworkFailureImplCopyWith<_$NetworkFailureImpl> get copyWith =>
      __$$NetworkFailureImplCopyWithImpl<_$NetworkFailureImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message, String? code) network,
    required TResult Function(String message, String? code) unauthorized,
    required TResult Function(String message, String? code) forbidden,
    required TResult Function(String message, String? code) notFound,
    required TResult Function(
            String message, String? code, Map<String, dynamic>? data)
        validation,
    required TResult Function(String message, String? code) server,
    required TResult Function(String message, String? code) timeout,
    required TResult Function(String message, String? code) business,
    required TResult Function(String message, String? code) unknown,
  }) {
    return network(message, code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message, String? code)? network,
    TResult? Function(String message, String? code)? unauthorized,
    TResult? Function(String message, String? code)? forbidden,
    TResult? Function(String message, String? code)? notFound,
    TResult? Function(String message, String? code, Map<String, dynamic>? data)?
        validation,
    TResult? Function(String message, String? code)? server,
    TResult? Function(String message, String? code)? timeout,
    TResult? Function(String message, String? code)? business,
    TResult? Function(String message, String? code)? unknown,
  }) {
    return network?.call(message, code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message, String? code)? network,
    TResult Function(String message, String? code)? unauthorized,
    TResult Function(String message, String? code)? forbidden,
    TResult Function(String message, String? code)? notFound,
    TResult Function(String message, String? code, Map<String, dynamic>? data)?
        validation,
    TResult Function(String message, String? code)? server,
    TResult Function(String message, String? code)? timeout,
    TResult Function(String message, String? code)? business,
    TResult Function(String message, String? code)? unknown,
    required TResult orElse(),
  }) {
    if (network != null) {
      return network(message, code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NetworkFailure value) network,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(ForbiddenFailure value) forbidden,
    required TResult Function(NotFoundFailure value) notFound,
    required TResult Function(ValidationFailure value) validation,
    required TResult Function(ServerFailure value) server,
    required TResult Function(TimeoutFailure value) timeout,
    required TResult Function(BusinessFailure value) business,
    required TResult Function(UnknownFailure value) unknown,
  }) {
    return network(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NetworkFailure value)? network,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(ForbiddenFailure value)? forbidden,
    TResult? Function(NotFoundFailure value)? notFound,
    TResult? Function(ValidationFailure value)? validation,
    TResult? Function(ServerFailure value)? server,
    TResult? Function(TimeoutFailure value)? timeout,
    TResult? Function(BusinessFailure value)? business,
    TResult? Function(UnknownFailure value)? unknown,
  }) {
    return network?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NetworkFailure value)? network,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(ForbiddenFailure value)? forbidden,
    TResult Function(NotFoundFailure value)? notFound,
    TResult Function(ValidationFailure value)? validation,
    TResult Function(ServerFailure value)? server,
    TResult Function(TimeoutFailure value)? timeout,
    TResult Function(BusinessFailure value)? business,
    TResult Function(UnknownFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (network != null) {
      return network(this);
    }
    return orElse();
  }
}

abstract class NetworkFailure implements Failure {
  const factory NetworkFailure(
      {required final String message,
      final String? code}) = _$NetworkFailureImpl;

  @override
  String get message;
  @override
  String? get code;
  @override
  @JsonKey(ignore: true)
  _$$NetworkFailureImplCopyWith<_$NetworkFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnauthorizedFailureImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$UnauthorizedFailureImplCopyWith(_$UnauthorizedFailureImpl value,
          $Res Function(_$UnauthorizedFailureImpl) then) =
      __$$UnauthorizedFailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class __$$UnauthorizedFailureImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$UnauthorizedFailureImpl>
    implements _$$UnauthorizedFailureImplCopyWith<$Res> {
  __$$UnauthorizedFailureImplCopyWithImpl(_$UnauthorizedFailureImpl _value,
      $Res Function(_$UnauthorizedFailureImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? code = freezed,
  }) {
    return _then(_$UnauthorizedFailureImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$UnauthorizedFailureImpl implements UnauthorizedFailure {
  const _$UnauthorizedFailureImpl({required this.message, this.code});

  @override
  final String message;
  @override
  final String? code;

  @override
  String toString() {
    return 'Failure.unauthorized(message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnauthorizedFailureImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UnauthorizedFailureImplCopyWith<_$UnauthorizedFailureImpl> get copyWith =>
      __$$UnauthorizedFailureImplCopyWithImpl<_$UnauthorizedFailureImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message, String? code) network,
    required TResult Function(String message, String? code) unauthorized,
    required TResult Function(String message, String? code) forbidden,
    required TResult Function(String message, String? code) notFound,
    required TResult Function(
            String message, String? code, Map<String, dynamic>? data)
        validation,
    required TResult Function(String message, String? code) server,
    required TResult Function(String message, String? code) timeout,
    required TResult Function(String message, String? code) business,
    required TResult Function(String message, String? code) unknown,
  }) {
    return unauthorized(message, code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message, String? code)? network,
    TResult? Function(String message, String? code)? unauthorized,
    TResult? Function(String message, String? code)? forbidden,
    TResult? Function(String message, String? code)? notFound,
    TResult? Function(String message, String? code, Map<String, dynamic>? data)?
        validation,
    TResult? Function(String message, String? code)? server,
    TResult? Function(String message, String? code)? timeout,
    TResult? Function(String message, String? code)? business,
    TResult? Function(String message, String? code)? unknown,
  }) {
    return unauthorized?.call(message, code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message, String? code)? network,
    TResult Function(String message, String? code)? unauthorized,
    TResult Function(String message, String? code)? forbidden,
    TResult Function(String message, String? code)? notFound,
    TResult Function(String message, String? code, Map<String, dynamic>? data)?
        validation,
    TResult Function(String message, String? code)? server,
    TResult Function(String message, String? code)? timeout,
    TResult Function(String message, String? code)? business,
    TResult Function(String message, String? code)? unknown,
    required TResult orElse(),
  }) {
    if (unauthorized != null) {
      return unauthorized(message, code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NetworkFailure value) network,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(ForbiddenFailure value) forbidden,
    required TResult Function(NotFoundFailure value) notFound,
    required TResult Function(ValidationFailure value) validation,
    required TResult Function(ServerFailure value) server,
    required TResult Function(TimeoutFailure value) timeout,
    required TResult Function(BusinessFailure value) business,
    required TResult Function(UnknownFailure value) unknown,
  }) {
    return unauthorized(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NetworkFailure value)? network,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(ForbiddenFailure value)? forbidden,
    TResult? Function(NotFoundFailure value)? notFound,
    TResult? Function(ValidationFailure value)? validation,
    TResult? Function(ServerFailure value)? server,
    TResult? Function(TimeoutFailure value)? timeout,
    TResult? Function(BusinessFailure value)? business,
    TResult? Function(UnknownFailure value)? unknown,
  }) {
    return unauthorized?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NetworkFailure value)? network,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(ForbiddenFailure value)? forbidden,
    TResult Function(NotFoundFailure value)? notFound,
    TResult Function(ValidationFailure value)? validation,
    TResult Function(ServerFailure value)? server,
    TResult Function(TimeoutFailure value)? timeout,
    TResult Function(BusinessFailure value)? business,
    TResult Function(UnknownFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (unauthorized != null) {
      return unauthorized(this);
    }
    return orElse();
  }
}

abstract class UnauthorizedFailure implements Failure {
  const factory UnauthorizedFailure(
      {required final String message,
      final String? code}) = _$UnauthorizedFailureImpl;

  @override
  String get message;
  @override
  String? get code;
  @override
  @JsonKey(ignore: true)
  _$$UnauthorizedFailureImplCopyWith<_$UnauthorizedFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ForbiddenFailureImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$ForbiddenFailureImplCopyWith(_$ForbiddenFailureImpl value,
          $Res Function(_$ForbiddenFailureImpl) then) =
      __$$ForbiddenFailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class __$$ForbiddenFailureImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$ForbiddenFailureImpl>
    implements _$$ForbiddenFailureImplCopyWith<$Res> {
  __$$ForbiddenFailureImplCopyWithImpl(_$ForbiddenFailureImpl _value,
      $Res Function(_$ForbiddenFailureImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? code = freezed,
  }) {
    return _then(_$ForbiddenFailureImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$ForbiddenFailureImpl implements ForbiddenFailure {
  const _$ForbiddenFailureImpl({required this.message, this.code});

  @override
  final String message;
  @override
  final String? code;

  @override
  String toString() {
    return 'Failure.forbidden(message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ForbiddenFailureImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ForbiddenFailureImplCopyWith<_$ForbiddenFailureImpl> get copyWith =>
      __$$ForbiddenFailureImplCopyWithImpl<_$ForbiddenFailureImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message, String? code) network,
    required TResult Function(String message, String? code) unauthorized,
    required TResult Function(String message, String? code) forbidden,
    required TResult Function(String message, String? code) notFound,
    required TResult Function(
            String message, String? code, Map<String, dynamic>? data)
        validation,
    required TResult Function(String message, String? code) server,
    required TResult Function(String message, String? code) timeout,
    required TResult Function(String message, String? code) business,
    required TResult Function(String message, String? code) unknown,
  }) {
    return forbidden(message, code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message, String? code)? network,
    TResult? Function(String message, String? code)? unauthorized,
    TResult? Function(String message, String? code)? forbidden,
    TResult? Function(String message, String? code)? notFound,
    TResult? Function(String message, String? code, Map<String, dynamic>? data)?
        validation,
    TResult? Function(String message, String? code)? server,
    TResult? Function(String message, String? code)? timeout,
    TResult? Function(String message, String? code)? business,
    TResult? Function(String message, String? code)? unknown,
  }) {
    return forbidden?.call(message, code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message, String? code)? network,
    TResult Function(String message, String? code)? unauthorized,
    TResult Function(String message, String? code)? forbidden,
    TResult Function(String message, String? code)? notFound,
    TResult Function(String message, String? code, Map<String, dynamic>? data)?
        validation,
    TResult Function(String message, String? code)? server,
    TResult Function(String message, String? code)? timeout,
    TResult Function(String message, String? code)? business,
    TResult Function(String message, String? code)? unknown,
    required TResult orElse(),
  }) {
    if (forbidden != null) {
      return forbidden(message, code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NetworkFailure value) network,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(ForbiddenFailure value) forbidden,
    required TResult Function(NotFoundFailure value) notFound,
    required TResult Function(ValidationFailure value) validation,
    required TResult Function(ServerFailure value) server,
    required TResult Function(TimeoutFailure value) timeout,
    required TResult Function(BusinessFailure value) business,
    required TResult Function(UnknownFailure value) unknown,
  }) {
    return forbidden(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NetworkFailure value)? network,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(ForbiddenFailure value)? forbidden,
    TResult? Function(NotFoundFailure value)? notFound,
    TResult? Function(ValidationFailure value)? validation,
    TResult? Function(ServerFailure value)? server,
    TResult? Function(TimeoutFailure value)? timeout,
    TResult? Function(BusinessFailure value)? business,
    TResult? Function(UnknownFailure value)? unknown,
  }) {
    return forbidden?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NetworkFailure value)? network,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(ForbiddenFailure value)? forbidden,
    TResult Function(NotFoundFailure value)? notFound,
    TResult Function(ValidationFailure value)? validation,
    TResult Function(ServerFailure value)? server,
    TResult Function(TimeoutFailure value)? timeout,
    TResult Function(BusinessFailure value)? business,
    TResult Function(UnknownFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (forbidden != null) {
      return forbidden(this);
    }
    return orElse();
  }
}

abstract class ForbiddenFailure implements Failure {
  const factory ForbiddenFailure(
      {required final String message,
      final String? code}) = _$ForbiddenFailureImpl;

  @override
  String get message;
  @override
  String? get code;
  @override
  @JsonKey(ignore: true)
  _$$ForbiddenFailureImplCopyWith<_$ForbiddenFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$NotFoundFailureImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$NotFoundFailureImplCopyWith(_$NotFoundFailureImpl value,
          $Res Function(_$NotFoundFailureImpl) then) =
      __$$NotFoundFailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class __$$NotFoundFailureImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$NotFoundFailureImpl>
    implements _$$NotFoundFailureImplCopyWith<$Res> {
  __$$NotFoundFailureImplCopyWithImpl(
      _$NotFoundFailureImpl _value, $Res Function(_$NotFoundFailureImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? code = freezed,
  }) {
    return _then(_$NotFoundFailureImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$NotFoundFailureImpl implements NotFoundFailure {
  const _$NotFoundFailureImpl({required this.message, this.code});

  @override
  final String message;
  @override
  final String? code;

  @override
  String toString() {
    return 'Failure.notFound(message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotFoundFailureImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NotFoundFailureImplCopyWith<_$NotFoundFailureImpl> get copyWith =>
      __$$NotFoundFailureImplCopyWithImpl<_$NotFoundFailureImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message, String? code) network,
    required TResult Function(String message, String? code) unauthorized,
    required TResult Function(String message, String? code) forbidden,
    required TResult Function(String message, String? code) notFound,
    required TResult Function(
            String message, String? code, Map<String, dynamic>? data)
        validation,
    required TResult Function(String message, String? code) server,
    required TResult Function(String message, String? code) timeout,
    required TResult Function(String message, String? code) business,
    required TResult Function(String message, String? code) unknown,
  }) {
    return notFound(message, code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message, String? code)? network,
    TResult? Function(String message, String? code)? unauthorized,
    TResult? Function(String message, String? code)? forbidden,
    TResult? Function(String message, String? code)? notFound,
    TResult? Function(String message, String? code, Map<String, dynamic>? data)?
        validation,
    TResult? Function(String message, String? code)? server,
    TResult? Function(String message, String? code)? timeout,
    TResult? Function(String message, String? code)? business,
    TResult? Function(String message, String? code)? unknown,
  }) {
    return notFound?.call(message, code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message, String? code)? network,
    TResult Function(String message, String? code)? unauthorized,
    TResult Function(String message, String? code)? forbidden,
    TResult Function(String message, String? code)? notFound,
    TResult Function(String message, String? code, Map<String, dynamic>? data)?
        validation,
    TResult Function(String message, String? code)? server,
    TResult Function(String message, String? code)? timeout,
    TResult Function(String message, String? code)? business,
    TResult Function(String message, String? code)? unknown,
    required TResult orElse(),
  }) {
    if (notFound != null) {
      return notFound(message, code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NetworkFailure value) network,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(ForbiddenFailure value) forbidden,
    required TResult Function(NotFoundFailure value) notFound,
    required TResult Function(ValidationFailure value) validation,
    required TResult Function(ServerFailure value) server,
    required TResult Function(TimeoutFailure value) timeout,
    required TResult Function(BusinessFailure value) business,
    required TResult Function(UnknownFailure value) unknown,
  }) {
    return notFound(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NetworkFailure value)? network,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(ForbiddenFailure value)? forbidden,
    TResult? Function(NotFoundFailure value)? notFound,
    TResult? Function(ValidationFailure value)? validation,
    TResult? Function(ServerFailure value)? server,
    TResult? Function(TimeoutFailure value)? timeout,
    TResult? Function(BusinessFailure value)? business,
    TResult? Function(UnknownFailure value)? unknown,
  }) {
    return notFound?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NetworkFailure value)? network,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(ForbiddenFailure value)? forbidden,
    TResult Function(NotFoundFailure value)? notFound,
    TResult Function(ValidationFailure value)? validation,
    TResult Function(ServerFailure value)? server,
    TResult Function(TimeoutFailure value)? timeout,
    TResult Function(BusinessFailure value)? business,
    TResult Function(UnknownFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (notFound != null) {
      return notFound(this);
    }
    return orElse();
  }
}

abstract class NotFoundFailure implements Failure {
  const factory NotFoundFailure(
      {required final String message,
      final String? code}) = _$NotFoundFailureImpl;

  @override
  String get message;
  @override
  String? get code;
  @override
  @JsonKey(ignore: true)
  _$$NotFoundFailureImplCopyWith<_$NotFoundFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ValidationFailureImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$ValidationFailureImplCopyWith(_$ValidationFailureImpl value,
          $Res Function(_$ValidationFailureImpl) then) =
      __$$ValidationFailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, String? code, Map<String, dynamic>? data});
}

/// @nodoc
class __$$ValidationFailureImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$ValidationFailureImpl>
    implements _$$ValidationFailureImplCopyWith<$Res> {
  __$$ValidationFailureImplCopyWithImpl(_$ValidationFailureImpl _value,
      $Res Function(_$ValidationFailureImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? code = freezed,
    Object? data = freezed,
  }) {
    return _then(_$ValidationFailureImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc

class _$ValidationFailureImpl implements ValidationFailure {
  const _$ValidationFailureImpl(
      {required this.message, this.code, final Map<String, dynamic>? data})
      : _data = data;

  @override
  final String message;
  @override
  final String? code;
  final Map<String, dynamic>? _data;
  @override
  Map<String, dynamic>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'Failure.validation(message: $message, code: $code, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ValidationFailureImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, message, code, const DeepCollectionEquality().hash(_data));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ValidationFailureImplCopyWith<_$ValidationFailureImpl> get copyWith =>
      __$$ValidationFailureImplCopyWithImpl<_$ValidationFailureImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message, String? code) network,
    required TResult Function(String message, String? code) unauthorized,
    required TResult Function(String message, String? code) forbidden,
    required TResult Function(String message, String? code) notFound,
    required TResult Function(
            String message, String? code, Map<String, dynamic>? data)
        validation,
    required TResult Function(String message, String? code) server,
    required TResult Function(String message, String? code) timeout,
    required TResult Function(String message, String? code) business,
    required TResult Function(String message, String? code) unknown,
  }) {
    return validation(message, code, data);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message, String? code)? network,
    TResult? Function(String message, String? code)? unauthorized,
    TResult? Function(String message, String? code)? forbidden,
    TResult? Function(String message, String? code)? notFound,
    TResult? Function(String message, String? code, Map<String, dynamic>? data)?
        validation,
    TResult? Function(String message, String? code)? server,
    TResult? Function(String message, String? code)? timeout,
    TResult? Function(String message, String? code)? business,
    TResult? Function(String message, String? code)? unknown,
  }) {
    return validation?.call(message, code, data);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message, String? code)? network,
    TResult Function(String message, String? code)? unauthorized,
    TResult Function(String message, String? code)? forbidden,
    TResult Function(String message, String? code)? notFound,
    TResult Function(String message, String? code, Map<String, dynamic>? data)?
        validation,
    TResult Function(String message, String? code)? server,
    TResult Function(String message, String? code)? timeout,
    TResult Function(String message, String? code)? business,
    TResult Function(String message, String? code)? unknown,
    required TResult orElse(),
  }) {
    if (validation != null) {
      return validation(message, code, data);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NetworkFailure value) network,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(ForbiddenFailure value) forbidden,
    required TResult Function(NotFoundFailure value) notFound,
    required TResult Function(ValidationFailure value) validation,
    required TResult Function(ServerFailure value) server,
    required TResult Function(TimeoutFailure value) timeout,
    required TResult Function(BusinessFailure value) business,
    required TResult Function(UnknownFailure value) unknown,
  }) {
    return validation(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NetworkFailure value)? network,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(ForbiddenFailure value)? forbidden,
    TResult? Function(NotFoundFailure value)? notFound,
    TResult? Function(ValidationFailure value)? validation,
    TResult? Function(ServerFailure value)? server,
    TResult? Function(TimeoutFailure value)? timeout,
    TResult? Function(BusinessFailure value)? business,
    TResult? Function(UnknownFailure value)? unknown,
  }) {
    return validation?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NetworkFailure value)? network,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(ForbiddenFailure value)? forbidden,
    TResult Function(NotFoundFailure value)? notFound,
    TResult Function(ValidationFailure value)? validation,
    TResult Function(ServerFailure value)? server,
    TResult Function(TimeoutFailure value)? timeout,
    TResult Function(BusinessFailure value)? business,
    TResult Function(UnknownFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (validation != null) {
      return validation(this);
    }
    return orElse();
  }
}

abstract class ValidationFailure implements Failure {
  const factory ValidationFailure(
      {required final String message,
      final String? code,
      final Map<String, dynamic>? data}) = _$ValidationFailureImpl;

  @override
  String get message;
  @override
  String? get code;
  Map<String, dynamic>? get data;
  @override
  @JsonKey(ignore: true)
  _$$ValidationFailureImplCopyWith<_$ValidationFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ServerFailureImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$ServerFailureImplCopyWith(
          _$ServerFailureImpl value, $Res Function(_$ServerFailureImpl) then) =
      __$$ServerFailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class __$$ServerFailureImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$ServerFailureImpl>
    implements _$$ServerFailureImplCopyWith<$Res> {
  __$$ServerFailureImplCopyWithImpl(
      _$ServerFailureImpl _value, $Res Function(_$ServerFailureImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? code = freezed,
  }) {
    return _then(_$ServerFailureImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$ServerFailureImpl implements ServerFailure {
  const _$ServerFailureImpl({required this.message, this.code});

  @override
  final String message;
  @override
  final String? code;

  @override
  String toString() {
    return 'Failure.server(message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServerFailureImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ServerFailureImplCopyWith<_$ServerFailureImpl> get copyWith =>
      __$$ServerFailureImplCopyWithImpl<_$ServerFailureImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message, String? code) network,
    required TResult Function(String message, String? code) unauthorized,
    required TResult Function(String message, String? code) forbidden,
    required TResult Function(String message, String? code) notFound,
    required TResult Function(
            String message, String? code, Map<String, dynamic>? data)
        validation,
    required TResult Function(String message, String? code) server,
    required TResult Function(String message, String? code) timeout,
    required TResult Function(String message, String? code) business,
    required TResult Function(String message, String? code) unknown,
  }) {
    return server(message, code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message, String? code)? network,
    TResult? Function(String message, String? code)? unauthorized,
    TResult? Function(String message, String? code)? forbidden,
    TResult? Function(String message, String? code)? notFound,
    TResult? Function(String message, String? code, Map<String, dynamic>? data)?
        validation,
    TResult? Function(String message, String? code)? server,
    TResult? Function(String message, String? code)? timeout,
    TResult? Function(String message, String? code)? business,
    TResult? Function(String message, String? code)? unknown,
  }) {
    return server?.call(message, code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message, String? code)? network,
    TResult Function(String message, String? code)? unauthorized,
    TResult Function(String message, String? code)? forbidden,
    TResult Function(String message, String? code)? notFound,
    TResult Function(String message, String? code, Map<String, dynamic>? data)?
        validation,
    TResult Function(String message, String? code)? server,
    TResult Function(String message, String? code)? timeout,
    TResult Function(String message, String? code)? business,
    TResult Function(String message, String? code)? unknown,
    required TResult orElse(),
  }) {
    if (server != null) {
      return server(message, code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NetworkFailure value) network,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(ForbiddenFailure value) forbidden,
    required TResult Function(NotFoundFailure value) notFound,
    required TResult Function(ValidationFailure value) validation,
    required TResult Function(ServerFailure value) server,
    required TResult Function(TimeoutFailure value) timeout,
    required TResult Function(BusinessFailure value) business,
    required TResult Function(UnknownFailure value) unknown,
  }) {
    return server(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NetworkFailure value)? network,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(ForbiddenFailure value)? forbidden,
    TResult? Function(NotFoundFailure value)? notFound,
    TResult? Function(ValidationFailure value)? validation,
    TResult? Function(ServerFailure value)? server,
    TResult? Function(TimeoutFailure value)? timeout,
    TResult? Function(BusinessFailure value)? business,
    TResult? Function(UnknownFailure value)? unknown,
  }) {
    return server?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NetworkFailure value)? network,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(ForbiddenFailure value)? forbidden,
    TResult Function(NotFoundFailure value)? notFound,
    TResult Function(ValidationFailure value)? validation,
    TResult Function(ServerFailure value)? server,
    TResult Function(TimeoutFailure value)? timeout,
    TResult Function(BusinessFailure value)? business,
    TResult Function(UnknownFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (server != null) {
      return server(this);
    }
    return orElse();
  }
}

abstract class ServerFailure implements Failure {
  const factory ServerFailure(
      {required final String message,
      final String? code}) = _$ServerFailureImpl;

  @override
  String get message;
  @override
  String? get code;
  @override
  @JsonKey(ignore: true)
  _$$ServerFailureImplCopyWith<_$ServerFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$TimeoutFailureImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$TimeoutFailureImplCopyWith(_$TimeoutFailureImpl value,
          $Res Function(_$TimeoutFailureImpl) then) =
      __$$TimeoutFailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class __$$TimeoutFailureImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$TimeoutFailureImpl>
    implements _$$TimeoutFailureImplCopyWith<$Res> {
  __$$TimeoutFailureImplCopyWithImpl(
      _$TimeoutFailureImpl _value, $Res Function(_$TimeoutFailureImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? code = freezed,
  }) {
    return _then(_$TimeoutFailureImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$TimeoutFailureImpl implements TimeoutFailure {
  const _$TimeoutFailureImpl({required this.message, this.code});

  @override
  final String message;
  @override
  final String? code;

  @override
  String toString() {
    return 'Failure.timeout(message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TimeoutFailureImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TimeoutFailureImplCopyWith<_$TimeoutFailureImpl> get copyWith =>
      __$$TimeoutFailureImplCopyWithImpl<_$TimeoutFailureImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message, String? code) network,
    required TResult Function(String message, String? code) unauthorized,
    required TResult Function(String message, String? code) forbidden,
    required TResult Function(String message, String? code) notFound,
    required TResult Function(
            String message, String? code, Map<String, dynamic>? data)
        validation,
    required TResult Function(String message, String? code) server,
    required TResult Function(String message, String? code) timeout,
    required TResult Function(String message, String? code) business,
    required TResult Function(String message, String? code) unknown,
  }) {
    return timeout(message, code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message, String? code)? network,
    TResult? Function(String message, String? code)? unauthorized,
    TResult? Function(String message, String? code)? forbidden,
    TResult? Function(String message, String? code)? notFound,
    TResult? Function(String message, String? code, Map<String, dynamic>? data)?
        validation,
    TResult? Function(String message, String? code)? server,
    TResult? Function(String message, String? code)? timeout,
    TResult? Function(String message, String? code)? business,
    TResult? Function(String message, String? code)? unknown,
  }) {
    return timeout?.call(message, code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message, String? code)? network,
    TResult Function(String message, String? code)? unauthorized,
    TResult Function(String message, String? code)? forbidden,
    TResult Function(String message, String? code)? notFound,
    TResult Function(String message, String? code, Map<String, dynamic>? data)?
        validation,
    TResult Function(String message, String? code)? server,
    TResult Function(String message, String? code)? timeout,
    TResult Function(String message, String? code)? business,
    TResult Function(String message, String? code)? unknown,
    required TResult orElse(),
  }) {
    if (timeout != null) {
      return timeout(message, code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NetworkFailure value) network,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(ForbiddenFailure value) forbidden,
    required TResult Function(NotFoundFailure value) notFound,
    required TResult Function(ValidationFailure value) validation,
    required TResult Function(ServerFailure value) server,
    required TResult Function(TimeoutFailure value) timeout,
    required TResult Function(BusinessFailure value) business,
    required TResult Function(UnknownFailure value) unknown,
  }) {
    return timeout(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NetworkFailure value)? network,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(ForbiddenFailure value)? forbidden,
    TResult? Function(NotFoundFailure value)? notFound,
    TResult? Function(ValidationFailure value)? validation,
    TResult? Function(ServerFailure value)? server,
    TResult? Function(TimeoutFailure value)? timeout,
    TResult? Function(BusinessFailure value)? business,
    TResult? Function(UnknownFailure value)? unknown,
  }) {
    return timeout?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NetworkFailure value)? network,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(ForbiddenFailure value)? forbidden,
    TResult Function(NotFoundFailure value)? notFound,
    TResult Function(ValidationFailure value)? validation,
    TResult Function(ServerFailure value)? server,
    TResult Function(TimeoutFailure value)? timeout,
    TResult Function(BusinessFailure value)? business,
    TResult Function(UnknownFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (timeout != null) {
      return timeout(this);
    }
    return orElse();
  }
}

abstract class TimeoutFailure implements Failure {
  const factory TimeoutFailure(
      {required final String message,
      final String? code}) = _$TimeoutFailureImpl;

  @override
  String get message;
  @override
  String? get code;
  @override
  @JsonKey(ignore: true)
  _$$TimeoutFailureImplCopyWith<_$TimeoutFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$BusinessFailureImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$BusinessFailureImplCopyWith(_$BusinessFailureImpl value,
          $Res Function(_$BusinessFailureImpl) then) =
      __$$BusinessFailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class __$$BusinessFailureImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$BusinessFailureImpl>
    implements _$$BusinessFailureImplCopyWith<$Res> {
  __$$BusinessFailureImplCopyWithImpl(
      _$BusinessFailureImpl _value, $Res Function(_$BusinessFailureImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? code = freezed,
  }) {
    return _then(_$BusinessFailureImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$BusinessFailureImpl implements BusinessFailure {
  const _$BusinessFailureImpl({required this.message, this.code});

  @override
  final String message;
  @override
  final String? code;

  @override
  String toString() {
    return 'Failure.business(message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BusinessFailureImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BusinessFailureImplCopyWith<_$BusinessFailureImpl> get copyWith =>
      __$$BusinessFailureImplCopyWithImpl<_$BusinessFailureImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message, String? code) network,
    required TResult Function(String message, String? code) unauthorized,
    required TResult Function(String message, String? code) forbidden,
    required TResult Function(String message, String? code) notFound,
    required TResult Function(
            String message, String? code, Map<String, dynamic>? data)
        validation,
    required TResult Function(String message, String? code) server,
    required TResult Function(String message, String? code) timeout,
    required TResult Function(String message, String? code) business,
    required TResult Function(String message, String? code) unknown,
  }) {
    return business(message, code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message, String? code)? network,
    TResult? Function(String message, String? code)? unauthorized,
    TResult? Function(String message, String? code)? forbidden,
    TResult? Function(String message, String? code)? notFound,
    TResult? Function(String message, String? code, Map<String, dynamic>? data)?
        validation,
    TResult? Function(String message, String? code)? server,
    TResult? Function(String message, String? code)? timeout,
    TResult? Function(String message, String? code)? business,
    TResult? Function(String message, String? code)? unknown,
  }) {
    return business?.call(message, code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message, String? code)? network,
    TResult Function(String message, String? code)? unauthorized,
    TResult Function(String message, String? code)? forbidden,
    TResult Function(String message, String? code)? notFound,
    TResult Function(String message, String? code, Map<String, dynamic>? data)?
        validation,
    TResult Function(String message, String? code)? server,
    TResult Function(String message, String? code)? timeout,
    TResult Function(String message, String? code)? business,
    TResult Function(String message, String? code)? unknown,
    required TResult orElse(),
  }) {
    if (business != null) {
      return business(message, code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NetworkFailure value) network,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(ForbiddenFailure value) forbidden,
    required TResult Function(NotFoundFailure value) notFound,
    required TResult Function(ValidationFailure value) validation,
    required TResult Function(ServerFailure value) server,
    required TResult Function(TimeoutFailure value) timeout,
    required TResult Function(BusinessFailure value) business,
    required TResult Function(UnknownFailure value) unknown,
  }) {
    return business(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NetworkFailure value)? network,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(ForbiddenFailure value)? forbidden,
    TResult? Function(NotFoundFailure value)? notFound,
    TResult? Function(ValidationFailure value)? validation,
    TResult? Function(ServerFailure value)? server,
    TResult? Function(TimeoutFailure value)? timeout,
    TResult? Function(BusinessFailure value)? business,
    TResult? Function(UnknownFailure value)? unknown,
  }) {
    return business?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NetworkFailure value)? network,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(ForbiddenFailure value)? forbidden,
    TResult Function(NotFoundFailure value)? notFound,
    TResult Function(ValidationFailure value)? validation,
    TResult Function(ServerFailure value)? server,
    TResult Function(TimeoutFailure value)? timeout,
    TResult Function(BusinessFailure value)? business,
    TResult Function(UnknownFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (business != null) {
      return business(this);
    }
    return orElse();
  }
}

abstract class BusinessFailure implements Failure {
  const factory BusinessFailure(
      {required final String message,
      final String? code}) = _$BusinessFailureImpl;

  @override
  String get message;
  @override
  String? get code;
  @override
  @JsonKey(ignore: true)
  _$$BusinessFailureImplCopyWith<_$BusinessFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UnknownFailureImplCopyWith<$Res>
    implements $FailureCopyWith<$Res> {
  factory _$$UnknownFailureImplCopyWith(_$UnknownFailureImpl value,
          $Res Function(_$UnknownFailureImpl) then) =
      __$$UnknownFailureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String message, String? code});
}

/// @nodoc
class __$$UnknownFailureImplCopyWithImpl<$Res>
    extends _$FailureCopyWithImpl<$Res, _$UnknownFailureImpl>
    implements _$$UnknownFailureImplCopyWith<$Res> {
  __$$UnknownFailureImplCopyWithImpl(
      _$UnknownFailureImpl _value, $Res Function(_$UnknownFailureImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
    Object? code = freezed,
  }) {
    return _then(_$UnknownFailureImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$UnknownFailureImpl implements UnknownFailure {
  const _$UnknownFailureImpl({required this.message, this.code});

  @override
  final String message;
  @override
  final String? code;

  @override
  String toString() {
    return 'Failure.unknown(message: $message, code: $code)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnknownFailureImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message, code);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UnknownFailureImplCopyWith<_$UnknownFailureImpl> get copyWith =>
      __$$UnknownFailureImplCopyWithImpl<_$UnknownFailureImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message, String? code) network,
    required TResult Function(String message, String? code) unauthorized,
    required TResult Function(String message, String? code) forbidden,
    required TResult Function(String message, String? code) notFound,
    required TResult Function(
            String message, String? code, Map<String, dynamic>? data)
        validation,
    required TResult Function(String message, String? code) server,
    required TResult Function(String message, String? code) timeout,
    required TResult Function(String message, String? code) business,
    required TResult Function(String message, String? code) unknown,
  }) {
    return unknown(message, code);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message, String? code)? network,
    TResult? Function(String message, String? code)? unauthorized,
    TResult? Function(String message, String? code)? forbidden,
    TResult? Function(String message, String? code)? notFound,
    TResult? Function(String message, String? code, Map<String, dynamic>? data)?
        validation,
    TResult? Function(String message, String? code)? server,
    TResult? Function(String message, String? code)? timeout,
    TResult? Function(String message, String? code)? business,
    TResult? Function(String message, String? code)? unknown,
  }) {
    return unknown?.call(message, code);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message, String? code)? network,
    TResult Function(String message, String? code)? unauthorized,
    TResult Function(String message, String? code)? forbidden,
    TResult Function(String message, String? code)? notFound,
    TResult Function(String message, String? code, Map<String, dynamic>? data)?
        validation,
    TResult Function(String message, String? code)? server,
    TResult Function(String message, String? code)? timeout,
    TResult Function(String message, String? code)? business,
    TResult Function(String message, String? code)? unknown,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown(message, code);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(NetworkFailure value) network,
    required TResult Function(UnauthorizedFailure value) unauthorized,
    required TResult Function(ForbiddenFailure value) forbidden,
    required TResult Function(NotFoundFailure value) notFound,
    required TResult Function(ValidationFailure value) validation,
    required TResult Function(ServerFailure value) server,
    required TResult Function(TimeoutFailure value) timeout,
    required TResult Function(BusinessFailure value) business,
    required TResult Function(UnknownFailure value) unknown,
  }) {
    return unknown(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(NetworkFailure value)? network,
    TResult? Function(UnauthorizedFailure value)? unauthorized,
    TResult? Function(ForbiddenFailure value)? forbidden,
    TResult? Function(NotFoundFailure value)? notFound,
    TResult? Function(ValidationFailure value)? validation,
    TResult? Function(ServerFailure value)? server,
    TResult? Function(TimeoutFailure value)? timeout,
    TResult? Function(BusinessFailure value)? business,
    TResult? Function(UnknownFailure value)? unknown,
  }) {
    return unknown?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(NetworkFailure value)? network,
    TResult Function(UnauthorizedFailure value)? unauthorized,
    TResult Function(ForbiddenFailure value)? forbidden,
    TResult Function(NotFoundFailure value)? notFound,
    TResult Function(ValidationFailure value)? validation,
    TResult Function(ServerFailure value)? server,
    TResult Function(TimeoutFailure value)? timeout,
    TResult Function(BusinessFailure value)? business,
    TResult Function(UnknownFailure value)? unknown,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown(this);
    }
    return orElse();
  }
}

abstract class UnknownFailure implements Failure {
  const factory UnknownFailure(
      {required final String message,
      final String? code}) = _$UnknownFailureImpl;

  @override
  String get message;
  @override
  String? get code;
  @override
  @JsonKey(ignore: true)
  _$$UnknownFailureImplCopyWith<_$UnknownFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
