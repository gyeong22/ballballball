// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'indoor_pois_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

IndoorPoisResponseDto _$IndoorPoisResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _IndoorPoisResponseDto.fromJson(json);
}

/// @nodoc
mixin _$IndoorPoisResponseDto {
  int get mapId => throw _privateConstructorUsedError;
  List<IndoorPoiItemDto> get pois => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $IndoorPoisResponseDtoCopyWith<IndoorPoisResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IndoorPoisResponseDtoCopyWith<$Res> {
  factory $IndoorPoisResponseDtoCopyWith(IndoorPoisResponseDto value,
          $Res Function(IndoorPoisResponseDto) then) =
      _$IndoorPoisResponseDtoCopyWithImpl<$Res, IndoorPoisResponseDto>;
  @useResult
  $Res call({int mapId, List<IndoorPoiItemDto> pois});
}

/// @nodoc
class _$IndoorPoisResponseDtoCopyWithImpl<$Res,
        $Val extends IndoorPoisResponseDto>
    implements $IndoorPoisResponseDtoCopyWith<$Res> {
  _$IndoorPoisResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mapId = null,
    Object? pois = null,
  }) {
    return _then(_value.copyWith(
      mapId: null == mapId
          ? _value.mapId
          : mapId // ignore: cast_nullable_to_non_nullable
              as int,
      pois: null == pois
          ? _value.pois
          : pois // ignore: cast_nullable_to_non_nullable
              as List<IndoorPoiItemDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$IndoorPoisResponseDtoImplCopyWith<$Res>
    implements $IndoorPoisResponseDtoCopyWith<$Res> {
  factory _$$IndoorPoisResponseDtoImplCopyWith(
          _$IndoorPoisResponseDtoImpl value,
          $Res Function(_$IndoorPoisResponseDtoImpl) then) =
      __$$IndoorPoisResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int mapId, List<IndoorPoiItemDto> pois});
}

/// @nodoc
class __$$IndoorPoisResponseDtoImplCopyWithImpl<$Res>
    extends _$IndoorPoisResponseDtoCopyWithImpl<$Res,
        _$IndoorPoisResponseDtoImpl>
    implements _$$IndoorPoisResponseDtoImplCopyWith<$Res> {
  __$$IndoorPoisResponseDtoImplCopyWithImpl(_$IndoorPoisResponseDtoImpl _value,
      $Res Function(_$IndoorPoisResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mapId = null,
    Object? pois = null,
  }) {
    return _then(_$IndoorPoisResponseDtoImpl(
      mapId: null == mapId
          ? _value.mapId
          : mapId // ignore: cast_nullable_to_non_nullable
              as int,
      pois: null == pois
          ? _value._pois
          : pois // ignore: cast_nullable_to_non_nullable
              as List<IndoorPoiItemDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IndoorPoisResponseDtoImpl implements _IndoorPoisResponseDto {
  const _$IndoorPoisResponseDtoImpl(
      {required this.mapId, final List<IndoorPoiItemDto> pois = const []})
      : _pois = pois;

  factory _$IndoorPoisResponseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$IndoorPoisResponseDtoImplFromJson(json);

  @override
  final int mapId;
  final List<IndoorPoiItemDto> _pois;
  @override
  @JsonKey()
  List<IndoorPoiItemDto> get pois {
    if (_pois is EqualUnmodifiableListView) return _pois;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pois);
  }

  @override
  String toString() {
    return 'IndoorPoisResponseDto(mapId: $mapId, pois: $pois)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IndoorPoisResponseDtoImpl &&
            (identical(other.mapId, mapId) || other.mapId == mapId) &&
            const DeepCollectionEquality().equals(other._pois, _pois));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, mapId, const DeepCollectionEquality().hash(_pois));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IndoorPoisResponseDtoImplCopyWith<_$IndoorPoisResponseDtoImpl>
      get copyWith => __$$IndoorPoisResponseDtoImplCopyWithImpl<
          _$IndoorPoisResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IndoorPoisResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _IndoorPoisResponseDto implements IndoorPoisResponseDto {
  const factory _IndoorPoisResponseDto(
      {required final int mapId,
      final List<IndoorPoiItemDto> pois}) = _$IndoorPoisResponseDtoImpl;

  factory _IndoorPoisResponseDto.fromJson(Map<String, dynamic> json) =
      _$IndoorPoisResponseDtoImpl.fromJson;

  @override
  int get mapId;
  @override
  List<IndoorPoiItemDto> get pois;
  @override
  @JsonKey(ignore: true)
  _$$IndoorPoisResponseDtoImplCopyWith<_$IndoorPoisResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

IndoorPoiItemDto _$IndoorPoiItemDtoFromJson(Map<String, dynamic> json) {
  return _IndoorPoiItemDto.fromJson(json);
}

/// @nodoc
mixin _$IndoorPoiItemDto {
  int get poiId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  double get x => throw _privateConstructorUsedError;
  double get y => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $IndoorPoiItemDtoCopyWith<IndoorPoiItemDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IndoorPoiItemDtoCopyWith<$Res> {
  factory $IndoorPoiItemDtoCopyWith(
          IndoorPoiItemDto value, $Res Function(IndoorPoiItemDto) then) =
      _$IndoorPoiItemDtoCopyWithImpl<$Res, IndoorPoiItemDto>;
  @useResult
  $Res call({int poiId, String name, String category, double x, double y});
}

/// @nodoc
class _$IndoorPoiItemDtoCopyWithImpl<$Res, $Val extends IndoorPoiItemDto>
    implements $IndoorPoiItemDtoCopyWith<$Res> {
  _$IndoorPoiItemDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? poiId = null,
    Object? name = null,
    Object? category = null,
    Object? x = null,
    Object? y = null,
  }) {
    return _then(_value.copyWith(
      poiId: null == poiId
          ? _value.poiId
          : poiId // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      x: null == x
          ? _value.x
          : x // ignore: cast_nullable_to_non_nullable
              as double,
      y: null == y
          ? _value.y
          : y // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$IndoorPoiItemDtoImplCopyWith<$Res>
    implements $IndoorPoiItemDtoCopyWith<$Res> {
  factory _$$IndoorPoiItemDtoImplCopyWith(_$IndoorPoiItemDtoImpl value,
          $Res Function(_$IndoorPoiItemDtoImpl) then) =
      __$$IndoorPoiItemDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int poiId, String name, String category, double x, double y});
}

/// @nodoc
class __$$IndoorPoiItemDtoImplCopyWithImpl<$Res>
    extends _$IndoorPoiItemDtoCopyWithImpl<$Res, _$IndoorPoiItemDtoImpl>
    implements _$$IndoorPoiItemDtoImplCopyWith<$Res> {
  __$$IndoorPoiItemDtoImplCopyWithImpl(_$IndoorPoiItemDtoImpl _value,
      $Res Function(_$IndoorPoiItemDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? poiId = null,
    Object? name = null,
    Object? category = null,
    Object? x = null,
    Object? y = null,
  }) {
    return _then(_$IndoorPoiItemDtoImpl(
      poiId: null == poiId
          ? _value.poiId
          : poiId // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      x: null == x
          ? _value.x
          : x // ignore: cast_nullable_to_non_nullable
              as double,
      y: null == y
          ? _value.y
          : y // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IndoorPoiItemDtoImpl implements _IndoorPoiItemDto {
  const _$IndoorPoiItemDtoImpl(
      {required this.poiId,
      required this.name,
      required this.category,
      required this.x,
      required this.y});

  factory _$IndoorPoiItemDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$IndoorPoiItemDtoImplFromJson(json);

  @override
  final int poiId;
  @override
  final String name;
  @override
  final String category;
  @override
  final double x;
  @override
  final double y;

  @override
  String toString() {
    return 'IndoorPoiItemDto(poiId: $poiId, name: $name, category: $category, x: $x, y: $y)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IndoorPoiItemDtoImpl &&
            (identical(other.poiId, poiId) || other.poiId == poiId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.x, x) || other.x == x) &&
            (identical(other.y, y) || other.y == y));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, poiId, name, category, x, y);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IndoorPoiItemDtoImplCopyWith<_$IndoorPoiItemDtoImpl> get copyWith =>
      __$$IndoorPoiItemDtoImplCopyWithImpl<_$IndoorPoiItemDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IndoorPoiItemDtoImplToJson(
      this,
    );
  }
}

abstract class _IndoorPoiItemDto implements IndoorPoiItemDto {
  const factory _IndoorPoiItemDto(
      {required final int poiId,
      required final String name,
      required final String category,
      required final double x,
      required final double y}) = _$IndoorPoiItemDtoImpl;

  factory _IndoorPoiItemDto.fromJson(Map<String, dynamic> json) =
      _$IndoorPoiItemDtoImpl.fromJson;

  @override
  int get poiId;
  @override
  String get name;
  @override
  String get category;
  @override
  double get x;
  @override
  double get y;
  @override
  @JsonKey(ignore: true)
  _$$IndoorPoiItemDtoImplCopyWith<_$IndoorPoiItemDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
