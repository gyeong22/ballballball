// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_image_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProfileImageRequestDto _$ProfileImageRequestDtoFromJson(
    Map<String, dynamic> json) {
  return _ProfileImageRequestDto.fromJson(json);
}

/// @nodoc
mixin _$ProfileImageRequestDto {
  String get key => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProfileImageRequestDtoCopyWith<ProfileImageRequestDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileImageRequestDtoCopyWith<$Res> {
  factory $ProfileImageRequestDtoCopyWith(ProfileImageRequestDto value,
          $Res Function(ProfileImageRequestDto) then) =
      _$ProfileImageRequestDtoCopyWithImpl<$Res, ProfileImageRequestDto>;
  @useResult
  $Res call({String key});
}

/// @nodoc
class _$ProfileImageRequestDtoCopyWithImpl<$Res,
        $Val extends ProfileImageRequestDto>
    implements $ProfileImageRequestDtoCopyWith<$Res> {
  _$ProfileImageRequestDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
  }) {
    return _then(_value.copyWith(
      key: null == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProfileImageRequestDtoImplCopyWith<$Res>
    implements $ProfileImageRequestDtoCopyWith<$Res> {
  factory _$$ProfileImageRequestDtoImplCopyWith(
          _$ProfileImageRequestDtoImpl value,
          $Res Function(_$ProfileImageRequestDtoImpl) then) =
      __$$ProfileImageRequestDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String key});
}

/// @nodoc
class __$$ProfileImageRequestDtoImplCopyWithImpl<$Res>
    extends _$ProfileImageRequestDtoCopyWithImpl<$Res,
        _$ProfileImageRequestDtoImpl>
    implements _$$ProfileImageRequestDtoImplCopyWith<$Res> {
  __$$ProfileImageRequestDtoImplCopyWithImpl(
      _$ProfileImageRequestDtoImpl _value,
      $Res Function(_$ProfileImageRequestDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
  }) {
    return _then(_$ProfileImageRequestDtoImpl(
      key: null == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProfileImageRequestDtoImpl implements _ProfileImageRequestDto {
  const _$ProfileImageRequestDtoImpl({required this.key});

  factory _$ProfileImageRequestDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProfileImageRequestDtoImplFromJson(json);

  @override
  final String key;

  @override
  String toString() {
    return 'ProfileImageRequestDto(key: $key)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfileImageRequestDtoImpl &&
            (identical(other.key, key) || other.key == key));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, key);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfileImageRequestDtoImplCopyWith<_$ProfileImageRequestDtoImpl>
      get copyWith => __$$ProfileImageRequestDtoImplCopyWithImpl<
          _$ProfileImageRequestDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfileImageRequestDtoImplToJson(
      this,
    );
  }
}

abstract class _ProfileImageRequestDto implements ProfileImageRequestDto {
  const factory _ProfileImageRequestDto({required final String key}) =
      _$ProfileImageRequestDtoImpl;

  factory _ProfileImageRequestDto.fromJson(Map<String, dynamic> json) =
      _$ProfileImageRequestDtoImpl.fromJson;

  @override
  String get key;
  @override
  @JsonKey(ignore: true)
  _$$ProfileImageRequestDtoImplCopyWith<_$ProfileImageRequestDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
