// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'companion_recommendation_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CompanionRecommendationDto _$CompanionRecommendationDtoFromJson(
    Map<String, dynamic> json) {
  return _CompanionRecommendationDto.fromJson(json);
}

/// @nodoc
mixin _$CompanionRecommendationDto {
  @JsonKey(name: 'request_id')
  String get requestId => throw _privateConstructorUsedError;
  @JsonKey(name: 'session_id')
  String get sessionId => throw _privateConstructorUsedError;
  String get algo => throw _privateConstructorUsedError;
  List<CompanionDto> get companions => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CompanionRecommendationDtoCopyWith<CompanionRecommendationDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompanionRecommendationDtoCopyWith<$Res> {
  factory $CompanionRecommendationDtoCopyWith(CompanionRecommendationDto value,
          $Res Function(CompanionRecommendationDto) then) =
      _$CompanionRecommendationDtoCopyWithImpl<$Res,
          CompanionRecommendationDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'request_id') String requestId,
      @JsonKey(name: 'session_id') String sessionId,
      String algo,
      List<CompanionDto> companions});
}

/// @nodoc
class _$CompanionRecommendationDtoCopyWithImpl<$Res,
        $Val extends CompanionRecommendationDto>
    implements $CompanionRecommendationDtoCopyWith<$Res> {
  _$CompanionRecommendationDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestId = null,
    Object? sessionId = null,
    Object? algo = null,
    Object? companions = null,
  }) {
    return _then(_value.copyWith(
      requestId: null == requestId
          ? _value.requestId
          : requestId // ignore: cast_nullable_to_non_nullable
              as String,
      sessionId: null == sessionId
          ? _value.sessionId
          : sessionId // ignore: cast_nullable_to_non_nullable
              as String,
      algo: null == algo
          ? _value.algo
          : algo // ignore: cast_nullable_to_non_nullable
              as String,
      companions: null == companions
          ? _value.companions
          : companions // ignore: cast_nullable_to_non_nullable
              as List<CompanionDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CompanionRecommendationDtoImplCopyWith<$Res>
    implements $CompanionRecommendationDtoCopyWith<$Res> {
  factory _$$CompanionRecommendationDtoImplCopyWith(
          _$CompanionRecommendationDtoImpl value,
          $Res Function(_$CompanionRecommendationDtoImpl) then) =
      __$$CompanionRecommendationDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'request_id') String requestId,
      @JsonKey(name: 'session_id') String sessionId,
      String algo,
      List<CompanionDto> companions});
}

/// @nodoc
class __$$CompanionRecommendationDtoImplCopyWithImpl<$Res>
    extends _$CompanionRecommendationDtoCopyWithImpl<$Res,
        _$CompanionRecommendationDtoImpl>
    implements _$$CompanionRecommendationDtoImplCopyWith<$Res> {
  __$$CompanionRecommendationDtoImplCopyWithImpl(
      _$CompanionRecommendationDtoImpl _value,
      $Res Function(_$CompanionRecommendationDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestId = null,
    Object? sessionId = null,
    Object? algo = null,
    Object? companions = null,
  }) {
    return _then(_$CompanionRecommendationDtoImpl(
      requestId: null == requestId
          ? _value.requestId
          : requestId // ignore: cast_nullable_to_non_nullable
              as String,
      sessionId: null == sessionId
          ? _value.sessionId
          : sessionId // ignore: cast_nullable_to_non_nullable
              as String,
      algo: null == algo
          ? _value.algo
          : algo // ignore: cast_nullable_to_non_nullable
              as String,
      companions: null == companions
          ? _value._companions
          : companions // ignore: cast_nullable_to_non_nullable
              as List<CompanionDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CompanionRecommendationDtoImpl implements _CompanionRecommendationDto {
  const _$CompanionRecommendationDtoImpl(
      {@JsonKey(name: 'request_id') required this.requestId,
      @JsonKey(name: 'session_id') required this.sessionId,
      required this.algo,
      required final List<CompanionDto> companions})
      : _companions = companions;

  factory _$CompanionRecommendationDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CompanionRecommendationDtoImplFromJson(json);

  @override
  @JsonKey(name: 'request_id')
  final String requestId;
  @override
  @JsonKey(name: 'session_id')
  final String sessionId;
  @override
  final String algo;
  final List<CompanionDto> _companions;
  @override
  List<CompanionDto> get companions {
    if (_companions is EqualUnmodifiableListView) return _companions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_companions);
  }

  @override
  String toString() {
    return 'CompanionRecommendationDto(requestId: $requestId, sessionId: $sessionId, algo: $algo, companions: $companions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CompanionRecommendationDtoImpl &&
            (identical(other.requestId, requestId) ||
                other.requestId == requestId) &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.algo, algo) || other.algo == algo) &&
            const DeepCollectionEquality()
                .equals(other._companions, _companions));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, requestId, sessionId, algo,
      const DeepCollectionEquality().hash(_companions));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CompanionRecommendationDtoImplCopyWith<_$CompanionRecommendationDtoImpl>
      get copyWith => __$$CompanionRecommendationDtoImplCopyWithImpl<
          _$CompanionRecommendationDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CompanionRecommendationDtoImplToJson(
      this,
    );
  }
}

abstract class _CompanionRecommendationDto
    implements CompanionRecommendationDto {
  const factory _CompanionRecommendationDto(
          {@JsonKey(name: 'request_id') required final String requestId,
          @JsonKey(name: 'session_id') required final String sessionId,
          required final String algo,
          required final List<CompanionDto> companions}) =
      _$CompanionRecommendationDtoImpl;

  factory _CompanionRecommendationDto.fromJson(Map<String, dynamic> json) =
      _$CompanionRecommendationDtoImpl.fromJson;

  @override
  @JsonKey(name: 'request_id')
  String get requestId;
  @override
  @JsonKey(name: 'session_id')
  String get sessionId;
  @override
  String get algo;
  @override
  List<CompanionDto> get companions;
  @override
  @JsonKey(ignore: true)
  _$$CompanionRecommendationDtoImplCopyWith<_$CompanionRecommendationDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
