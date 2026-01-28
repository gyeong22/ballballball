// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'companion_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CompanionResponseDto _$CompanionResponseDtoFromJson(Map<String, dynamic> json) {
  return _CompanionResponseDto.fromJson(json);
}

/// @nodoc
mixin _$CompanionResponseDto {
  List<CompanionDto> get companions => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get totalPages => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CompanionResponseDtoCopyWith<CompanionResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompanionResponseDtoCopyWith<$Res> {
  factory $CompanionResponseDtoCopyWith(CompanionResponseDto value,
          $Res Function(CompanionResponseDto) then) =
      _$CompanionResponseDtoCopyWithImpl<$Res, CompanionResponseDto>;
  @useResult
  $Res call({List<CompanionDto> companions, int page, int totalPages});
}

/// @nodoc
class _$CompanionResponseDtoCopyWithImpl<$Res,
        $Val extends CompanionResponseDto>
    implements $CompanionResponseDtoCopyWith<$Res> {
  _$CompanionResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? companions = null,
    Object? page = null,
    Object? totalPages = null,
  }) {
    return _then(_value.copyWith(
      companions: null == companions
          ? _value.companions
          : companions // ignore: cast_nullable_to_non_nullable
              as List<CompanionDto>,
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      totalPages: null == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CompanionResponseDtoImplCopyWith<$Res>
    implements $CompanionResponseDtoCopyWith<$Res> {
  factory _$$CompanionResponseDtoImplCopyWith(_$CompanionResponseDtoImpl value,
          $Res Function(_$CompanionResponseDtoImpl) then) =
      __$$CompanionResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<CompanionDto> companions, int page, int totalPages});
}

/// @nodoc
class __$$CompanionResponseDtoImplCopyWithImpl<$Res>
    extends _$CompanionResponseDtoCopyWithImpl<$Res, _$CompanionResponseDtoImpl>
    implements _$$CompanionResponseDtoImplCopyWith<$Res> {
  __$$CompanionResponseDtoImplCopyWithImpl(_$CompanionResponseDtoImpl _value,
      $Res Function(_$CompanionResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? companions = null,
    Object? page = null,
    Object? totalPages = null,
  }) {
    return _then(_$CompanionResponseDtoImpl(
      companions: null == companions
          ? _value._companions
          : companions // ignore: cast_nullable_to_non_nullable
              as List<CompanionDto>,
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      totalPages: null == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CompanionResponseDtoImpl implements _CompanionResponseDto {
  const _$CompanionResponseDtoImpl(
      {required final List<CompanionDto> companions,
      required this.page,
      required this.totalPages})
      : _companions = companions;

  factory _$CompanionResponseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CompanionResponseDtoImplFromJson(json);

  final List<CompanionDto> _companions;
  @override
  List<CompanionDto> get companions {
    if (_companions is EqualUnmodifiableListView) return _companions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_companions);
  }

  @override
  final int page;
  @override
  final int totalPages;

  @override
  String toString() {
    return 'CompanionResponseDto(companions: $companions, page: $page, totalPages: $totalPages)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CompanionResponseDtoImpl &&
            const DeepCollectionEquality()
                .equals(other._companions, _companions) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.totalPages, totalPages) ||
                other.totalPages == totalPages));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_companions), page, totalPages);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CompanionResponseDtoImplCopyWith<_$CompanionResponseDtoImpl>
      get copyWith =>
          __$$CompanionResponseDtoImplCopyWithImpl<_$CompanionResponseDtoImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CompanionResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _CompanionResponseDto implements CompanionResponseDto {
  const factory _CompanionResponseDto(
      {required final List<CompanionDto> companions,
      required final int page,
      required final int totalPages}) = _$CompanionResponseDtoImpl;

  factory _CompanionResponseDto.fromJson(Map<String, dynamic> json) =
      _$CompanionResponseDtoImpl.fromJson;

  @override
  List<CompanionDto> get companions;
  @override
  int get page;
  @override
  int get totalPages;
  @override
  @JsonKey(ignore: true)
  _$$CompanionResponseDtoImplCopyWith<_$CompanionResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ApiResponseDto<T> _$ApiResponseDtoFromJson<T>(
    Map<String, dynamic> json, T Function(Object?) fromJsonT) {
  return _ApiResponseDto<T>.fromJson(json, fromJsonT);
}

/// @nodoc
mixin _$ApiResponseDto<T> {
  bool get success => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  T get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson(Object? Function(T) toJsonT) =>
      throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ApiResponseDtoCopyWith<T, ApiResponseDto<T>> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApiResponseDtoCopyWith<T, $Res> {
  factory $ApiResponseDtoCopyWith(
          ApiResponseDto<T> value, $Res Function(ApiResponseDto<T>) then) =
      _$ApiResponseDtoCopyWithImpl<T, $Res, ApiResponseDto<T>>;
  @useResult
  $Res call({bool success, String code, String? message, T data});
}

/// @nodoc
class _$ApiResponseDtoCopyWithImpl<T, $Res, $Val extends ApiResponseDto<T>>
    implements $ApiResponseDtoCopyWith<T, $Res> {
  _$ApiResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? code = null,
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(_value.copyWith(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as T,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ApiResponseDtoImplCopyWith<T, $Res>
    implements $ApiResponseDtoCopyWith<T, $Res> {
  factory _$$ApiResponseDtoImplCopyWith(_$ApiResponseDtoImpl<T> value,
          $Res Function(_$ApiResponseDtoImpl<T>) then) =
      __$$ApiResponseDtoImplCopyWithImpl<T, $Res>;
  @override
  @useResult
  $Res call({bool success, String code, String? message, T data});
}

/// @nodoc
class __$$ApiResponseDtoImplCopyWithImpl<T, $Res>
    extends _$ApiResponseDtoCopyWithImpl<T, $Res, _$ApiResponseDtoImpl<T>>
    implements _$$ApiResponseDtoImplCopyWith<T, $Res> {
  __$$ApiResponseDtoImplCopyWithImpl(_$ApiResponseDtoImpl<T> _value,
      $Res Function(_$ApiResponseDtoImpl<T>) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? code = null,
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(_$ApiResponseDtoImpl<T>(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as T,
    ));
  }
}

/// @nodoc
@JsonSerializable(genericArgumentFactories: true)
class _$ApiResponseDtoImpl<T> implements _ApiResponseDto<T> {
  const _$ApiResponseDtoImpl(
      {required this.success,
      required this.code,
      this.message,
      required this.data});

  factory _$ApiResponseDtoImpl.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =>
      _$$ApiResponseDtoImplFromJson(json, fromJsonT);

  @override
  final bool success;
  @override
  final String code;
  @override
  final String? message;
  @override
  final T data;

  @override
  String toString() {
    return 'ApiResponseDto<$T>(success: $success, code: $code, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApiResponseDtoImpl<T> &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, success, code, message,
      const DeepCollectionEquality().hash(data));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ApiResponseDtoImplCopyWith<T, _$ApiResponseDtoImpl<T>> get copyWith =>
      __$$ApiResponseDtoImplCopyWithImpl<T, _$ApiResponseDtoImpl<T>>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
    return _$$ApiResponseDtoImplToJson<T>(this, toJsonT);
  }
}

abstract class _ApiResponseDto<T> implements ApiResponseDto<T> {
  const factory _ApiResponseDto(
      {required final bool success,
      required final String code,
      final String? message,
      required final T data}) = _$ApiResponseDtoImpl<T>;

  factory _ApiResponseDto.fromJson(
          Map<String, dynamic> json, T Function(Object?) fromJsonT) =
      _$ApiResponseDtoImpl<T>.fromJson;

  @override
  bool get success;
  @override
  String get code;
  @override
  String? get message;
  @override
  T get data;
  @override
  @JsonKey(ignore: true)
  _$$ApiResponseDtoImplCopyWith<T, _$ApiResponseDtoImpl<T>> get copyWith =>
      throw _privateConstructorUsedError;
}
