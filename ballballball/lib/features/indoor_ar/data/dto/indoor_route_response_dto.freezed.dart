// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'indoor_route_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

IndoorRouteResponseDto _$IndoorRouteResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _IndoorRouteResponseDto.fromJson(json);
}

/// @nodoc
mixin _$IndoorRouteResponseDto {
  String get routeId => throw _privateConstructorUsedError;
  int get mapId => throw _privateConstructorUsedError;
  IndoorPointDto get start => throw _privateConstructorUsedError;
  IndoorDestinationDto get destination => throw _privateConstructorUsedError;
  double get distanceMeters => throw _privateConstructorUsedError;
  List<IndoorPointDto> get polyline => throw _privateConstructorUsedError;
  List<IndoorWaypointDto> get waypoints => throw _privateConstructorUsedError;
  List<IndoorTurnDto> get turns => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $IndoorRouteResponseDtoCopyWith<IndoorRouteResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IndoorRouteResponseDtoCopyWith<$Res> {
  factory $IndoorRouteResponseDtoCopyWith(IndoorRouteResponseDto value,
          $Res Function(IndoorRouteResponseDto) then) =
      _$IndoorRouteResponseDtoCopyWithImpl<$Res, IndoorRouteResponseDto>;
  @useResult
  $Res call(
      {String routeId,
      int mapId,
      IndoorPointDto start,
      IndoorDestinationDto destination,
      double distanceMeters,
      List<IndoorPointDto> polyline,
      List<IndoorWaypointDto> waypoints,
      List<IndoorTurnDto> turns});

  $IndoorPointDtoCopyWith<$Res> get start;
  $IndoorDestinationDtoCopyWith<$Res> get destination;
}

/// @nodoc
class _$IndoorRouteResponseDtoCopyWithImpl<$Res,
        $Val extends IndoorRouteResponseDto>
    implements $IndoorRouteResponseDtoCopyWith<$Res> {
  _$IndoorRouteResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? routeId = null,
    Object? mapId = null,
    Object? start = null,
    Object? destination = null,
    Object? distanceMeters = null,
    Object? polyline = null,
    Object? waypoints = null,
    Object? turns = null,
  }) {
    return _then(_value.copyWith(
      routeId: null == routeId
          ? _value.routeId
          : routeId // ignore: cast_nullable_to_non_nullable
              as String,
      mapId: null == mapId
          ? _value.mapId
          : mapId // ignore: cast_nullable_to_non_nullable
              as int,
      start: null == start
          ? _value.start
          : start // ignore: cast_nullable_to_non_nullable
              as IndoorPointDto,
      destination: null == destination
          ? _value.destination
          : destination // ignore: cast_nullable_to_non_nullable
              as IndoorDestinationDto,
      distanceMeters: null == distanceMeters
          ? _value.distanceMeters
          : distanceMeters // ignore: cast_nullable_to_non_nullable
              as double,
      polyline: null == polyline
          ? _value.polyline
          : polyline // ignore: cast_nullable_to_non_nullable
              as List<IndoorPointDto>,
      waypoints: null == waypoints
          ? _value.waypoints
          : waypoints // ignore: cast_nullable_to_non_nullable
              as List<IndoorWaypointDto>,
      turns: null == turns
          ? _value.turns
          : turns // ignore: cast_nullable_to_non_nullable
              as List<IndoorTurnDto>,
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
  $IndoorDestinationDtoCopyWith<$Res> get destination {
    return $IndoorDestinationDtoCopyWith<$Res>(_value.destination, (value) {
      return _then(_value.copyWith(destination: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$IndoorRouteResponseDtoImplCopyWith<$Res>
    implements $IndoorRouteResponseDtoCopyWith<$Res> {
  factory _$$IndoorRouteResponseDtoImplCopyWith(
          _$IndoorRouteResponseDtoImpl value,
          $Res Function(_$IndoorRouteResponseDtoImpl) then) =
      __$$IndoorRouteResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String routeId,
      int mapId,
      IndoorPointDto start,
      IndoorDestinationDto destination,
      double distanceMeters,
      List<IndoorPointDto> polyline,
      List<IndoorWaypointDto> waypoints,
      List<IndoorTurnDto> turns});

  @override
  $IndoorPointDtoCopyWith<$Res> get start;
  @override
  $IndoorDestinationDtoCopyWith<$Res> get destination;
}

/// @nodoc
class __$$IndoorRouteResponseDtoImplCopyWithImpl<$Res>
    extends _$IndoorRouteResponseDtoCopyWithImpl<$Res,
        _$IndoorRouteResponseDtoImpl>
    implements _$$IndoorRouteResponseDtoImplCopyWith<$Res> {
  __$$IndoorRouteResponseDtoImplCopyWithImpl(
      _$IndoorRouteResponseDtoImpl _value,
      $Res Function(_$IndoorRouteResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? routeId = null,
    Object? mapId = null,
    Object? start = null,
    Object? destination = null,
    Object? distanceMeters = null,
    Object? polyline = null,
    Object? waypoints = null,
    Object? turns = null,
  }) {
    return _then(_$IndoorRouteResponseDtoImpl(
      routeId: null == routeId
          ? _value.routeId
          : routeId // ignore: cast_nullable_to_non_nullable
              as String,
      mapId: null == mapId
          ? _value.mapId
          : mapId // ignore: cast_nullable_to_non_nullable
              as int,
      start: null == start
          ? _value.start
          : start // ignore: cast_nullable_to_non_nullable
              as IndoorPointDto,
      destination: null == destination
          ? _value.destination
          : destination // ignore: cast_nullable_to_non_nullable
              as IndoorDestinationDto,
      distanceMeters: null == distanceMeters
          ? _value.distanceMeters
          : distanceMeters // ignore: cast_nullable_to_non_nullable
              as double,
      polyline: null == polyline
          ? _value._polyline
          : polyline // ignore: cast_nullable_to_non_nullable
              as List<IndoorPointDto>,
      waypoints: null == waypoints
          ? _value._waypoints
          : waypoints // ignore: cast_nullable_to_non_nullable
              as List<IndoorWaypointDto>,
      turns: null == turns
          ? _value._turns
          : turns // ignore: cast_nullable_to_non_nullable
              as List<IndoorTurnDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IndoorRouteResponseDtoImpl implements _IndoorRouteResponseDto {
  const _$IndoorRouteResponseDtoImpl(
      {required this.routeId,
      required this.mapId,
      required this.start,
      required this.destination,
      required this.distanceMeters,
      final List<IndoorPointDto> polyline = const [],
      final List<IndoorWaypointDto> waypoints = const [],
      final List<IndoorTurnDto> turns = const []})
      : _polyline = polyline,
        _waypoints = waypoints,
        _turns = turns;

  factory _$IndoorRouteResponseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$IndoorRouteResponseDtoImplFromJson(json);

  @override
  final String routeId;
  @override
  final int mapId;
  @override
  final IndoorPointDto start;
  @override
  final IndoorDestinationDto destination;
  @override
  final double distanceMeters;
  final List<IndoorPointDto> _polyline;
  @override
  @JsonKey()
  List<IndoorPointDto> get polyline {
    if (_polyline is EqualUnmodifiableListView) return _polyline;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_polyline);
  }

  final List<IndoorWaypointDto> _waypoints;
  @override
  @JsonKey()
  List<IndoorWaypointDto> get waypoints {
    if (_waypoints is EqualUnmodifiableListView) return _waypoints;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_waypoints);
  }

  final List<IndoorTurnDto> _turns;
  @override
  @JsonKey()
  List<IndoorTurnDto> get turns {
    if (_turns is EqualUnmodifiableListView) return _turns;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_turns);
  }

  @override
  String toString() {
    return 'IndoorRouteResponseDto(routeId: $routeId, mapId: $mapId, start: $start, destination: $destination, distanceMeters: $distanceMeters, polyline: $polyline, waypoints: $waypoints, turns: $turns)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IndoorRouteResponseDtoImpl &&
            (identical(other.routeId, routeId) || other.routeId == routeId) &&
            (identical(other.mapId, mapId) || other.mapId == mapId) &&
            (identical(other.start, start) || other.start == start) &&
            (identical(other.destination, destination) ||
                other.destination == destination) &&
            (identical(other.distanceMeters, distanceMeters) ||
                other.distanceMeters == distanceMeters) &&
            const DeepCollectionEquality().equals(other._polyline, _polyline) &&
            const DeepCollectionEquality()
                .equals(other._waypoints, _waypoints) &&
            const DeepCollectionEquality().equals(other._turns, _turns));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      routeId,
      mapId,
      start,
      destination,
      distanceMeters,
      const DeepCollectionEquality().hash(_polyline),
      const DeepCollectionEquality().hash(_waypoints),
      const DeepCollectionEquality().hash(_turns));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IndoorRouteResponseDtoImplCopyWith<_$IndoorRouteResponseDtoImpl>
      get copyWith => __$$IndoorRouteResponseDtoImplCopyWithImpl<
          _$IndoorRouteResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IndoorRouteResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _IndoorRouteResponseDto implements IndoorRouteResponseDto {
  const factory _IndoorRouteResponseDto(
      {required final String routeId,
      required final int mapId,
      required final IndoorPointDto start,
      required final IndoorDestinationDto destination,
      required final double distanceMeters,
      final List<IndoorPointDto> polyline,
      final List<IndoorWaypointDto> waypoints,
      final List<IndoorTurnDto> turns}) = _$IndoorRouteResponseDtoImpl;

  factory _IndoorRouteResponseDto.fromJson(Map<String, dynamic> json) =
      _$IndoorRouteResponseDtoImpl.fromJson;

  @override
  String get routeId;
  @override
  int get mapId;
  @override
  IndoorPointDto get start;
  @override
  IndoorDestinationDto get destination;
  @override
  double get distanceMeters;
  @override
  List<IndoorPointDto> get polyline;
  @override
  List<IndoorWaypointDto> get waypoints;
  @override
  List<IndoorTurnDto> get turns;
  @override
  @JsonKey(ignore: true)
  _$$IndoorRouteResponseDtoImplCopyWith<_$IndoorRouteResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

IndoorDestinationDto _$IndoorDestinationDtoFromJson(Map<String, dynamic> json) {
  return _IndoorDestinationDto.fromJson(json);
}

/// @nodoc
mixin _$IndoorDestinationDto {
  int get poiId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double get x => throw _privateConstructorUsedError;
  double get y => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $IndoorDestinationDtoCopyWith<IndoorDestinationDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IndoorDestinationDtoCopyWith<$Res> {
  factory $IndoorDestinationDtoCopyWith(IndoorDestinationDto value,
          $Res Function(IndoorDestinationDto) then) =
      _$IndoorDestinationDtoCopyWithImpl<$Res, IndoorDestinationDto>;
  @useResult
  $Res call({int poiId, String name, double x, double y});
}

/// @nodoc
class _$IndoorDestinationDtoCopyWithImpl<$Res,
        $Val extends IndoorDestinationDto>
    implements $IndoorDestinationDtoCopyWith<$Res> {
  _$IndoorDestinationDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? poiId = null,
    Object? name = null,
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
abstract class _$$IndoorDestinationDtoImplCopyWith<$Res>
    implements $IndoorDestinationDtoCopyWith<$Res> {
  factory _$$IndoorDestinationDtoImplCopyWith(_$IndoorDestinationDtoImpl value,
          $Res Function(_$IndoorDestinationDtoImpl) then) =
      __$$IndoorDestinationDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int poiId, String name, double x, double y});
}

/// @nodoc
class __$$IndoorDestinationDtoImplCopyWithImpl<$Res>
    extends _$IndoorDestinationDtoCopyWithImpl<$Res, _$IndoorDestinationDtoImpl>
    implements _$$IndoorDestinationDtoImplCopyWith<$Res> {
  __$$IndoorDestinationDtoImplCopyWithImpl(_$IndoorDestinationDtoImpl _value,
      $Res Function(_$IndoorDestinationDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? poiId = null,
    Object? name = null,
    Object? x = null,
    Object? y = null,
  }) {
    return _then(_$IndoorDestinationDtoImpl(
      poiId: null == poiId
          ? _value.poiId
          : poiId // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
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
class _$IndoorDestinationDtoImpl implements _IndoorDestinationDto {
  const _$IndoorDestinationDtoImpl(
      {required this.poiId,
      required this.name,
      required this.x,
      required this.y});

  factory _$IndoorDestinationDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$IndoorDestinationDtoImplFromJson(json);

  @override
  final int poiId;
  @override
  final String name;
  @override
  final double x;
  @override
  final double y;

  @override
  String toString() {
    return 'IndoorDestinationDto(poiId: $poiId, name: $name, x: $x, y: $y)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IndoorDestinationDtoImpl &&
            (identical(other.poiId, poiId) || other.poiId == poiId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.x, x) || other.x == x) &&
            (identical(other.y, y) || other.y == y));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, poiId, name, x, y);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IndoorDestinationDtoImplCopyWith<_$IndoorDestinationDtoImpl>
      get copyWith =>
          __$$IndoorDestinationDtoImplCopyWithImpl<_$IndoorDestinationDtoImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IndoorDestinationDtoImplToJson(
      this,
    );
  }
}

abstract class _IndoorDestinationDto implements IndoorDestinationDto {
  const factory _IndoorDestinationDto(
      {required final int poiId,
      required final String name,
      required final double x,
      required final double y}) = _$IndoorDestinationDtoImpl;

  factory _IndoorDestinationDto.fromJson(Map<String, dynamic> json) =
      _$IndoorDestinationDtoImpl.fromJson;

  @override
  int get poiId;
  @override
  String get name;
  @override
  double get x;
  @override
  double get y;
  @override
  @JsonKey(ignore: true)
  _$$IndoorDestinationDtoImplCopyWith<_$IndoorDestinationDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

IndoorWaypointDto _$IndoorWaypointDtoFromJson(Map<String, dynamic> json) {
  return _IndoorWaypointDto.fromJson(json);
}

/// @nodoc
mixin _$IndoorWaypointDto {
  int get idx => throw _privateConstructorUsedError;
  double get x => throw _privateConstructorUsedError;
  double get y => throw _privateConstructorUsedError;
  String get kind => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $IndoorWaypointDtoCopyWith<IndoorWaypointDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IndoorWaypointDtoCopyWith<$Res> {
  factory $IndoorWaypointDtoCopyWith(
          IndoorWaypointDto value, $Res Function(IndoorWaypointDto) then) =
      _$IndoorWaypointDtoCopyWithImpl<$Res, IndoorWaypointDto>;
  @useResult
  $Res call({int idx, double x, double y, String kind});
}

/// @nodoc
class _$IndoorWaypointDtoCopyWithImpl<$Res, $Val extends IndoorWaypointDto>
    implements $IndoorWaypointDtoCopyWith<$Res> {
  _$IndoorWaypointDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? idx = null,
    Object? x = null,
    Object? y = null,
    Object? kind = null,
  }) {
    return _then(_value.copyWith(
      idx: null == idx
          ? _value.idx
          : idx // ignore: cast_nullable_to_non_nullable
              as int,
      x: null == x
          ? _value.x
          : x // ignore: cast_nullable_to_non_nullable
              as double,
      y: null == y
          ? _value.y
          : y // ignore: cast_nullable_to_non_nullable
              as double,
      kind: null == kind
          ? _value.kind
          : kind // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$IndoorWaypointDtoImplCopyWith<$Res>
    implements $IndoorWaypointDtoCopyWith<$Res> {
  factory _$$IndoorWaypointDtoImplCopyWith(_$IndoorWaypointDtoImpl value,
          $Res Function(_$IndoorWaypointDtoImpl) then) =
      __$$IndoorWaypointDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int idx, double x, double y, String kind});
}

/// @nodoc
class __$$IndoorWaypointDtoImplCopyWithImpl<$Res>
    extends _$IndoorWaypointDtoCopyWithImpl<$Res, _$IndoorWaypointDtoImpl>
    implements _$$IndoorWaypointDtoImplCopyWith<$Res> {
  __$$IndoorWaypointDtoImplCopyWithImpl(_$IndoorWaypointDtoImpl _value,
      $Res Function(_$IndoorWaypointDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? idx = null,
    Object? x = null,
    Object? y = null,
    Object? kind = null,
  }) {
    return _then(_$IndoorWaypointDtoImpl(
      idx: null == idx
          ? _value.idx
          : idx // ignore: cast_nullable_to_non_nullable
              as int,
      x: null == x
          ? _value.x
          : x // ignore: cast_nullable_to_non_nullable
              as double,
      y: null == y
          ? _value.y
          : y // ignore: cast_nullable_to_non_nullable
              as double,
      kind: null == kind
          ? _value.kind
          : kind // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IndoorWaypointDtoImpl implements _IndoorWaypointDto {
  const _$IndoorWaypointDtoImpl(
      {required this.idx,
      required this.x,
      required this.y,
      required this.kind});

  factory _$IndoorWaypointDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$IndoorWaypointDtoImplFromJson(json);

  @override
  final int idx;
  @override
  final double x;
  @override
  final double y;
  @override
  final String kind;

  @override
  String toString() {
    return 'IndoorWaypointDto(idx: $idx, x: $x, y: $y, kind: $kind)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IndoorWaypointDtoImpl &&
            (identical(other.idx, idx) || other.idx == idx) &&
            (identical(other.x, x) || other.x == x) &&
            (identical(other.y, y) || other.y == y) &&
            (identical(other.kind, kind) || other.kind == kind));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, idx, x, y, kind);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IndoorWaypointDtoImplCopyWith<_$IndoorWaypointDtoImpl> get copyWith =>
      __$$IndoorWaypointDtoImplCopyWithImpl<_$IndoorWaypointDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IndoorWaypointDtoImplToJson(
      this,
    );
  }
}

abstract class _IndoorWaypointDto implements IndoorWaypointDto {
  const factory _IndoorWaypointDto(
      {required final int idx,
      required final double x,
      required final double y,
      required final String kind}) = _$IndoorWaypointDtoImpl;

  factory _IndoorWaypointDto.fromJson(Map<String, dynamic> json) =
      _$IndoorWaypointDtoImpl.fromJson;

  @override
  int get idx;
  @override
  double get x;
  @override
  double get y;
  @override
  String get kind;
  @override
  @JsonKey(ignore: true)
  _$$IndoorWaypointDtoImplCopyWith<_$IndoorWaypointDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

IndoorTurnDto _$IndoorTurnDtoFromJson(Map<String, dynamic> json) {
  return _IndoorTurnDto.fromJson(json);
}

/// @nodoc
mixin _$IndoorTurnDto {
  int get waypointIdx => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  double get angleDeg => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $IndoorTurnDtoCopyWith<IndoorTurnDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IndoorTurnDtoCopyWith<$Res> {
  factory $IndoorTurnDtoCopyWith(
          IndoorTurnDto value, $Res Function(IndoorTurnDto) then) =
      _$IndoorTurnDtoCopyWithImpl<$Res, IndoorTurnDto>;
  @useResult
  $Res call({int waypointIdx, String type, double angleDeg});
}

/// @nodoc
class _$IndoorTurnDtoCopyWithImpl<$Res, $Val extends IndoorTurnDto>
    implements $IndoorTurnDtoCopyWith<$Res> {
  _$IndoorTurnDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? waypointIdx = null,
    Object? type = null,
    Object? angleDeg = null,
  }) {
    return _then(_value.copyWith(
      waypointIdx: null == waypointIdx
          ? _value.waypointIdx
          : waypointIdx // ignore: cast_nullable_to_non_nullable
              as int,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      angleDeg: null == angleDeg
          ? _value.angleDeg
          : angleDeg // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$IndoorTurnDtoImplCopyWith<$Res>
    implements $IndoorTurnDtoCopyWith<$Res> {
  factory _$$IndoorTurnDtoImplCopyWith(
          _$IndoorTurnDtoImpl value, $Res Function(_$IndoorTurnDtoImpl) then) =
      __$$IndoorTurnDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int waypointIdx, String type, double angleDeg});
}

/// @nodoc
class __$$IndoorTurnDtoImplCopyWithImpl<$Res>
    extends _$IndoorTurnDtoCopyWithImpl<$Res, _$IndoorTurnDtoImpl>
    implements _$$IndoorTurnDtoImplCopyWith<$Res> {
  __$$IndoorTurnDtoImplCopyWithImpl(
      _$IndoorTurnDtoImpl _value, $Res Function(_$IndoorTurnDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? waypointIdx = null,
    Object? type = null,
    Object? angleDeg = null,
  }) {
    return _then(_$IndoorTurnDtoImpl(
      waypointIdx: null == waypointIdx
          ? _value.waypointIdx
          : waypointIdx // ignore: cast_nullable_to_non_nullable
              as int,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      angleDeg: null == angleDeg
          ? _value.angleDeg
          : angleDeg // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IndoorTurnDtoImpl implements _IndoorTurnDto {
  const _$IndoorTurnDtoImpl(
      {required this.waypointIdx, required this.type, required this.angleDeg});

  factory _$IndoorTurnDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$IndoorTurnDtoImplFromJson(json);

  @override
  final int waypointIdx;
  @override
  final String type;
  @override
  final double angleDeg;

  @override
  String toString() {
    return 'IndoorTurnDto(waypointIdx: $waypointIdx, type: $type, angleDeg: $angleDeg)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IndoorTurnDtoImpl &&
            (identical(other.waypointIdx, waypointIdx) ||
                other.waypointIdx == waypointIdx) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.angleDeg, angleDeg) ||
                other.angleDeg == angleDeg));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, waypointIdx, type, angleDeg);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IndoorTurnDtoImplCopyWith<_$IndoorTurnDtoImpl> get copyWith =>
      __$$IndoorTurnDtoImplCopyWithImpl<_$IndoorTurnDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IndoorTurnDtoImplToJson(
      this,
    );
  }
}

abstract class _IndoorTurnDto implements IndoorTurnDto {
  const factory _IndoorTurnDto(
      {required final int waypointIdx,
      required final String type,
      required final double angleDeg}) = _$IndoorTurnDtoImpl;

  factory _IndoorTurnDto.fromJson(Map<String, dynamic> json) =
      _$IndoorTurnDtoImpl.fromJson;

  @override
  int get waypointIdx;
  @override
  String get type;
  @override
  double get angleDeg;
  @override
  @JsonKey(ignore: true)
  _$$IndoorTurnDtoImplCopyWith<_$IndoorTurnDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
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
