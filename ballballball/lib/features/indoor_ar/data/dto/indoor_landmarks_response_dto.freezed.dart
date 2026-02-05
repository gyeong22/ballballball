// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'indoor_landmarks_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

IndoorLandmarksResponseDto _$IndoorLandmarksResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _IndoorLandmarksResponseDto.fromJson(json);
}

/// @nodoc
mixin _$IndoorLandmarksResponseDto {
  int get mapId => throw _privateConstructorUsedError;
  List<IndoorLandmarkItemDto> get landmarks =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $IndoorLandmarksResponseDtoCopyWith<IndoorLandmarksResponseDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IndoorLandmarksResponseDtoCopyWith<$Res> {
  factory $IndoorLandmarksResponseDtoCopyWith(IndoorLandmarksResponseDto value,
          $Res Function(IndoorLandmarksResponseDto) then) =
      _$IndoorLandmarksResponseDtoCopyWithImpl<$Res,
          IndoorLandmarksResponseDto>;
  @useResult
  $Res call({int mapId, List<IndoorLandmarkItemDto> landmarks});
}

/// @nodoc
class _$IndoorLandmarksResponseDtoCopyWithImpl<$Res,
        $Val extends IndoorLandmarksResponseDto>
    implements $IndoorLandmarksResponseDtoCopyWith<$Res> {
  _$IndoorLandmarksResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mapId = null,
    Object? landmarks = null,
  }) {
    return _then(_value.copyWith(
      mapId: null == mapId
          ? _value.mapId
          : mapId // ignore: cast_nullable_to_non_nullable
              as int,
      landmarks: null == landmarks
          ? _value.landmarks
          : landmarks // ignore: cast_nullable_to_non_nullable
              as List<IndoorLandmarkItemDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$IndoorLandmarksResponseDtoImplCopyWith<$Res>
    implements $IndoorLandmarksResponseDtoCopyWith<$Res> {
  factory _$$IndoorLandmarksResponseDtoImplCopyWith(
          _$IndoorLandmarksResponseDtoImpl value,
          $Res Function(_$IndoorLandmarksResponseDtoImpl) then) =
      __$$IndoorLandmarksResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int mapId, List<IndoorLandmarkItemDto> landmarks});
}

/// @nodoc
class __$$IndoorLandmarksResponseDtoImplCopyWithImpl<$Res>
    extends _$IndoorLandmarksResponseDtoCopyWithImpl<$Res,
        _$IndoorLandmarksResponseDtoImpl>
    implements _$$IndoorLandmarksResponseDtoImplCopyWith<$Res> {
  __$$IndoorLandmarksResponseDtoImplCopyWithImpl(
      _$IndoorLandmarksResponseDtoImpl _value,
      $Res Function(_$IndoorLandmarksResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mapId = null,
    Object? landmarks = null,
  }) {
    return _then(_$IndoorLandmarksResponseDtoImpl(
      mapId: null == mapId
          ? _value.mapId
          : mapId // ignore: cast_nullable_to_non_nullable
              as int,
      landmarks: null == landmarks
          ? _value._landmarks
          : landmarks // ignore: cast_nullable_to_non_nullable
              as List<IndoorLandmarkItemDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IndoorLandmarksResponseDtoImpl implements _IndoorLandmarksResponseDto {
  const _$IndoorLandmarksResponseDtoImpl(
      {required this.mapId,
      final List<IndoorLandmarkItemDto> landmarks = const []})
      : _landmarks = landmarks;

  factory _$IndoorLandmarksResponseDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$IndoorLandmarksResponseDtoImplFromJson(json);

  @override
  final int mapId;
  final List<IndoorLandmarkItemDto> _landmarks;
  @override
  @JsonKey()
  List<IndoorLandmarkItemDto> get landmarks {
    if (_landmarks is EqualUnmodifiableListView) return _landmarks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_landmarks);
  }

  @override
  String toString() {
    return 'IndoorLandmarksResponseDto(mapId: $mapId, landmarks: $landmarks)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IndoorLandmarksResponseDtoImpl &&
            (identical(other.mapId, mapId) || other.mapId == mapId) &&
            const DeepCollectionEquality()
                .equals(other._landmarks, _landmarks));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, mapId, const DeepCollectionEquality().hash(_landmarks));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IndoorLandmarksResponseDtoImplCopyWith<_$IndoorLandmarksResponseDtoImpl>
      get copyWith => __$$IndoorLandmarksResponseDtoImplCopyWithImpl<
          _$IndoorLandmarksResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IndoorLandmarksResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _IndoorLandmarksResponseDto
    implements IndoorLandmarksResponseDto {
  const factory _IndoorLandmarksResponseDto(
          {required final int mapId,
          final List<IndoorLandmarkItemDto> landmarks}) =
      _$IndoorLandmarksResponseDtoImpl;

  factory _IndoorLandmarksResponseDto.fromJson(Map<String, dynamic> json) =
      _$IndoorLandmarksResponseDtoImpl.fromJson;

  @override
  int get mapId;
  @override
  List<IndoorLandmarkItemDto> get landmarks;
  @override
  @JsonKey(ignore: true)
  _$$IndoorLandmarksResponseDtoImplCopyWith<_$IndoorLandmarksResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

IndoorLandmarkItemDto _$IndoorLandmarkItemDtoFromJson(
    Map<String, dynamic> json) {
  return _IndoorLandmarkItemDto.fromJson(json);
}

/// @nodoc
mixin _$IndoorLandmarkItemDto {
  int get landmarkId => throw _privateConstructorUsedError;
  String get canonicalText => throw _privateConstructorUsedError;
  List<String> get aliases => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String? get imageKey => throw _privateConstructorUsedError;
  double get x => throw _privateConstructorUsedError;
  double get y => throw _privateConstructorUsedError;
  double? get yawDeg => throw _privateConstructorUsedError;
  int get priority => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $IndoorLandmarkItemDtoCopyWith<IndoorLandmarkItemDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IndoorLandmarkItemDtoCopyWith<$Res> {
  factory $IndoorLandmarkItemDtoCopyWith(IndoorLandmarkItemDto value,
          $Res Function(IndoorLandmarkItemDto) then) =
      _$IndoorLandmarkItemDtoCopyWithImpl<$Res, IndoorLandmarkItemDto>;
  @useResult
  $Res call(
      {int landmarkId,
      String canonicalText,
      List<String> aliases,
      String type,
      String? imageKey,
      double x,
      double y,
      double? yawDeg,
      int priority});
}

/// @nodoc
class _$IndoorLandmarkItemDtoCopyWithImpl<$Res,
        $Val extends IndoorLandmarkItemDto>
    implements $IndoorLandmarkItemDtoCopyWith<$Res> {
  _$IndoorLandmarkItemDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? landmarkId = null,
    Object? canonicalText = null,
    Object? aliases = null,
    Object? type = null,
    Object? imageKey = freezed,
    Object? x = null,
    Object? y = null,
    Object? yawDeg = freezed,
    Object? priority = null,
  }) {
    return _then(_value.copyWith(
      landmarkId: null == landmarkId
          ? _value.landmarkId
          : landmarkId // ignore: cast_nullable_to_non_nullable
              as int,
      canonicalText: null == canonicalText
          ? _value.canonicalText
          : canonicalText // ignore: cast_nullable_to_non_nullable
              as String,
      aliases: null == aliases
          ? _value.aliases
          : aliases // ignore: cast_nullable_to_non_nullable
              as List<String>,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      imageKey: freezed == imageKey
          ? _value.imageKey
          : imageKey // ignore: cast_nullable_to_non_nullable
              as String?,
      x: null == x
          ? _value.x
          : x // ignore: cast_nullable_to_non_nullable
              as double,
      y: null == y
          ? _value.y
          : y // ignore: cast_nullable_to_non_nullable
              as double,
      yawDeg: freezed == yawDeg
          ? _value.yawDeg
          : yawDeg // ignore: cast_nullable_to_non_nullable
              as double?,
      priority: null == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$IndoorLandmarkItemDtoImplCopyWith<$Res>
    implements $IndoorLandmarkItemDtoCopyWith<$Res> {
  factory _$$IndoorLandmarkItemDtoImplCopyWith(
          _$IndoorLandmarkItemDtoImpl value,
          $Res Function(_$IndoorLandmarkItemDtoImpl) then) =
      __$$IndoorLandmarkItemDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int landmarkId,
      String canonicalText,
      List<String> aliases,
      String type,
      String? imageKey,
      double x,
      double y,
      double? yawDeg,
      int priority});
}

/// @nodoc
class __$$IndoorLandmarkItemDtoImplCopyWithImpl<$Res>
    extends _$IndoorLandmarkItemDtoCopyWithImpl<$Res,
        _$IndoorLandmarkItemDtoImpl>
    implements _$$IndoorLandmarkItemDtoImplCopyWith<$Res> {
  __$$IndoorLandmarkItemDtoImplCopyWithImpl(_$IndoorLandmarkItemDtoImpl _value,
      $Res Function(_$IndoorLandmarkItemDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? landmarkId = null,
    Object? canonicalText = null,
    Object? aliases = null,
    Object? type = null,
    Object? imageKey = freezed,
    Object? x = null,
    Object? y = null,
    Object? yawDeg = freezed,
    Object? priority = null,
  }) {
    return _then(_$IndoorLandmarkItemDtoImpl(
      landmarkId: null == landmarkId
          ? _value.landmarkId
          : landmarkId // ignore: cast_nullable_to_non_nullable
              as int,
      canonicalText: null == canonicalText
          ? _value.canonicalText
          : canonicalText // ignore: cast_nullable_to_non_nullable
              as String,
      aliases: null == aliases
          ? _value._aliases
          : aliases // ignore: cast_nullable_to_non_nullable
              as List<String>,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      imageKey: freezed == imageKey
          ? _value.imageKey
          : imageKey // ignore: cast_nullable_to_non_nullable
              as String?,
      x: null == x
          ? _value.x
          : x // ignore: cast_nullable_to_non_nullable
              as double,
      y: null == y
          ? _value.y
          : y // ignore: cast_nullable_to_non_nullable
              as double,
      yawDeg: freezed == yawDeg
          ? _value.yawDeg
          : yawDeg // ignore: cast_nullable_to_non_nullable
              as double?,
      priority: null == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IndoorLandmarkItemDtoImpl implements _IndoorLandmarkItemDto {
  const _$IndoorLandmarkItemDtoImpl(
      {required this.landmarkId,
      required this.canonicalText,
      final List<String> aliases = const [],
      required this.type,
      this.imageKey,
      required this.x,
      required this.y,
      this.yawDeg,
      this.priority = 0})
      : _aliases = aliases;

  factory _$IndoorLandmarkItemDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$IndoorLandmarkItemDtoImplFromJson(json);

  @override
  final int landmarkId;
  @override
  final String canonicalText;
  final List<String> _aliases;
  @override
  @JsonKey()
  List<String> get aliases {
    if (_aliases is EqualUnmodifiableListView) return _aliases;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_aliases);
  }

  @override
  final String type;
  @override
  final String? imageKey;
  @override
  final double x;
  @override
  final double y;
  @override
  final double? yawDeg;
  @override
  @JsonKey()
  final int priority;

  @override
  String toString() {
    return 'IndoorLandmarkItemDto(landmarkId: $landmarkId, canonicalText: $canonicalText, aliases: $aliases, type: $type, imageKey: $imageKey, x: $x, y: $y, yawDeg: $yawDeg, priority: $priority)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IndoorLandmarkItemDtoImpl &&
            (identical(other.landmarkId, landmarkId) ||
                other.landmarkId == landmarkId) &&
            (identical(other.canonicalText, canonicalText) ||
                other.canonicalText == canonicalText) &&
            const DeepCollectionEquality().equals(other._aliases, _aliases) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.imageKey, imageKey) ||
                other.imageKey == imageKey) &&
            (identical(other.x, x) || other.x == x) &&
            (identical(other.y, y) || other.y == y) &&
            (identical(other.yawDeg, yawDeg) || other.yawDeg == yawDeg) &&
            (identical(other.priority, priority) ||
                other.priority == priority));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      landmarkId,
      canonicalText,
      const DeepCollectionEquality().hash(_aliases),
      type,
      imageKey,
      x,
      y,
      yawDeg,
      priority);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IndoorLandmarkItemDtoImplCopyWith<_$IndoorLandmarkItemDtoImpl>
      get copyWith => __$$IndoorLandmarkItemDtoImplCopyWithImpl<
          _$IndoorLandmarkItemDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IndoorLandmarkItemDtoImplToJson(
      this,
    );
  }
}

abstract class _IndoorLandmarkItemDto implements IndoorLandmarkItemDto {
  const factory _IndoorLandmarkItemDto(
      {required final int landmarkId,
      required final String canonicalText,
      final List<String> aliases,
      required final String type,
      final String? imageKey,
      required final double x,
      required final double y,
      final double? yawDeg,
      final int priority}) = _$IndoorLandmarkItemDtoImpl;

  factory _IndoorLandmarkItemDto.fromJson(Map<String, dynamic> json) =
      _$IndoorLandmarkItemDtoImpl.fromJson;

  @override
  int get landmarkId;
  @override
  String get canonicalText;
  @override
  List<String> get aliases;
  @override
  String get type;
  @override
  String? get imageKey;
  @override
  double get x;
  @override
  double get y;
  @override
  double? get yawDeg;
  @override
  int get priority;
  @override
  @JsonKey(ignore: true)
  _$$IndoorLandmarkItemDtoImplCopyWith<_$IndoorLandmarkItemDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
