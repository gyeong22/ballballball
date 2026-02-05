// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'presigned_url_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PresignedUrlResponseDto _$PresignedUrlResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _PresignedUrlResponseDto.fromJson(json);
}

/// @nodoc
mixin _$PresignedUrlResponseDto {
  String? get key => throw _privateConstructorUsedError;
  String? get uploadUrl => throw _privateConstructorUsedError;
  int? get expiresInSeconds => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PresignedUrlResponseDtoCopyWith<PresignedUrlResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PresignedUrlResponseDtoCopyWith<$Res> {
  factory $PresignedUrlResponseDtoCopyWith(PresignedUrlResponseDto value,
          $Res Function(PresignedUrlResponseDto) then) =
      _$PresignedUrlResponseDtoCopyWithImpl<$Res, PresignedUrlResponseDto>;
  @useResult
  $Res call({String? key, String? uploadUrl, int? expiresInSeconds});
}

/// @nodoc
class _$PresignedUrlResponseDtoCopyWithImpl<$Res,
        $Val extends PresignedUrlResponseDto>
    implements $PresignedUrlResponseDtoCopyWith<$Res> {
  _$PresignedUrlResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = freezed,
    Object? uploadUrl = freezed,
    Object? expiresInSeconds = freezed,
  }) {
    return _then(_value.copyWith(
      key: freezed == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as String?,
      uploadUrl: freezed == uploadUrl
          ? _value.uploadUrl
          : uploadUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      expiresInSeconds: freezed == expiresInSeconds
          ? _value.expiresInSeconds
          : expiresInSeconds // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PresignedUrlResponseDtoImplCopyWith<$Res>
    implements $PresignedUrlResponseDtoCopyWith<$Res> {
  factory _$$PresignedUrlResponseDtoImplCopyWith(
          _$PresignedUrlResponseDtoImpl value,
          $Res Function(_$PresignedUrlResponseDtoImpl) then) =
      __$$PresignedUrlResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? key, String? uploadUrl, int? expiresInSeconds});
}

/// @nodoc
class __$$PresignedUrlResponseDtoImplCopyWithImpl<$Res>
    extends _$PresignedUrlResponseDtoCopyWithImpl<$Res,
        _$PresignedUrlResponseDtoImpl>
    implements _$$PresignedUrlResponseDtoImplCopyWith<$Res> {
  __$$PresignedUrlResponseDtoImplCopyWithImpl(
      _$PresignedUrlResponseDtoImpl _value,
      $Res Function(_$PresignedUrlResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = freezed,
    Object? uploadUrl = freezed,
    Object? expiresInSeconds = freezed,
  }) {
    return _then(_$PresignedUrlResponseDtoImpl(
      key: freezed == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as String?,
      uploadUrl: freezed == uploadUrl
          ? _value.uploadUrl
          : uploadUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      expiresInSeconds: freezed == expiresInSeconds
          ? _value.expiresInSeconds
          : expiresInSeconds // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PresignedUrlResponseDtoImpl implements _PresignedUrlResponseDto {
  const _$PresignedUrlResponseDtoImpl(
      {this.key, this.uploadUrl, this.expiresInSeconds});

  factory _$PresignedUrlResponseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PresignedUrlResponseDtoImplFromJson(json);

  @override
  final String? key;
  @override
  final String? uploadUrl;
  @override
  final int? expiresInSeconds;

  @override
  String toString() {
    return 'PresignedUrlResponseDto(key: $key, uploadUrl: $uploadUrl, expiresInSeconds: $expiresInSeconds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PresignedUrlResponseDtoImpl &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.uploadUrl, uploadUrl) ||
                other.uploadUrl == uploadUrl) &&
            (identical(other.expiresInSeconds, expiresInSeconds) ||
                other.expiresInSeconds == expiresInSeconds));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, key, uploadUrl, expiresInSeconds);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PresignedUrlResponseDtoImplCopyWith<_$PresignedUrlResponseDtoImpl>
      get copyWith => __$$PresignedUrlResponseDtoImplCopyWithImpl<
          _$PresignedUrlResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PresignedUrlResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _PresignedUrlResponseDto implements PresignedUrlResponseDto {
  const factory _PresignedUrlResponseDto(
      {final String? key,
      final String? uploadUrl,
      final int? expiresInSeconds}) = _$PresignedUrlResponseDtoImpl;

  factory _PresignedUrlResponseDto.fromJson(Map<String, dynamic> json) =
      _$PresignedUrlResponseDtoImpl.fromJson;

  @override
  String? get key;
  @override
  String? get uploadUrl;
  @override
  int? get expiresInSeconds;
  @override
  @JsonKey(ignore: true)
  _$$PresignedUrlResponseDtoImplCopyWith<_$PresignedUrlResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
