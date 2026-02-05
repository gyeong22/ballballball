// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'indoor_localize_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

IndoorLocalizeRequestDto _$IndoorLocalizeRequestDtoFromJson(
    Map<String, dynamic> json) {
  return _IndoorLocalizeRequestDto.fromJson(json);
}

/// @nodoc
mixin _$IndoorLocalizeRequestDto {
  int get mapId => throw _privateConstructorUsedError;
  OcrResultDto get ocrResult => throw _privateConstructorUsedError;
  IndoorLocalizeHintDto? get hint => throw _privateConstructorUsedError;
  int get maxCandidates => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $IndoorLocalizeRequestDtoCopyWith<IndoorLocalizeRequestDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IndoorLocalizeRequestDtoCopyWith<$Res> {
  factory $IndoorLocalizeRequestDtoCopyWith(IndoorLocalizeRequestDto value,
          $Res Function(IndoorLocalizeRequestDto) then) =
      _$IndoorLocalizeRequestDtoCopyWithImpl<$Res, IndoorLocalizeRequestDto>;
  @useResult
  $Res call(
      {int mapId,
      OcrResultDto ocrResult,
      IndoorLocalizeHintDto? hint,
      int maxCandidates});

  $OcrResultDtoCopyWith<$Res> get ocrResult;
  $IndoorLocalizeHintDtoCopyWith<$Res>? get hint;
}

/// @nodoc
class _$IndoorLocalizeRequestDtoCopyWithImpl<$Res,
        $Val extends IndoorLocalizeRequestDto>
    implements $IndoorLocalizeRequestDtoCopyWith<$Res> {
  _$IndoorLocalizeRequestDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mapId = null,
    Object? ocrResult = null,
    Object? hint = freezed,
    Object? maxCandidates = null,
  }) {
    return _then(_value.copyWith(
      mapId: null == mapId
          ? _value.mapId
          : mapId // ignore: cast_nullable_to_non_nullable
              as int,
      ocrResult: null == ocrResult
          ? _value.ocrResult
          : ocrResult // ignore: cast_nullable_to_non_nullable
              as OcrResultDto,
      hint: freezed == hint
          ? _value.hint
          : hint // ignore: cast_nullable_to_non_nullable
              as IndoorLocalizeHintDto?,
      maxCandidates: null == maxCandidates
          ? _value.maxCandidates
          : maxCandidates // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $OcrResultDtoCopyWith<$Res> get ocrResult {
    return $OcrResultDtoCopyWith<$Res>(_value.ocrResult, (value) {
      return _then(_value.copyWith(ocrResult: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $IndoorLocalizeHintDtoCopyWith<$Res>? get hint {
    if (_value.hint == null) {
      return null;
    }

    return $IndoorLocalizeHintDtoCopyWith<$Res>(_value.hint!, (value) {
      return _then(_value.copyWith(hint: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$IndoorLocalizeRequestDtoImplCopyWith<$Res>
    implements $IndoorLocalizeRequestDtoCopyWith<$Res> {
  factory _$$IndoorLocalizeRequestDtoImplCopyWith(
          _$IndoorLocalizeRequestDtoImpl value,
          $Res Function(_$IndoorLocalizeRequestDtoImpl) then) =
      __$$IndoorLocalizeRequestDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int mapId,
      OcrResultDto ocrResult,
      IndoorLocalizeHintDto? hint,
      int maxCandidates});

  @override
  $OcrResultDtoCopyWith<$Res> get ocrResult;
  @override
  $IndoorLocalizeHintDtoCopyWith<$Res>? get hint;
}

/// @nodoc
class __$$IndoorLocalizeRequestDtoImplCopyWithImpl<$Res>
    extends _$IndoorLocalizeRequestDtoCopyWithImpl<$Res,
        _$IndoorLocalizeRequestDtoImpl>
    implements _$$IndoorLocalizeRequestDtoImplCopyWith<$Res> {
  __$$IndoorLocalizeRequestDtoImplCopyWithImpl(
      _$IndoorLocalizeRequestDtoImpl _value,
      $Res Function(_$IndoorLocalizeRequestDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mapId = null,
    Object? ocrResult = null,
    Object? hint = freezed,
    Object? maxCandidates = null,
  }) {
    return _then(_$IndoorLocalizeRequestDtoImpl(
      mapId: null == mapId
          ? _value.mapId
          : mapId // ignore: cast_nullable_to_non_nullable
              as int,
      ocrResult: null == ocrResult
          ? _value.ocrResult
          : ocrResult // ignore: cast_nullable_to_non_nullable
              as OcrResultDto,
      hint: freezed == hint
          ? _value.hint
          : hint // ignore: cast_nullable_to_non_nullable
              as IndoorLocalizeHintDto?,
      maxCandidates: null == maxCandidates
          ? _value.maxCandidates
          : maxCandidates // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IndoorLocalizeRequestDtoImpl implements _IndoorLocalizeRequestDto {
  const _$IndoorLocalizeRequestDtoImpl(
      {required this.mapId,
      required this.ocrResult,
      this.hint,
      this.maxCandidates = 3});

  factory _$IndoorLocalizeRequestDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$IndoorLocalizeRequestDtoImplFromJson(json);

  @override
  final int mapId;
  @override
  final OcrResultDto ocrResult;
  @override
  final IndoorLocalizeHintDto? hint;
  @override
  @JsonKey()
  final int maxCandidates;

  @override
  String toString() {
    return 'IndoorLocalizeRequestDto(mapId: $mapId, ocrResult: $ocrResult, hint: $hint, maxCandidates: $maxCandidates)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IndoorLocalizeRequestDtoImpl &&
            (identical(other.mapId, mapId) || other.mapId == mapId) &&
            (identical(other.ocrResult, ocrResult) ||
                other.ocrResult == ocrResult) &&
            (identical(other.hint, hint) || other.hint == hint) &&
            (identical(other.maxCandidates, maxCandidates) ||
                other.maxCandidates == maxCandidates));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, mapId, ocrResult, hint, maxCandidates);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IndoorLocalizeRequestDtoImplCopyWith<_$IndoorLocalizeRequestDtoImpl>
      get copyWith => __$$IndoorLocalizeRequestDtoImplCopyWithImpl<
          _$IndoorLocalizeRequestDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IndoorLocalizeRequestDtoImplToJson(
      this,
    );
  }
}

abstract class _IndoorLocalizeRequestDto implements IndoorLocalizeRequestDto {
  const factory _IndoorLocalizeRequestDto(
      {required final int mapId,
      required final OcrResultDto ocrResult,
      final IndoorLocalizeHintDto? hint,
      final int maxCandidates}) = _$IndoorLocalizeRequestDtoImpl;

  factory _IndoorLocalizeRequestDto.fromJson(Map<String, dynamic> json) =
      _$IndoorLocalizeRequestDtoImpl.fromJson;

  @override
  int get mapId;
  @override
  OcrResultDto get ocrResult;
  @override
  IndoorLocalizeHintDto? get hint;
  @override
  int get maxCandidates;
  @override
  @JsonKey(ignore: true)
  _$$IndoorLocalizeRequestDtoImplCopyWith<_$IndoorLocalizeRequestDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

IndoorLocalizeHintDto _$IndoorLocalizeHintDtoFromJson(
    Map<String, dynamic> json) {
  return _IndoorLocalizeHintDto.fromJson(json);
}

/// @nodoc
mixin _$IndoorLocalizeHintDto {
  double get x => throw _privateConstructorUsedError;
  double get y => throw _privateConstructorUsedError;
  double get radiusMeters => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $IndoorLocalizeHintDtoCopyWith<IndoorLocalizeHintDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IndoorLocalizeHintDtoCopyWith<$Res> {
  factory $IndoorLocalizeHintDtoCopyWith(IndoorLocalizeHintDto value,
          $Res Function(IndoorLocalizeHintDto) then) =
      _$IndoorLocalizeHintDtoCopyWithImpl<$Res, IndoorLocalizeHintDto>;
  @useResult
  $Res call({double x, double y, double radiusMeters});
}

/// @nodoc
class _$IndoorLocalizeHintDtoCopyWithImpl<$Res,
        $Val extends IndoorLocalizeHintDto>
    implements $IndoorLocalizeHintDtoCopyWith<$Res> {
  _$IndoorLocalizeHintDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? x = null,
    Object? y = null,
    Object? radiusMeters = null,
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
      radiusMeters: null == radiusMeters
          ? _value.radiusMeters
          : radiusMeters // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$IndoorLocalizeHintDtoImplCopyWith<$Res>
    implements $IndoorLocalizeHintDtoCopyWith<$Res> {
  factory _$$IndoorLocalizeHintDtoImplCopyWith(
          _$IndoorLocalizeHintDtoImpl value,
          $Res Function(_$IndoorLocalizeHintDtoImpl) then) =
      __$$IndoorLocalizeHintDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double x, double y, double radiusMeters});
}

/// @nodoc
class __$$IndoorLocalizeHintDtoImplCopyWithImpl<$Res>
    extends _$IndoorLocalizeHintDtoCopyWithImpl<$Res,
        _$IndoorLocalizeHintDtoImpl>
    implements _$$IndoorLocalizeHintDtoImplCopyWith<$Res> {
  __$$IndoorLocalizeHintDtoImplCopyWithImpl(_$IndoorLocalizeHintDtoImpl _value,
      $Res Function(_$IndoorLocalizeHintDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? x = null,
    Object? y = null,
    Object? radiusMeters = null,
  }) {
    return _then(_$IndoorLocalizeHintDtoImpl(
      x: null == x
          ? _value.x
          : x // ignore: cast_nullable_to_non_nullable
              as double,
      y: null == y
          ? _value.y
          : y // ignore: cast_nullable_to_non_nullable
              as double,
      radiusMeters: null == radiusMeters
          ? _value.radiusMeters
          : radiusMeters // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$IndoorLocalizeHintDtoImpl implements _IndoorLocalizeHintDto {
  const _$IndoorLocalizeHintDtoImpl(
      {required this.x, required this.y, this.radiusMeters = 25.0});

  factory _$IndoorLocalizeHintDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$IndoorLocalizeHintDtoImplFromJson(json);

  @override
  final double x;
  @override
  final double y;
  @override
  @JsonKey()
  final double radiusMeters;

  @override
  String toString() {
    return 'IndoorLocalizeHintDto(x: $x, y: $y, radiusMeters: $radiusMeters)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IndoorLocalizeHintDtoImpl &&
            (identical(other.x, x) || other.x == x) &&
            (identical(other.y, y) || other.y == y) &&
            (identical(other.radiusMeters, radiusMeters) ||
                other.radiusMeters == radiusMeters));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, x, y, radiusMeters);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$IndoorLocalizeHintDtoImplCopyWith<_$IndoorLocalizeHintDtoImpl>
      get copyWith => __$$IndoorLocalizeHintDtoImplCopyWithImpl<
          _$IndoorLocalizeHintDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IndoorLocalizeHintDtoImplToJson(
      this,
    );
  }
}

abstract class _IndoorLocalizeHintDto implements IndoorLocalizeHintDto {
  const factory _IndoorLocalizeHintDto(
      {required final double x,
      required final double y,
      final double radiusMeters}) = _$IndoorLocalizeHintDtoImpl;

  factory _IndoorLocalizeHintDto.fromJson(Map<String, dynamic> json) =
      _$IndoorLocalizeHintDtoImpl.fromJson;

  @override
  double get x;
  @override
  double get y;
  @override
  double get radiusMeters;
  @override
  @JsonKey(ignore: true)
  _$$IndoorLocalizeHintDtoImplCopyWith<_$IndoorLocalizeHintDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

OcrResultDto _$OcrResultDtoFromJson(Map<String, dynamic> json) {
  return _OcrResultDto.fromJson(json);
}

/// @nodoc
mixin _$OcrResultDto {
  String get rawText => throw _privateConstructorUsedError;
  List<OcrLineDto> get lines => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OcrResultDtoCopyWith<OcrResultDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OcrResultDtoCopyWith<$Res> {
  factory $OcrResultDtoCopyWith(
          OcrResultDto value, $Res Function(OcrResultDto) then) =
      _$OcrResultDtoCopyWithImpl<$Res, OcrResultDto>;
  @useResult
  $Res call({String rawText, List<OcrLineDto> lines});
}

/// @nodoc
class _$OcrResultDtoCopyWithImpl<$Res, $Val extends OcrResultDto>
    implements $OcrResultDtoCopyWith<$Res> {
  _$OcrResultDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rawText = null,
    Object? lines = null,
  }) {
    return _then(_value.copyWith(
      rawText: null == rawText
          ? _value.rawText
          : rawText // ignore: cast_nullable_to_non_nullable
              as String,
      lines: null == lines
          ? _value.lines
          : lines // ignore: cast_nullable_to_non_nullable
              as List<OcrLineDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OcrResultDtoImplCopyWith<$Res>
    implements $OcrResultDtoCopyWith<$Res> {
  factory _$$OcrResultDtoImplCopyWith(
          _$OcrResultDtoImpl value, $Res Function(_$OcrResultDtoImpl) then) =
      __$$OcrResultDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String rawText, List<OcrLineDto> lines});
}

/// @nodoc
class __$$OcrResultDtoImplCopyWithImpl<$Res>
    extends _$OcrResultDtoCopyWithImpl<$Res, _$OcrResultDtoImpl>
    implements _$$OcrResultDtoImplCopyWith<$Res> {
  __$$OcrResultDtoImplCopyWithImpl(
      _$OcrResultDtoImpl _value, $Res Function(_$OcrResultDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rawText = null,
    Object? lines = null,
  }) {
    return _then(_$OcrResultDtoImpl(
      rawText: null == rawText
          ? _value.rawText
          : rawText // ignore: cast_nullable_to_non_nullable
              as String,
      lines: null == lines
          ? _value._lines
          : lines // ignore: cast_nullable_to_non_nullable
              as List<OcrLineDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OcrResultDtoImpl implements _OcrResultDto {
  const _$OcrResultDtoImpl(
      {required this.rawText, final List<OcrLineDto> lines = const []})
      : _lines = lines;

  factory _$OcrResultDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$OcrResultDtoImplFromJson(json);

  @override
  final String rawText;
  final List<OcrLineDto> _lines;
  @override
  @JsonKey()
  List<OcrLineDto> get lines {
    if (_lines is EqualUnmodifiableListView) return _lines;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lines);
  }

  @override
  String toString() {
    return 'OcrResultDto(rawText: $rawText, lines: $lines)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OcrResultDtoImpl &&
            (identical(other.rawText, rawText) || other.rawText == rawText) &&
            const DeepCollectionEquality().equals(other._lines, _lines));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, rawText, const DeepCollectionEquality().hash(_lines));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OcrResultDtoImplCopyWith<_$OcrResultDtoImpl> get copyWith =>
      __$$OcrResultDtoImplCopyWithImpl<_$OcrResultDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OcrResultDtoImplToJson(
      this,
    );
  }
}

abstract class _OcrResultDto implements OcrResultDto {
  const factory _OcrResultDto(
      {required final String rawText,
      final List<OcrLineDto> lines}) = _$OcrResultDtoImpl;

  factory _OcrResultDto.fromJson(Map<String, dynamic> json) =
      _$OcrResultDtoImpl.fromJson;

  @override
  String get rawText;
  @override
  List<OcrLineDto> get lines;
  @override
  @JsonKey(ignore: true)
  _$$OcrResultDtoImplCopyWith<_$OcrResultDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OcrLineDto _$OcrLineDtoFromJson(Map<String, dynamic> json) {
  return _OcrLineDto.fromJson(json);
}

/// @nodoc
mixin _$OcrLineDto {
  String get text => throw _privateConstructorUsedError;
  OcrBoundingBoxDto? get bbox => throw _privateConstructorUsedError;
  double? get confidence => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OcrLineDtoCopyWith<OcrLineDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OcrLineDtoCopyWith<$Res> {
  factory $OcrLineDtoCopyWith(
          OcrLineDto value, $Res Function(OcrLineDto) then) =
      _$OcrLineDtoCopyWithImpl<$Res, OcrLineDto>;
  @useResult
  $Res call({String text, OcrBoundingBoxDto? bbox, double? confidence});

  $OcrBoundingBoxDtoCopyWith<$Res>? get bbox;
}

/// @nodoc
class _$OcrLineDtoCopyWithImpl<$Res, $Val extends OcrLineDto>
    implements $OcrLineDtoCopyWith<$Res> {
  _$OcrLineDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? bbox = freezed,
    Object? confidence = freezed,
  }) {
    return _then(_value.copyWith(
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      bbox: freezed == bbox
          ? _value.bbox
          : bbox // ignore: cast_nullable_to_non_nullable
              as OcrBoundingBoxDto?,
      confidence: freezed == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $OcrBoundingBoxDtoCopyWith<$Res>? get bbox {
    if (_value.bbox == null) {
      return null;
    }

    return $OcrBoundingBoxDtoCopyWith<$Res>(_value.bbox!, (value) {
      return _then(_value.copyWith(bbox: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$OcrLineDtoImplCopyWith<$Res>
    implements $OcrLineDtoCopyWith<$Res> {
  factory _$$OcrLineDtoImplCopyWith(
          _$OcrLineDtoImpl value, $Res Function(_$OcrLineDtoImpl) then) =
      __$$OcrLineDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String text, OcrBoundingBoxDto? bbox, double? confidence});

  @override
  $OcrBoundingBoxDtoCopyWith<$Res>? get bbox;
}

/// @nodoc
class __$$OcrLineDtoImplCopyWithImpl<$Res>
    extends _$OcrLineDtoCopyWithImpl<$Res, _$OcrLineDtoImpl>
    implements _$$OcrLineDtoImplCopyWith<$Res> {
  __$$OcrLineDtoImplCopyWithImpl(
      _$OcrLineDtoImpl _value, $Res Function(_$OcrLineDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? bbox = freezed,
    Object? confidence = freezed,
  }) {
    return _then(_$OcrLineDtoImpl(
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
      bbox: freezed == bbox
          ? _value.bbox
          : bbox // ignore: cast_nullable_to_non_nullable
              as OcrBoundingBoxDto?,
      confidence: freezed == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OcrLineDtoImpl implements _OcrLineDto {
  const _$OcrLineDtoImpl({required this.text, this.bbox, this.confidence});

  factory _$OcrLineDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$OcrLineDtoImplFromJson(json);

  @override
  final String text;
  @override
  final OcrBoundingBoxDto? bbox;
  @override
  final double? confidence;

  @override
  String toString() {
    return 'OcrLineDto(text: $text, bbox: $bbox, confidence: $confidence)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OcrLineDtoImpl &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.bbox, bbox) || other.bbox == bbox) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, text, bbox, confidence);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OcrLineDtoImplCopyWith<_$OcrLineDtoImpl> get copyWith =>
      __$$OcrLineDtoImplCopyWithImpl<_$OcrLineDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OcrLineDtoImplToJson(
      this,
    );
  }
}

abstract class _OcrLineDto implements OcrLineDto {
  const factory _OcrLineDto(
      {required final String text,
      final OcrBoundingBoxDto? bbox,
      final double? confidence}) = _$OcrLineDtoImpl;

  factory _OcrLineDto.fromJson(Map<String, dynamic> json) =
      _$OcrLineDtoImpl.fromJson;

  @override
  String get text;
  @override
  OcrBoundingBoxDto? get bbox;
  @override
  double? get confidence;
  @override
  @JsonKey(ignore: true)
  _$$OcrLineDtoImplCopyWith<_$OcrLineDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OcrBoundingBoxDto _$OcrBoundingBoxDtoFromJson(Map<String, dynamic> json) {
  return _OcrBoundingBoxDto.fromJson(json);
}

/// @nodoc
mixin _$OcrBoundingBoxDto {
  int get x => throw _privateConstructorUsedError;
  int get y => throw _privateConstructorUsedError;
  int get width => throw _privateConstructorUsedError;
  int get height => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OcrBoundingBoxDtoCopyWith<OcrBoundingBoxDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OcrBoundingBoxDtoCopyWith<$Res> {
  factory $OcrBoundingBoxDtoCopyWith(
          OcrBoundingBoxDto value, $Res Function(OcrBoundingBoxDto) then) =
      _$OcrBoundingBoxDtoCopyWithImpl<$Res, OcrBoundingBoxDto>;
  @useResult
  $Res call({int x, int y, int width, int height});
}

/// @nodoc
class _$OcrBoundingBoxDtoCopyWithImpl<$Res, $Val extends OcrBoundingBoxDto>
    implements $OcrBoundingBoxDtoCopyWith<$Res> {
  _$OcrBoundingBoxDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? x = null,
    Object? y = null,
    Object? width = null,
    Object? height = null,
  }) {
    return _then(_value.copyWith(
      x: null == x
          ? _value.x
          : x // ignore: cast_nullable_to_non_nullable
              as int,
      y: null == y
          ? _value.y
          : y // ignore: cast_nullable_to_non_nullable
              as int,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as int,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OcrBoundingBoxDtoImplCopyWith<$Res>
    implements $OcrBoundingBoxDtoCopyWith<$Res> {
  factory _$$OcrBoundingBoxDtoImplCopyWith(_$OcrBoundingBoxDtoImpl value,
          $Res Function(_$OcrBoundingBoxDtoImpl) then) =
      __$$OcrBoundingBoxDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int x, int y, int width, int height});
}

/// @nodoc
class __$$OcrBoundingBoxDtoImplCopyWithImpl<$Res>
    extends _$OcrBoundingBoxDtoCopyWithImpl<$Res, _$OcrBoundingBoxDtoImpl>
    implements _$$OcrBoundingBoxDtoImplCopyWith<$Res> {
  __$$OcrBoundingBoxDtoImplCopyWithImpl(_$OcrBoundingBoxDtoImpl _value,
      $Res Function(_$OcrBoundingBoxDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? x = null,
    Object? y = null,
    Object? width = null,
    Object? height = null,
  }) {
    return _then(_$OcrBoundingBoxDtoImpl(
      x: null == x
          ? _value.x
          : x // ignore: cast_nullable_to_non_nullable
              as int,
      y: null == y
          ? _value.y
          : y // ignore: cast_nullable_to_non_nullable
              as int,
      width: null == width
          ? _value.width
          : width // ignore: cast_nullable_to_non_nullable
              as int,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OcrBoundingBoxDtoImpl implements _OcrBoundingBoxDto {
  const _$OcrBoundingBoxDtoImpl(
      {required this.x,
      required this.y,
      required this.width,
      required this.height});

  factory _$OcrBoundingBoxDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$OcrBoundingBoxDtoImplFromJson(json);

  @override
  final int x;
  @override
  final int y;
  @override
  final int width;
  @override
  final int height;

  @override
  String toString() {
    return 'OcrBoundingBoxDto(x: $x, y: $y, width: $width, height: $height)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OcrBoundingBoxDtoImpl &&
            (identical(other.x, x) || other.x == x) &&
            (identical(other.y, y) || other.y == y) &&
            (identical(other.width, width) || other.width == width) &&
            (identical(other.height, height) || other.height == height));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, x, y, width, height);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OcrBoundingBoxDtoImplCopyWith<_$OcrBoundingBoxDtoImpl> get copyWith =>
      __$$OcrBoundingBoxDtoImplCopyWithImpl<_$OcrBoundingBoxDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OcrBoundingBoxDtoImplToJson(
      this,
    );
  }
}

abstract class _OcrBoundingBoxDto implements OcrBoundingBoxDto {
  const factory _OcrBoundingBoxDto(
      {required final int x,
      required final int y,
      required final int width,
      required final int height}) = _$OcrBoundingBoxDtoImpl;

  factory _OcrBoundingBoxDto.fromJson(Map<String, dynamic> json) =
      _$OcrBoundingBoxDtoImpl.fromJson;

  @override
  int get x;
  @override
  int get y;
  @override
  int get width;
  @override
  int get height;
  @override
  @JsonKey(ignore: true)
  _$$OcrBoundingBoxDtoImplCopyWith<_$OcrBoundingBoxDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
