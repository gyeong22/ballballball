// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_post_category_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CommunityPostCategoryDto _$CommunityPostCategoryDtoFromJson(
    Map<String, dynamic> json) {
  return _CommunityPostCategoryDto.fromJson(json);
}

/// @nodoc
mixin _$CommunityPostCategoryDto {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommunityPostCategoryDtoCopyWith<CommunityPostCategoryDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommunityPostCategoryDtoCopyWith<$Res> {
  factory $CommunityPostCategoryDtoCopyWith(CommunityPostCategoryDto value,
          $Res Function(CommunityPostCategoryDto) then) =
      _$CommunityPostCategoryDtoCopyWithImpl<$Res, CommunityPostCategoryDto>;
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class _$CommunityPostCategoryDtoCopyWithImpl<$Res,
        $Val extends CommunityPostCategoryDto>
    implements $CommunityPostCategoryDtoCopyWith<$Res> {
  _$CommunityPostCategoryDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommunityPostCategoryDtoImplCopyWith<$Res>
    implements $CommunityPostCategoryDtoCopyWith<$Res> {
  factory _$$CommunityPostCategoryDtoImplCopyWith(
          _$CommunityPostCategoryDtoImpl value,
          $Res Function(_$CommunityPostCategoryDtoImpl) then) =
      __$$CommunityPostCategoryDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name});
}

/// @nodoc
class __$$CommunityPostCategoryDtoImplCopyWithImpl<$Res>
    extends _$CommunityPostCategoryDtoCopyWithImpl<$Res,
        _$CommunityPostCategoryDtoImpl>
    implements _$$CommunityPostCategoryDtoImplCopyWith<$Res> {
  __$$CommunityPostCategoryDtoImplCopyWithImpl(
      _$CommunityPostCategoryDtoImpl _value,
      $Res Function(_$CommunityPostCategoryDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
  }) {
    return _then(_$CommunityPostCategoryDtoImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CommunityPostCategoryDtoImpl implements _CommunityPostCategoryDto {
  const _$CommunityPostCategoryDtoImpl({this.id = 0, this.name = ''});

  factory _$CommunityPostCategoryDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommunityPostCategoryDtoImplFromJson(json);

  @override
  @JsonKey()
  final int id;
  @override
  @JsonKey()
  final String name;

  @override
  String toString() {
    return 'CommunityPostCategoryDto(id: $id, name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommunityPostCategoryDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommunityPostCategoryDtoImplCopyWith<_$CommunityPostCategoryDtoImpl>
      get copyWith => __$$CommunityPostCategoryDtoImplCopyWithImpl<
          _$CommunityPostCategoryDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommunityPostCategoryDtoImplToJson(
      this,
    );
  }
}

abstract class _CommunityPostCategoryDto implements CommunityPostCategoryDto {
  const factory _CommunityPostCategoryDto({final int id, final String name}) =
      _$CommunityPostCategoryDtoImpl;

  factory _CommunityPostCategoryDto.fromJson(Map<String, dynamic> json) =
      _$CommunityPostCategoryDtoImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$CommunityPostCategoryDtoImplCopyWith<_$CommunityPostCategoryDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
