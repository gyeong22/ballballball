// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'presigned_url_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PresignedUrlRequestDto _$PresignedUrlRequestDtoFromJson(
    Map<String, dynamic> json) {
  return _PresignedUrlRequestDto.fromJson(json);
}

/// @nodoc
mixin _$PresignedUrlRequestDto {
  String get contentType => throw _privateConstructorUsedError;
  String get folder => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PresignedUrlRequestDtoCopyWith<PresignedUrlRequestDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PresignedUrlRequestDtoCopyWith<$Res> {
  factory $PresignedUrlRequestDtoCopyWith(PresignedUrlRequestDto value,
          $Res Function(PresignedUrlRequestDto) then) =
      _$PresignedUrlRequestDtoCopyWithImpl<$Res, PresignedUrlRequestDto>;
  @useResult
  $Res call({String contentType, String folder});
}

/// @nodoc
class _$PresignedUrlRequestDtoCopyWithImpl<$Res,
        $Val extends PresignedUrlRequestDto>
    implements $PresignedUrlRequestDtoCopyWith<$Res> {
  _$PresignedUrlRequestDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contentType = null,
    Object? folder = null,
  }) {
    return _then(_value.copyWith(
      contentType: null == contentType
          ? _value.contentType
          : contentType // ignore: cast_nullable_to_non_nullable
              as String,
      folder: null == folder
          ? _value.folder
          : folder // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PresignedUrlRequestDtoImplCopyWith<$Res>
    implements $PresignedUrlRequestDtoCopyWith<$Res> {
  factory _$$PresignedUrlRequestDtoImplCopyWith(
          _$PresignedUrlRequestDtoImpl value,
          $Res Function(_$PresignedUrlRequestDtoImpl) then) =
      __$$PresignedUrlRequestDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String contentType, String folder});
}

/// @nodoc
class __$$PresignedUrlRequestDtoImplCopyWithImpl<$Res>
    extends _$PresignedUrlRequestDtoCopyWithImpl<$Res,
        _$PresignedUrlRequestDtoImpl>
    implements _$$PresignedUrlRequestDtoImplCopyWith<$Res> {
  __$$PresignedUrlRequestDtoImplCopyWithImpl(
      _$PresignedUrlRequestDtoImpl _value,
      $Res Function(_$PresignedUrlRequestDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? contentType = null,
    Object? folder = null,
  }) {
    return _then(_$PresignedUrlRequestDtoImpl(
      contentType: null == contentType
          ? _value.contentType
          : contentType // ignore: cast_nullable_to_non_nullable
              as String,
      folder: null == folder
          ? _value.folder
          : folder // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PresignedUrlRequestDtoImpl implements _PresignedUrlRequestDto {
  const _$PresignedUrlRequestDtoImpl(
      {required this.contentType, required this.folder});

  factory _$PresignedUrlRequestDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PresignedUrlRequestDtoImplFromJson(json);

  @override
  final String contentType;
  @override
  final String folder;

  @override
  String toString() {
    return 'PresignedUrlRequestDto(contentType: $contentType, folder: $folder)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PresignedUrlRequestDtoImpl &&
            (identical(other.contentType, contentType) ||
                other.contentType == contentType) &&
            (identical(other.folder, folder) || other.folder == folder));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, contentType, folder);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PresignedUrlRequestDtoImplCopyWith<_$PresignedUrlRequestDtoImpl>
      get copyWith => __$$PresignedUrlRequestDtoImplCopyWithImpl<
          _$PresignedUrlRequestDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PresignedUrlRequestDtoImplToJson(
      this,
    );
  }
}

abstract class _PresignedUrlRequestDto implements PresignedUrlRequestDto {
  const factory _PresignedUrlRequestDto(
      {required final String contentType,
      required final String folder}) = _$PresignedUrlRequestDtoImpl;

  factory _PresignedUrlRequestDto.fromJson(Map<String, dynamic> json) =
      _$PresignedUrlRequestDtoImpl.fromJson;

  @override
  String get contentType;
  @override
  String get folder;
  @override
  @JsonKey(ignore: true)
  _$$PresignedUrlRequestDtoImplCopyWith<_$PresignedUrlRequestDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
