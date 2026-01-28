// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kakao_authorize_url_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

KakaoAuthorizeUrlDto _$KakaoAuthorizeUrlDtoFromJson(Map<String, dynamic> json) {
  return _KakaoAuthorizeUrlDto.fromJson(json);
}

/// @nodoc
mixin _$KakaoAuthorizeUrlDto {
  String get authorizeUrl => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $KakaoAuthorizeUrlDtoCopyWith<KakaoAuthorizeUrlDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KakaoAuthorizeUrlDtoCopyWith<$Res> {
  factory $KakaoAuthorizeUrlDtoCopyWith(KakaoAuthorizeUrlDto value,
          $Res Function(KakaoAuthorizeUrlDto) then) =
      _$KakaoAuthorizeUrlDtoCopyWithImpl<$Res, KakaoAuthorizeUrlDto>;
  @useResult
  $Res call({String authorizeUrl});
}

/// @nodoc
class _$KakaoAuthorizeUrlDtoCopyWithImpl<$Res,
        $Val extends KakaoAuthorizeUrlDto>
    implements $KakaoAuthorizeUrlDtoCopyWith<$Res> {
  _$KakaoAuthorizeUrlDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? authorizeUrl = null,
  }) {
    return _then(_value.copyWith(
      authorizeUrl: null == authorizeUrl
          ? _value.authorizeUrl
          : authorizeUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$KakaoAuthorizeUrlDtoImplCopyWith<$Res>
    implements $KakaoAuthorizeUrlDtoCopyWith<$Res> {
  factory _$$KakaoAuthorizeUrlDtoImplCopyWith(_$KakaoAuthorizeUrlDtoImpl value,
          $Res Function(_$KakaoAuthorizeUrlDtoImpl) then) =
      __$$KakaoAuthorizeUrlDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String authorizeUrl});
}

/// @nodoc
class __$$KakaoAuthorizeUrlDtoImplCopyWithImpl<$Res>
    extends _$KakaoAuthorizeUrlDtoCopyWithImpl<$Res, _$KakaoAuthorizeUrlDtoImpl>
    implements _$$KakaoAuthorizeUrlDtoImplCopyWith<$Res> {
  __$$KakaoAuthorizeUrlDtoImplCopyWithImpl(_$KakaoAuthorizeUrlDtoImpl _value,
      $Res Function(_$KakaoAuthorizeUrlDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? authorizeUrl = null,
  }) {
    return _then(_$KakaoAuthorizeUrlDtoImpl(
      authorizeUrl: null == authorizeUrl
          ? _value.authorizeUrl
          : authorizeUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$KakaoAuthorizeUrlDtoImpl implements _KakaoAuthorizeUrlDto {
  const _$KakaoAuthorizeUrlDtoImpl({this.authorizeUrl = ''});

  factory _$KakaoAuthorizeUrlDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$KakaoAuthorizeUrlDtoImplFromJson(json);

  @override
  @JsonKey()
  final String authorizeUrl;

  @override
  String toString() {
    return 'KakaoAuthorizeUrlDto(authorizeUrl: $authorizeUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KakaoAuthorizeUrlDtoImpl &&
            (identical(other.authorizeUrl, authorizeUrl) ||
                other.authorizeUrl == authorizeUrl));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, authorizeUrl);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$KakaoAuthorizeUrlDtoImplCopyWith<_$KakaoAuthorizeUrlDtoImpl>
      get copyWith =>
          __$$KakaoAuthorizeUrlDtoImplCopyWithImpl<_$KakaoAuthorizeUrlDtoImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$KakaoAuthorizeUrlDtoImplToJson(
      this,
    );
  }
}

abstract class _KakaoAuthorizeUrlDto implements KakaoAuthorizeUrlDto {
  const factory _KakaoAuthorizeUrlDto({final String authorizeUrl}) =
      _$KakaoAuthorizeUrlDtoImpl;

  factory _KakaoAuthorizeUrlDto.fromJson(Map<String, dynamic> json) =
      _$KakaoAuthorizeUrlDtoImpl.fromJson;

  @override
  String get authorizeUrl;
  @override
  @JsonKey(ignore: true)
  _$$KakaoAuthorizeUrlDtoImplCopyWith<_$KakaoAuthorizeUrlDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
