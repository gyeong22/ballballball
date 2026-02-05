// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'indoor_route_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

IndoorRouteRequestDto _$IndoorRouteRequestDtoFromJson(
    Map<String, dynamic> json) {
  return _IndoorRouteRequestDto.fromJson(json);
}

/// @nodoc
mixin _$IndoorRouteRequestDto {
  int get mapId => throw _privateConstructorUsedError;
  IndoorPointDto get start => throw _privateConstructorUsedError;
  int get destinationPoiId => throw _privateConstructorUsedError;
  IndoorRouteOptionsDto? get options => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $IndoorRouteRequestDtoCopyWith<IndoorRouteRequestDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IndoorRouteRequestDtoCopyWith<$Res> {
  factory $IndoorRouteRequestDtoCopyWith(IndoorRouteRequestDto value,
          $Res Function(IndoorRouteRequestDto) then) =
      _$IndoorRouteRequestDtoCopyWithImpl<$Res, IndoorRouteRequestDto>;
  @useResult
  $Res call(
      {int mapId,
      IndoorPointDto start,
      int destinationPoiId,
      IndoorRouteOptionsDto? options});

  $IndoorPointDtoCopyWith<$Res> get start;
  $IndoorRouteOptionsDtoCopyWith<$Res>? get options;
}

/// @nodoc
class _$IndoorRouteRequestDtoCopyWithImpl<$Res,
        $Val extends IndoorRouteRequestDto>
    implements $IndoorRouteRequestDtoCopyWith<$Res> {
  _$IndoorRouteRequestDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mapId = null,
    Object? start = null,
    Object? destinationPoiId = null,
    Object? options = freezed,
  }) {
    return _then(_value.copyWith(
      mapId: null == mapId
          ? _value.mapId
          : mapId // ignore: cast_nullable_to_non_nullable
              as int,
      start: null == start
          ? _value.start
          : start // ignore: cast_nullable_to_non_nullable
              as IndoorPointDto,
      destinationPoiId: null == destinationPoiId
          ? _value.destinationPoiId
          : destinationPoiId // ignore: cast_nullable_to_non_nullable
              as int,
      options: freezed == options
          ? _value.options
          : options // ignore: cast_nullable_to_non_nullable
              as IndoorRouteOptionsDto?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $IndoorPointDtoCopyWith<$Res> get start {
    return $IndoorPointDtoCopyWith<$Res>(_value.start, (value) {
      return _then(_value.copyWith(start: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $IndoorRouteOptionsDtoCopyWith<$Res>? get options {
    if (_value.options == null) {
      return null;
    }

    return $IndoorRouteOptionsDtoCopyWith<$Res>(_value.options!, (value) {
      return _then(_value.copyWith(options: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$IndoorRouteRequestDtoImplCopyWith<$Res>
    implements $IndoorRouteRequestDtoCopyWith<$Res> {
  factory _$$IndoorRouteRequestDtoImplCopyWith(
          _$IndoorRouteRequestDtoImpl value,
          $Res Function(_$IndoorRouteRequestDtoImpl) then) =
      __$$IndoorRouteRequestDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int mapId,
      IndoorPointDto start,
      int destinationPoiId,
      IndoorRouteOptionsDto? options});

  @override
  $IndoorPointDtoCopyWith<$Res> get start;
  @override
  $IndoorRouteOptionsDtoCopyWith<$Res>? get options;
}

/// @nodoc
class __$$IndoorRouteRequestDtoImplCopyWithImpl<$Res>
    extends _$IndoorRouteRequestDtoCopyWithImpl<$Res,
        _$IndoorRouteRequestDtoImpl>
    implements _$$IndoorRouteRequestDtoImplCopyWith<$Res> {
  __$$IndoorRouteRequestDtoImplCopyWithImpl(_$IndoorRouteRequestDtoImpl _value,
      $Res Function(_$IndoorRouteRequestDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mapId = null,
    Object? start = null,
    Object? destinationPoiId = null,
    Object? options = freezed,
  }) {
    return _then(_$IndoorRouteRequestDtoImpl(
      mapId: null == mapId
          ? _value.mapId
          : mapId // ignore: cast_nullable_to_non_nullable
              as int,
      start: null == start
          ? _value.start
          : start // ignore: cast_nullable_to_non_nullable
              as IndoorPointDto,
      destinationPoiId: null == destinationPoiId
          ? _value.destinationPoiId
          : destinationPoiId // ignore: cast_nullable_to_non_nullable
              as int,
      options: freezed == options
          ? _value.options
          : options // ignore: cast_nullable_to_non_nullable
              as IndoorRouteOptionsDto?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IndoorRouteRequestDtoImpl implements _IndoorRouteRequestDto {
  const _$IndoorRouteRequestDtoImpl(
      {required this.mapId,
      required this.start,
      required this.destinationPoiId,
      this.options});

  factory _$IndoorRouteRequestDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$IndoorRouteRequestDtoImplFromJson(json);

  @override
  final int mapId;
  @override
  final IndoorPointDto start;
  @override
  final int destinationPoiId;
  @override
  final IndoorRouteOptionsDto? options;

  @override
  String toString() {
    return 'IndoorRouteRequestDto(mapId: $mapId, start: $start, destinationPoiId: $destinationPoiId, options: $options)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IndoorRouteRequestDtoImpl &&
            (identical(other.mapId, mapId) || other.mapId == mapId) &&
            (identical(other.start, start) || other.start == start) &&
            (identical(other.destinationPoiId, destinationPoiId) ||
                other.destinationPoiId == destinationPoiId) &&
            (identical(other.options, options) || other.options == options));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, mapId, start, destinationPoiId, options);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IndoorRouteRequestDtoImplCopyWith<_$IndoorRouteRequestDtoImpl>
      get copyWith => __$$IndoorRouteRequestDtoImplCopyWithImpl<
          _$IndoorRouteRequestDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IndoorRouteRequestDtoImplToJson(
      this,
    );
  }
}

abstract class _IndoorRouteRequestDto implements IndoorRouteRequestDto {
  const factory _IndoorRouteRequestDto(
      {required final int mapId,
      required final IndoorPointDto start,
      required final int destinationPoiId,
      final IndoorRouteOptionsDto? options}) = _$IndoorRouteRequestDtoImpl;

  factory _IndoorRouteRequestDto.fromJson(Map<String, dynamic> json) =
      _$IndoorRouteRequestDtoImpl.fromJson;

  @override
  int get mapId;
  @override
  IndoorPointDto get start;
  @override
  int get destinationPoiId;
  @override
  IndoorRouteOptionsDto? get options;
  @override
  @JsonKey(ignore: true)
  _$$IndoorRouteRequestDtoImplCopyWith<_$IndoorRouteRequestDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

IndoorPointDto _$IndoorPointDtoFromJson(Map<String, dynamic> json) {
  return _IndoorPointDto.fromJson(json);
}

/// @nodoc
mixin _$IndoorPointDto {
  double get x => throw _privateConstructorUsedError;
  double get y => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $IndoorPointDtoCopyWith<IndoorPointDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IndoorPointDtoCopyWith<$Res> {
  factory $IndoorPointDtoCopyWith(
          IndoorPointDto value, $Res Function(IndoorPointDto) then) =
      _$IndoorPointDtoCopyWithImpl<$Res, IndoorPointDto>;
  @useResult
  $Res call({double x, double y});
}

/// @nodoc
class _$IndoorPointDtoCopyWithImpl<$Res, $Val extends IndoorPointDto>
    implements $IndoorPointDtoCopyWith<$Res> {
  _$IndoorPointDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? x = null,
    Object? y = null,
  }) {
    return _then(_value.copyWith(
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
abstract class _$$IndoorPointDtoImplCopyWith<$Res>
    implements $IndoorPointDtoCopyWith<$Res> {
  factory _$$IndoorPointDtoImplCopyWith(_$IndoorPointDtoImpl value,
          $Res Function(_$IndoorPointDtoImpl) then) =
      __$$IndoorPointDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double x, double y});
}

/// @nodoc
class __$$IndoorPointDtoImplCopyWithImpl<$Res>
    extends _$IndoorPointDtoCopyWithImpl<$Res, _$IndoorPointDtoImpl>
    implements _$$IndoorPointDtoImplCopyWith<$Res> {
  __$$IndoorPointDtoImplCopyWithImpl(
      _$IndoorPointDtoImpl _value, $Res Function(_$IndoorPointDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? x = null,
    Object? y = null,
  }) {
    return _then(_$IndoorPointDtoImpl(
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
class _$IndoorPointDtoImpl implements _IndoorPointDto {
  const _$IndoorPointDtoImpl({required this.x, required this.y});

  factory _$IndoorPointDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$IndoorPointDtoImplFromJson(json);

  @override
  final double x;
  @override
  final double y;

  @override
  String toString() {
    return 'IndoorPointDto(x: $x, y: $y)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IndoorPointDtoImpl &&
            (identical(other.x, x) || other.x == x) &&
            (identical(other.y, y) || other.y == y));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, x, y);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IndoorPointDtoImplCopyWith<_$IndoorPointDtoImpl> get copyWith =>
      __$$IndoorPointDtoImplCopyWithImpl<_$IndoorPointDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IndoorPointDtoImplToJson(
      this,
    );
  }
}

abstract class _IndoorPointDto implements IndoorPointDto {
  const factory _IndoorPointDto(
      {required final double x,
      required final double y}) = _$IndoorPointDtoImpl;

  factory _IndoorPointDto.fromJson(Map<String, dynamic> json) =
      _$IndoorPointDtoImpl.fromJson;

  @override
  double get x;
  @override
  double get y;
  @override
  @JsonKey(ignore: true)
  _$$IndoorPointDtoImplCopyWith<_$IndoorPointDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

IndoorRouteOptionsDto _$IndoorRouteOptionsDtoFromJson(
    Map<String, dynamic> json) {
  return _IndoorRouteOptionsDto.fromJson(json);
}

/// @nodoc
mixin _$IndoorRouteOptionsDto {
  double get waypointSpacingMeters => throw _privateConstructorUsedError;
  double get turnAngleThresholdDeg => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $IndoorRouteOptionsDtoCopyWith<IndoorRouteOptionsDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IndoorRouteOptionsDtoCopyWith<$Res> {
  factory $IndoorRouteOptionsDtoCopyWith(IndoorRouteOptionsDto value,
          $Res Function(IndoorRouteOptionsDto) then) =
      _$IndoorRouteOptionsDtoCopyWithImpl<$Res, IndoorRouteOptionsDto>;
  @useResult
  $Res call({double waypointSpacingMeters, double turnAngleThresholdDeg});
}

/// @nodoc
class _$IndoorRouteOptionsDtoCopyWithImpl<$Res,
        $Val extends IndoorRouteOptionsDto>
    implements $IndoorRouteOptionsDtoCopyWith<$Res> {
  _$IndoorRouteOptionsDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? waypointSpacingMeters = null,
    Object? turnAngleThresholdDeg = null,
  }) {
    return _then(_value.copyWith(
      waypointSpacingMeters: null == waypointSpacingMeters
          ? _value.waypointSpacingMeters
          : waypointSpacingMeters // ignore: cast_nullable_to_non_nullable
              as double,
      turnAngleThresholdDeg: null == turnAngleThresholdDeg
          ? _value.turnAngleThresholdDeg
          : turnAngleThresholdDeg // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$IndoorRouteOptionsDtoImplCopyWith<$Res>
    implements $IndoorRouteOptionsDtoCopyWith<$Res> {
  factory _$$IndoorRouteOptionsDtoImplCopyWith(
          _$IndoorRouteOptionsDtoImpl value,
          $Res Function(_$IndoorRouteOptionsDtoImpl) then) =
      __$$IndoorRouteOptionsDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double waypointSpacingMeters, double turnAngleThresholdDeg});
}

/// @nodoc
class __$$IndoorRouteOptionsDtoImplCopyWithImpl<$Res>
    extends _$IndoorRouteOptionsDtoCopyWithImpl<$Res,
        _$IndoorRouteOptionsDtoImpl>
    implements _$$IndoorRouteOptionsDtoImplCopyWith<$Res> {
  __$$IndoorRouteOptionsDtoImplCopyWithImpl(_$IndoorRouteOptionsDtoImpl _value,
      $Res Function(_$IndoorRouteOptionsDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? waypointSpacingMeters = null,
    Object? turnAngleThresholdDeg = null,
  }) {
    return _then(_$IndoorRouteOptionsDtoImpl(
      waypointSpacingMeters: null == waypointSpacingMeters
          ? _value.waypointSpacingMeters
          : waypointSpacingMeters // ignore: cast_nullable_to_non_nullable
              as double,
      turnAngleThresholdDeg: null == turnAngleThresholdDeg
          ? _value.turnAngleThresholdDeg
          : turnAngleThresholdDeg // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IndoorRouteOptionsDtoImpl implements _IndoorRouteOptionsDto {
  const _$IndoorRouteOptionsDtoImpl(
      {this.waypointSpacingMeters = 1.5, this.turnAngleThresholdDeg = 35.0});

  factory _$IndoorRouteOptionsDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$IndoorRouteOptionsDtoImplFromJson(json);

  @override
  @JsonKey()
  final double waypointSpacingMeters;
  @override
  @JsonKey()
  final double turnAngleThresholdDeg;

  @override
  String toString() {
    return 'IndoorRouteOptionsDto(waypointSpacingMeters: $waypointSpacingMeters, turnAngleThresholdDeg: $turnAngleThresholdDeg)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IndoorRouteOptionsDtoImpl &&
            (identical(other.waypointSpacingMeters, waypointSpacingMeters) ||
                other.waypointSpacingMeters == waypointSpacingMeters) &&
            (identical(other.turnAngleThresholdDeg, turnAngleThresholdDeg) ||
                other.turnAngleThresholdDeg == turnAngleThresholdDeg));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, waypointSpacingMeters, turnAngleThresholdDeg);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IndoorRouteOptionsDtoImplCopyWith<_$IndoorRouteOptionsDtoImpl>
      get copyWith => __$$IndoorRouteOptionsDtoImplCopyWithImpl<
          _$IndoorRouteOptionsDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IndoorRouteOptionsDtoImplToJson(
      this,
    );
  }
}

abstract class _IndoorRouteOptionsDto implements IndoorRouteOptionsDto {
  const factory _IndoorRouteOptionsDto(
      {final double waypointSpacingMeters,
      final double turnAngleThresholdDeg}) = _$IndoorRouteOptionsDtoImpl;

  factory _IndoorRouteOptionsDto.fromJson(Map<String, dynamic> json) =
      _$IndoorRouteOptionsDtoImpl.fromJson;

  @override
  double get waypointSpacingMeters;
  @override
  double get turnAngleThresholdDeg;
  @override
  @JsonKey(ignore: true)
  _$$IndoorRouteOptionsDtoImplCopyWith<_$IndoorRouteOptionsDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
