// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'indoor_localize_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

IndoorLocalizeResponseDto _$IndoorLocalizeResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _IndoorLocalizeResponseDto.fromJson(json);
}

/// @nodoc
mixin _$IndoorLocalizeResponseDto {
  String get status => throw _privateConstructorUsedError;
  IndoorLocalizeBestDto? get best => throw _privateConstructorUsedError;
  List<IndoorLocalizeCandidateDto> get candidates =>
      throw _privateConstructorUsedError;
  String? get reason => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $IndoorLocalizeResponseDtoCopyWith<IndoorLocalizeResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IndoorLocalizeResponseDtoCopyWith<$Res> {
  factory $IndoorLocalizeResponseDtoCopyWith(IndoorLocalizeResponseDto value,
          $Res Function(IndoorLocalizeResponseDto) then) =
      _$IndoorLocalizeResponseDtoCopyWithImpl<$Res, IndoorLocalizeResponseDto>;
  @useResult
  $Res call(
      {String status,
      IndoorLocalizeBestDto? best,
      List<IndoorLocalizeCandidateDto> candidates,
      String? reason});

  $IndoorLocalizeBestDtoCopyWith<$Res>? get best;
}

/// @nodoc
class _$IndoorLocalizeResponseDtoCopyWithImpl<$Res,
        $Val extends IndoorLocalizeResponseDto>
    implements $IndoorLocalizeResponseDtoCopyWith<$Res> {
  _$IndoorLocalizeResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? best = freezed,
    Object? candidates = null,
    Object? reason = freezed,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      best: freezed == best
          ? _value.best
          : best // ignore: cast_nullable_to_non_nullable
              as IndoorLocalizeBestDto?,
      candidates: null == candidates
          ? _value.candidates
          : candidates // ignore: cast_nullable_to_non_nullable
              as List<IndoorLocalizeCandidateDto>,
      reason: freezed == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $IndoorLocalizeBestDtoCopyWith<$Res>? get best {
    if (_value.best == null) {
      return null;
    }

    return $IndoorLocalizeBestDtoCopyWith<$Res>(_value.best!, (value) {
      return _then(_value.copyWith(best: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$IndoorLocalizeResponseDtoImplCopyWith<$Res>
    implements $IndoorLocalizeResponseDtoCopyWith<$Res> {
  factory _$$IndoorLocalizeResponseDtoImplCopyWith(
          _$IndoorLocalizeResponseDtoImpl value,
          $Res Function(_$IndoorLocalizeResponseDtoImpl) then) =
      __$$IndoorLocalizeResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String status,
      IndoorLocalizeBestDto? best,
      List<IndoorLocalizeCandidateDto> candidates,
      String? reason});

  @override
  $IndoorLocalizeBestDtoCopyWith<$Res>? get best;
}

/// @nodoc
class __$$IndoorLocalizeResponseDtoImplCopyWithImpl<$Res>
    extends _$IndoorLocalizeResponseDtoCopyWithImpl<$Res,
        _$IndoorLocalizeResponseDtoImpl>
    implements _$$IndoorLocalizeResponseDtoImplCopyWith<$Res> {
  __$$IndoorLocalizeResponseDtoImplCopyWithImpl(
      _$IndoorLocalizeResponseDtoImpl _value,
      $Res Function(_$IndoorLocalizeResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? best = freezed,
    Object? candidates = null,
    Object? reason = freezed,
  }) {
    return _then(_$IndoorLocalizeResponseDtoImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      best: freezed == best
          ? _value.best
          : best // ignore: cast_nullable_to_non_nullable
              as IndoorLocalizeBestDto?,
      candidates: null == candidates
          ? _value._candidates
          : candidates // ignore: cast_nullable_to_non_nullable
              as List<IndoorLocalizeCandidateDto>,
      reason: freezed == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IndoorLocalizeResponseDtoImpl implements _IndoorLocalizeResponseDto {
  const _$IndoorLocalizeResponseDtoImpl(
      {required this.status,
      this.best,
      final List<IndoorLocalizeCandidateDto> candidates = const [],
      this.reason})
      : _candidates = candidates;

  factory _$IndoorLocalizeResponseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$IndoorLocalizeResponseDtoImplFromJson(json);

  @override
  final String status;
  @override
  final IndoorLocalizeBestDto? best;
  final List<IndoorLocalizeCandidateDto> _candidates;
  @override
  @JsonKey()
  List<IndoorLocalizeCandidateDto> get candidates {
    if (_candidates is EqualUnmodifiableListView) return _candidates;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_candidates);
  }

  @override
  final String? reason;

  @override
  String toString() {
    return 'IndoorLocalizeResponseDto(status: $status, best: $best, candidates: $candidates, reason: $reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IndoorLocalizeResponseDtoImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.best, best) || other.best == best) &&
            const DeepCollectionEquality()
                .equals(other._candidates, _candidates) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, best,
      const DeepCollectionEquality().hash(_candidates), reason);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IndoorLocalizeResponseDtoImplCopyWith<_$IndoorLocalizeResponseDtoImpl>
      get copyWith => __$$IndoorLocalizeResponseDtoImplCopyWithImpl<
          _$IndoorLocalizeResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IndoorLocalizeResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _IndoorLocalizeResponseDto implements IndoorLocalizeResponseDto {
  const factory _IndoorLocalizeResponseDto(
      {required final String status,
      final IndoorLocalizeBestDto? best,
      final List<IndoorLocalizeCandidateDto> candidates,
      final String? reason}) = _$IndoorLocalizeResponseDtoImpl;

  factory _IndoorLocalizeResponseDto.fromJson(Map<String, dynamic> json) =
      _$IndoorLocalizeResponseDtoImpl.fromJson;

  @override
  String get status;
  @override
  IndoorLocalizeBestDto? get best;
  @override
  List<IndoorLocalizeCandidateDto> get candidates;
  @override
  String? get reason;
  @override
  @JsonKey(ignore: true)
  _$$IndoorLocalizeResponseDtoImplCopyWith<_$IndoorLocalizeResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

IndoorLocalizeBestDto _$IndoorLocalizeBestDtoFromJson(
    Map<String, dynamic> json) {
  return _IndoorLocalizeBestDto.fromJson(json);
}

/// @nodoc
mixin _$IndoorLocalizeBestDto {
  int get landmarkId => throw _privateConstructorUsedError;
  String? get imageKey => throw _privateConstructorUsedError;
  String get canonicalText => throw _privateConstructorUsedError;
  double get x => throw _privateConstructorUsedError;
  double get y => throw _privateConstructorUsedError;
  double? get yawDeg => throw _privateConstructorUsedError;
  double? get score => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $IndoorLocalizeBestDtoCopyWith<IndoorLocalizeBestDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IndoorLocalizeBestDtoCopyWith<$Res> {
  factory $IndoorLocalizeBestDtoCopyWith(IndoorLocalizeBestDto value,
          $Res Function(IndoorLocalizeBestDto) then) =
      _$IndoorLocalizeBestDtoCopyWithImpl<$Res, IndoorLocalizeBestDto>;
  @useResult
  $Res call(
      {int landmarkId,
      String? imageKey,
      String canonicalText,
      double x,
      double y,
      double? yawDeg,
      double? score});
}

/// @nodoc
class _$IndoorLocalizeBestDtoCopyWithImpl<$Res,
        $Val extends IndoorLocalizeBestDto>
    implements $IndoorLocalizeBestDtoCopyWith<$Res> {
  _$IndoorLocalizeBestDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? landmarkId = null,
    Object? imageKey = freezed,
    Object? canonicalText = null,
    Object? x = null,
    Object? y = null,
    Object? yawDeg = freezed,
    Object? score = freezed,
  }) {
    return _then(_value.copyWith(
      landmarkId: null == landmarkId
          ? _value.landmarkId
          : landmarkId // ignore: cast_nullable_to_non_nullable
              as int,
      imageKey: freezed == imageKey
          ? _value.imageKey
          : imageKey // ignore: cast_nullable_to_non_nullable
              as String?,
      canonicalText: null == canonicalText
          ? _value.canonicalText
          : canonicalText // ignore: cast_nullable_to_non_nullable
              as String,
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
      score: freezed == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$IndoorLocalizeBestDtoImplCopyWith<$Res>
    implements $IndoorLocalizeBestDtoCopyWith<$Res> {
  factory _$$IndoorLocalizeBestDtoImplCopyWith(
          _$IndoorLocalizeBestDtoImpl value,
          $Res Function(_$IndoorLocalizeBestDtoImpl) then) =
      __$$IndoorLocalizeBestDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int landmarkId,
      String? imageKey,
      String canonicalText,
      double x,
      double y,
      double? yawDeg,
      double? score});
}

/// @nodoc
class __$$IndoorLocalizeBestDtoImplCopyWithImpl<$Res>
    extends _$IndoorLocalizeBestDtoCopyWithImpl<$Res,
        _$IndoorLocalizeBestDtoImpl>
    implements _$$IndoorLocalizeBestDtoImplCopyWith<$Res> {
  __$$IndoorLocalizeBestDtoImplCopyWithImpl(_$IndoorLocalizeBestDtoImpl _value,
      $Res Function(_$IndoorLocalizeBestDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? landmarkId = null,
    Object? imageKey = freezed,
    Object? canonicalText = null,
    Object? x = null,
    Object? y = null,
    Object? yawDeg = freezed,
    Object? score = freezed,
  }) {
    return _then(_$IndoorLocalizeBestDtoImpl(
      landmarkId: null == landmarkId
          ? _value.landmarkId
          : landmarkId // ignore: cast_nullable_to_non_nullable
              as int,
      imageKey: freezed == imageKey
          ? _value.imageKey
          : imageKey // ignore: cast_nullable_to_non_nullable
              as String?,
      canonicalText: null == canonicalText
          ? _value.canonicalText
          : canonicalText // ignore: cast_nullable_to_non_nullable
              as String,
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
      score: freezed == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IndoorLocalizeBestDtoImpl implements _IndoorLocalizeBestDto {
  const _$IndoorLocalizeBestDtoImpl(
      {required this.landmarkId,
      this.imageKey,
      required this.canonicalText,
      required this.x,
      required this.y,
      this.yawDeg,
      this.score});

  factory _$IndoorLocalizeBestDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$IndoorLocalizeBestDtoImplFromJson(json);

  @override
  final int landmarkId;
  @override
  final String? imageKey;
  @override
  final String canonicalText;
  @override
  final double x;
  @override
  final double y;
  @override
  final double? yawDeg;
  @override
  final double? score;

  @override
  String toString() {
    return 'IndoorLocalizeBestDto(landmarkId: $landmarkId, imageKey: $imageKey, canonicalText: $canonicalText, x: $x, y: $y, yawDeg: $yawDeg, score: $score)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IndoorLocalizeBestDtoImpl &&
            (identical(other.landmarkId, landmarkId) ||
                other.landmarkId == landmarkId) &&
            (identical(other.imageKey, imageKey) ||
                other.imageKey == imageKey) &&
            (identical(other.canonicalText, canonicalText) ||
                other.canonicalText == canonicalText) &&
            (identical(other.x, x) || other.x == x) &&
            (identical(other.y, y) || other.y == y) &&
            (identical(other.yawDeg, yawDeg) || other.yawDeg == yawDeg) &&
            (identical(other.score, score) || other.score == score));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, landmarkId, imageKey, canonicalText, x, y, yawDeg, score);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IndoorLocalizeBestDtoImplCopyWith<_$IndoorLocalizeBestDtoImpl>
      get copyWith => __$$IndoorLocalizeBestDtoImplCopyWithImpl<
          _$IndoorLocalizeBestDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IndoorLocalizeBestDtoImplToJson(
      this,
    );
  }
}

abstract class _IndoorLocalizeBestDto implements IndoorLocalizeBestDto {
  const factory _IndoorLocalizeBestDto(
      {required final int landmarkId,
      final String? imageKey,
      required final String canonicalText,
      required final double x,
      required final double y,
      final double? yawDeg,
      final double? score}) = _$IndoorLocalizeBestDtoImpl;

  factory _IndoorLocalizeBestDto.fromJson(Map<String, dynamic> json) =
      _$IndoorLocalizeBestDtoImpl.fromJson;

  @override
  int get landmarkId;
  @override
  String? get imageKey;
  @override
  String get canonicalText;
  @override
  double get x;
  @override
  double get y;
  @override
  double? get yawDeg;
  @override
  double? get score;
  @override
  @JsonKey(ignore: true)
  _$$IndoorLocalizeBestDtoImplCopyWith<_$IndoorLocalizeBestDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

IndoorLocalizeCandidateDto _$IndoorLocalizeCandidateDtoFromJson(
    Map<String, dynamic> json) {
  return _IndoorLocalizeCandidateDto.fromJson(json);
}

/// @nodoc
mixin _$IndoorLocalizeCandidateDto {
  int get landmarkId => throw _privateConstructorUsedError;
  String? get imageKey => throw _privateConstructorUsedError;
  String get canonicalText => throw _privateConstructorUsedError;
  double get x => throw _privateConstructorUsedError;
  double get y => throw _privateConstructorUsedError;
  double? get yawDeg => throw _privateConstructorUsedError;
  double? get score => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $IndoorLocalizeCandidateDtoCopyWith<IndoorLocalizeCandidateDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IndoorLocalizeCandidateDtoCopyWith<$Res> {
  factory $IndoorLocalizeCandidateDtoCopyWith(IndoorLocalizeCandidateDto value,
          $Res Function(IndoorLocalizeCandidateDto) then) =
      _$IndoorLocalizeCandidateDtoCopyWithImpl<$Res,
          IndoorLocalizeCandidateDto>;
  @useResult
  $Res call(
      {int landmarkId,
      String? imageKey,
      String canonicalText,
      double x,
      double y,
      double? yawDeg,
      double? score});
}

/// @nodoc
class _$IndoorLocalizeCandidateDtoCopyWithImpl<$Res,
        $Val extends IndoorLocalizeCandidateDto>
    implements $IndoorLocalizeCandidateDtoCopyWith<$Res> {
  _$IndoorLocalizeCandidateDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? landmarkId = null,
    Object? imageKey = freezed,
    Object? canonicalText = null,
    Object? x = null,
    Object? y = null,
    Object? yawDeg = freezed,
    Object? score = freezed,
  }) {
    return _then(_value.copyWith(
      landmarkId: null == landmarkId
          ? _value.landmarkId
          : landmarkId // ignore: cast_nullable_to_non_nullable
              as int,
      imageKey: freezed == imageKey
          ? _value.imageKey
          : imageKey // ignore: cast_nullable_to_non_nullable
              as String?,
      canonicalText: null == canonicalText
          ? _value.canonicalText
          : canonicalText // ignore: cast_nullable_to_non_nullable
              as String,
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
      score: freezed == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$IndoorLocalizeCandidateDtoImplCopyWith<$Res>
    implements $IndoorLocalizeCandidateDtoCopyWith<$Res> {
  factory _$$IndoorLocalizeCandidateDtoImplCopyWith(
          _$IndoorLocalizeCandidateDtoImpl value,
          $Res Function(_$IndoorLocalizeCandidateDtoImpl) then) =
      __$$IndoorLocalizeCandidateDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int landmarkId,
      String? imageKey,
      String canonicalText,
      double x,
      double y,
      double? yawDeg,
      double? score});
}

/// @nodoc
class __$$IndoorLocalizeCandidateDtoImplCopyWithImpl<$Res>
    extends _$IndoorLocalizeCandidateDtoCopyWithImpl<$Res,
        _$IndoorLocalizeCandidateDtoImpl>
    implements _$$IndoorLocalizeCandidateDtoImplCopyWith<$Res> {
  __$$IndoorLocalizeCandidateDtoImplCopyWithImpl(
      _$IndoorLocalizeCandidateDtoImpl _value,
      $Res Function(_$IndoorLocalizeCandidateDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? landmarkId = null,
    Object? imageKey = freezed,
    Object? canonicalText = null,
    Object? x = null,
    Object? y = null,
    Object? yawDeg = freezed,
    Object? score = freezed,
  }) {
    return _then(_$IndoorLocalizeCandidateDtoImpl(
      landmarkId: null == landmarkId
          ? _value.landmarkId
          : landmarkId // ignore: cast_nullable_to_non_nullable
              as int,
      imageKey: freezed == imageKey
          ? _value.imageKey
          : imageKey // ignore: cast_nullable_to_non_nullable
              as String?,
      canonicalText: null == canonicalText
          ? _value.canonicalText
          : canonicalText // ignore: cast_nullable_to_non_nullable
              as String,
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
      score: freezed == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IndoorLocalizeCandidateDtoImpl implements _IndoorLocalizeCandidateDto {
  const _$IndoorLocalizeCandidateDtoImpl(
      {required this.landmarkId,
      this.imageKey,
      required this.canonicalText,
      required this.x,
      required this.y,
      this.yawDeg,
      this.score});

  factory _$IndoorLocalizeCandidateDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$IndoorLocalizeCandidateDtoImplFromJson(json);

  @override
  final int landmarkId;
  @override
  final String? imageKey;
  @override
  final String canonicalText;
  @override
  final double x;
  @override
  final double y;
  @override
  final double? yawDeg;
  @override
  final double? score;

  @override
  String toString() {
    return 'IndoorLocalizeCandidateDto(landmarkId: $landmarkId, imageKey: $imageKey, canonicalText: $canonicalText, x: $x, y: $y, yawDeg: $yawDeg, score: $score)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IndoorLocalizeCandidateDtoImpl &&
            (identical(other.landmarkId, landmarkId) ||
                other.landmarkId == landmarkId) &&
            (identical(other.imageKey, imageKey) ||
                other.imageKey == imageKey) &&
            (identical(other.canonicalText, canonicalText) ||
                other.canonicalText == canonicalText) &&
            (identical(other.x, x) || other.x == x) &&
            (identical(other.y, y) || other.y == y) &&
            (identical(other.yawDeg, yawDeg) || other.yawDeg == yawDeg) &&
            (identical(other.score, score) || other.score == score));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, landmarkId, imageKey, canonicalText, x, y, yawDeg, score);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IndoorLocalizeCandidateDtoImplCopyWith<_$IndoorLocalizeCandidateDtoImpl>
      get copyWith => __$$IndoorLocalizeCandidateDtoImplCopyWithImpl<
          _$IndoorLocalizeCandidateDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IndoorLocalizeCandidateDtoImplToJson(
      this,
    );
  }
}

abstract class _IndoorLocalizeCandidateDto
    implements IndoorLocalizeCandidateDto {
  const factory _IndoorLocalizeCandidateDto(
      {required final int landmarkId,
      final String? imageKey,
      required final String canonicalText,
      required final double x,
      required final double y,
      final double? yawDeg,
      final double? score}) = _$IndoorLocalizeCandidateDtoImpl;

  factory _IndoorLocalizeCandidateDto.fromJson(Map<String, dynamic> json) =
      _$IndoorLocalizeCandidateDtoImpl.fromJson;

  @override
  int get landmarkId;
  @override
  String? get imageKey;
  @override
  String get canonicalText;
  @override
  double get x;
  @override
  double get y;
  @override
  double? get yawDeg;
  @override
  double? get score;
  @override
  @JsonKey(ignore: true)
  _$$IndoorLocalizeCandidateDtoImplCopyWith<_$IndoorLocalizeCandidateDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
