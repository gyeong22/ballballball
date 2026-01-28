// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'naver_authorize_url_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

NaverAuthorizeUrlDto _$NaverAuthorizeUrlDtoFromJson(Map<String, dynamic> json) {
  return _NaverAuthorizeUrlDto.fromJson(json);
}

/// @nodoc
mixin _$NaverAuthorizeUrlDto {
  String get authorizeUrl => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NaverAuthorizeUrlDtoCopyWith<NaverAuthorizeUrlDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NaverAuthorizeUrlDtoCopyWith<$Res> {
  factory $NaverAuthorizeUrlDtoCopyWith(NaverAuthorizeUrlDto value,
          $Res Function(NaverAuthorizeUrlDto) then) =
      _$NaverAuthorizeUrlDtoCopyWithImpl<$Res, NaverAuthorizeUrlDto>;
  @useResult
  $Res call({String authorizeUrl});
}

/// @nodoc
class _$NaverAuthorizeUrlDtoCopyWithImpl<$Res,
        $Val extends NaverAuthorizeUrlDto>
    implements $NaverAuthorizeUrlDtoCopyWith<$Res> {
  _$NaverAuthorizeUrlDtoCopyWithImpl(this._value, this._then);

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
abstract class _$$NaverAuthorizeUrlDtoImplCopyWith<$Res>
    implements $NaverAuthorizeUrlDtoCopyWith<$Res> {
  factory _$$NaverAuthorizeUrlDtoImplCopyWith(_$NaverAuthorizeUrlDtoImpl value,
          $Res Function(_$NaverAuthorizeUrlDtoImpl) then) =
      __$$NaverAuthorizeUrlDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String authorizeUrl});
}

/// @nodoc
class __$$NaverAuthorizeUrlDtoImplCopyWithImpl<$Res>
    extends _$NaverAuthorizeUrlDtoCopyWithImpl<$Res, _$NaverAuthorizeUrlDtoImpl>
    implements _$$NaverAuthorizeUrlDtoImplCopyWith<$Res> {
  __$$NaverAuthorizeUrlDtoImplCopyWithImpl(_$NaverAuthorizeUrlDtoImpl _value,
      $Res Function(_$NaverAuthorizeUrlDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? authorizeUrl = null,
  }) {
    return _then(_$NaverAuthorizeUrlDtoImpl(
      authorizeUrl: null == authorizeUrl
          ? _value.authorizeUrl
          : authorizeUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NaverAuthorizeUrlDtoImpl implements _NaverAuthorizeUrlDto {
  const _$NaverAuthorizeUrlDtoImpl({this.authorizeUrl = ''});

  factory _$NaverAuthorizeUrlDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$NaverAuthorizeUrlDtoImplFromJson(json);

  @override
  @JsonKey()
  final String authorizeUrl;

  @override
  String toString() {
    return 'NaverAuthorizeUrlDto(authorizeUrl: $authorizeUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NaverAuthorizeUrlDtoImpl &&
            (identical(other.authorizeUrl, authorizeUrl) ||
                other.authorizeUrl == authorizeUrl));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, authorizeUrl);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NaverAuthorizeUrlDtoImplCopyWith<_$NaverAuthorizeUrlDtoImpl>
      get copyWith =>
          __$$NaverAuthorizeUrlDtoImplCopyWithImpl<_$NaverAuthorizeUrlDtoImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NaverAuthorizeUrlDtoImplToJson(
      this,
    );
  }
}

abstract class _NaverAuthorizeUrlDto implements NaverAuthorizeUrlDto {
  const factory _NaverAuthorizeUrlDto({final String authorizeUrl}) =
      _$NaverAuthorizeUrlDtoImpl;

  factory _NaverAuthorizeUrlDto.fromJson(Map<String, dynamic> json) =
      _$NaverAuthorizeUrlDtoImpl.fromJson;

  @override
  String get authorizeUrl;
  @override
  @JsonKey(ignore: true)
  _$$NaverAuthorizeUrlDtoImplCopyWith<_$NaverAuthorizeUrlDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
