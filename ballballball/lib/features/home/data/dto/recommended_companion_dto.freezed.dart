// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recommended_companion_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RecommendedCompanionItemDto _$RecommendedCompanionItemDtoFromJson(
    Map<String, dynamic> json) {
  return _RecommendedCompanionItemDto.fromJson(json);
}

/// @nodoc
mixin _$RecommendedCompanionItemDto {
  int get companionId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  List<TagDto> get tags => throw _privateConstructorUsedError;
  int get currentParticipants => throw _privateConstructorUsedError;
  int get maxParticipants => throw _privateConstructorUsedError;
  @JsonKey(name: 'participate', defaultValue: false)
  bool get isParticipate => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  UserSummaryDto get user => throw _privateConstructorUsedError;

  /// AI 매칭률 (0.0 ~ 1.0)
  @JsonKey(name: 'matching_rate')
  double? get matchingRate => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RecommendedCompanionItemDtoCopyWith<RecommendedCompanionItemDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecommendedCompanionItemDtoCopyWith<$Res> {
  factory $RecommendedCompanionItemDtoCopyWith(
          RecommendedCompanionItemDto value,
          $Res Function(RecommendedCompanionItemDto) then) =
      _$RecommendedCompanionItemDtoCopyWithImpl<$Res,
          RecommendedCompanionItemDto>;
  @useResult
  $Res call(
      {int companionId,
      String title,
      String content,
      List<TagDto> tags,
      int currentParticipants,
      int maxParticipants,
      @JsonKey(name: 'participate', defaultValue: false) bool isParticipate,
      String status,
      DateTime? createdAt,
      UserSummaryDto user,
      @JsonKey(name: 'matching_rate') double? matchingRate});

  $UserSummaryDtoCopyWith<$Res> get user;
}

/// @nodoc
class _$RecommendedCompanionItemDtoCopyWithImpl<$Res,
        $Val extends RecommendedCompanionItemDto>
    implements $RecommendedCompanionItemDtoCopyWith<$Res> {
  _$RecommendedCompanionItemDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? companionId = null,
    Object? title = null,
    Object? content = null,
    Object? tags = null,
    Object? currentParticipants = null,
    Object? maxParticipants = null,
    Object? isParticipate = null,
    Object? status = null,
    Object? createdAt = freezed,
    Object? user = null,
    Object? matchingRate = freezed,
  }) {
    return _then(_value.copyWith(
      companionId: null == companionId
          ? _value.companionId
          : companionId // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      tags: null == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<TagDto>,
      currentParticipants: null == currentParticipants
          ? _value.currentParticipants
          : currentParticipants // ignore: cast_nullable_to_non_nullable
              as int,
      maxParticipants: null == maxParticipants
          ? _value.maxParticipants
          : maxParticipants // ignore: cast_nullable_to_non_nullable
              as int,
      isParticipate: null == isParticipate
          ? _value.isParticipate
          : isParticipate // ignore: cast_nullable_to_non_nullable
              as bool,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserSummaryDto,
      matchingRate: freezed == matchingRate
          ? _value.matchingRate
          : matchingRate // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $UserSummaryDtoCopyWith<$Res> get user {
    return $UserSummaryDtoCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RecommendedCompanionItemDtoImplCopyWith<$Res>
    implements $RecommendedCompanionItemDtoCopyWith<$Res> {
  factory _$$RecommendedCompanionItemDtoImplCopyWith(
          _$RecommendedCompanionItemDtoImpl value,
          $Res Function(_$RecommendedCompanionItemDtoImpl) then) =
      __$$RecommendedCompanionItemDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int companionId,
      String title,
      String content,
      List<TagDto> tags,
      int currentParticipants,
      int maxParticipants,
      @JsonKey(name: 'participate', defaultValue: false) bool isParticipate,
      String status,
      DateTime? createdAt,
      UserSummaryDto user,
      @JsonKey(name: 'matching_rate') double? matchingRate});

  @override
  $UserSummaryDtoCopyWith<$Res> get user;
}

/// @nodoc
class __$$RecommendedCompanionItemDtoImplCopyWithImpl<$Res>
    extends _$RecommendedCompanionItemDtoCopyWithImpl<$Res,
        _$RecommendedCompanionItemDtoImpl>
    implements _$$RecommendedCompanionItemDtoImplCopyWith<$Res> {
  __$$RecommendedCompanionItemDtoImplCopyWithImpl(
      _$RecommendedCompanionItemDtoImpl _value,
      $Res Function(_$RecommendedCompanionItemDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? companionId = null,
    Object? title = null,
    Object? content = null,
    Object? tags = null,
    Object? currentParticipants = null,
    Object? maxParticipants = null,
    Object? isParticipate = null,
    Object? status = null,
    Object? createdAt = freezed,
    Object? user = null,
    Object? matchingRate = freezed,
  }) {
    return _then(_$RecommendedCompanionItemDtoImpl(
      companionId: null == companionId
          ? _value.companionId
          : companionId // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      tags: null == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<TagDto>,
      currentParticipants: null == currentParticipants
          ? _value.currentParticipants
          : currentParticipants // ignore: cast_nullable_to_non_nullable
              as int,
      maxParticipants: null == maxParticipants
          ? _value.maxParticipants
          : maxParticipants // ignore: cast_nullable_to_non_nullable
              as int,
      isParticipate: null == isParticipate
          ? _value.isParticipate
          : isParticipate // ignore: cast_nullable_to_non_nullable
              as bool,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserSummaryDto,
      matchingRate: freezed == matchingRate
          ? _value.matchingRate
          : matchingRate // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RecommendedCompanionItemDtoImpl
    implements _RecommendedCompanionItemDto {
  const _$RecommendedCompanionItemDtoImpl(
      {required this.companionId,
      required this.title,
      required this.content,
      required final List<TagDto> tags,
      required this.currentParticipants,
      required this.maxParticipants,
      @JsonKey(name: 'participate', defaultValue: false)
      required this.isParticipate,
      required this.status,
      this.createdAt,
      required this.user,
      @JsonKey(name: 'matching_rate') this.matchingRate})
      : _tags = tags;

  factory _$RecommendedCompanionItemDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$RecommendedCompanionItemDtoImplFromJson(json);

  @override
  final int companionId;
  @override
  final String title;
  @override
  final String content;
  final List<TagDto> _tags;
  @override
  List<TagDto> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  final int currentParticipants;
  @override
  final int maxParticipants;
  @override
  @JsonKey(name: 'participate', defaultValue: false)
  final bool isParticipate;
  @override
  final String status;
  @override
  final DateTime? createdAt;
  @override
  final UserSummaryDto user;

  /// AI 매칭률 (0.0 ~ 1.0)
  @override
  @JsonKey(name: 'matching_rate')
  final double? matchingRate;

  @override
  String toString() {
    return 'RecommendedCompanionItemDto(companionId: $companionId, title: $title, content: $content, tags: $tags, currentParticipants: $currentParticipants, maxParticipants: $maxParticipants, isParticipate: $isParticipate, status: $status, createdAt: $createdAt, user: $user, matchingRate: $matchingRate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecommendedCompanionItemDtoImpl &&
            (identical(other.companionId, companionId) ||
                other.companionId == companionId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.content, content) || other.content == content) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.currentParticipants, currentParticipants) ||
                other.currentParticipants == currentParticipants) &&
            (identical(other.maxParticipants, maxParticipants) ||
                other.maxParticipants == maxParticipants) &&
            (identical(other.isParticipate, isParticipate) ||
                other.isParticipate == isParticipate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.matchingRate, matchingRate) ||
                other.matchingRate == matchingRate));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      companionId,
      title,
      content,
      const DeepCollectionEquality().hash(_tags),
      currentParticipants,
      maxParticipants,
      isParticipate,
      status,
      createdAt,
      user,
      matchingRate);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RecommendedCompanionItemDtoImplCopyWith<_$RecommendedCompanionItemDtoImpl>
      get copyWith => __$$RecommendedCompanionItemDtoImplCopyWithImpl<
          _$RecommendedCompanionItemDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RecommendedCompanionItemDtoImplToJson(
      this,
    );
  }
}

abstract class _RecommendedCompanionItemDto
    implements RecommendedCompanionItemDto {
  const factory _RecommendedCompanionItemDto(
          {required final int companionId,
          required final String title,
          required final String content,
          required final List<TagDto> tags,
          required final int currentParticipants,
          required final int maxParticipants,
          @JsonKey(name: 'participate', defaultValue: false)
          required final bool isParticipate,
          required final String status,
          final DateTime? createdAt,
          required final UserSummaryDto user,
          @JsonKey(name: 'matching_rate') final double? matchingRate}) =
      _$RecommendedCompanionItemDtoImpl;

  factory _RecommendedCompanionItemDto.fromJson(Map<String, dynamic> json) =
      _$RecommendedCompanionItemDtoImpl.fromJson;

  @override
  int get companionId;
  @override
  String get title;
  @override
  String get content;
  @override
  List<TagDto> get tags;
  @override
  int get currentParticipants;
  @override
  int get maxParticipants;
  @override
  @JsonKey(name: 'participate', defaultValue: false)
  bool get isParticipate;
  @override
  String get status;
  @override
  DateTime? get createdAt;
  @override
  UserSummaryDto get user;
  @override

  /// AI 매칭률 (0.0 ~ 1.0)
  @JsonKey(name: 'matching_rate')
  double? get matchingRate;
  @override
  @JsonKey(ignore: true)
  _$$RecommendedCompanionItemDtoImplCopyWith<_$RecommendedCompanionItemDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

RecommendedCompanionResponseDto _$RecommendedCompanionResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _RecommendedCompanionResponseDto.fromJson(json);
}

/// @nodoc
mixin _$RecommendedCompanionResponseDto {
  @JsonKey(name: 'request_id')
  String get requestId => throw _privateConstructorUsedError;
  @JsonKey(name: 'session_id')
  String get sessionId => throw _privateConstructorUsedError;
  String get algo => throw _privateConstructorUsedError;
  List<RecommendedCompanionItemDto> get companions =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RecommendedCompanionResponseDtoCopyWith<RecommendedCompanionResponseDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecommendedCompanionResponseDtoCopyWith<$Res> {
  factory $RecommendedCompanionResponseDtoCopyWith(
          RecommendedCompanionResponseDto value,
          $Res Function(RecommendedCompanionResponseDto) then) =
      _$RecommendedCompanionResponseDtoCopyWithImpl<$Res,
          RecommendedCompanionResponseDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'request_id') String requestId,
      @JsonKey(name: 'session_id') String sessionId,
      String algo,
      List<RecommendedCompanionItemDto> companions});
}

/// @nodoc
class _$RecommendedCompanionResponseDtoCopyWithImpl<$Res,
        $Val extends RecommendedCompanionResponseDto>
    implements $RecommendedCompanionResponseDtoCopyWith<$Res> {
  _$RecommendedCompanionResponseDtoCopyWithImpl(this._value, this._then);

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
              as List<RecommendedCompanionItemDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RecommendedCompanionResponseDtoImplCopyWith<$Res>
    implements $RecommendedCompanionResponseDtoCopyWith<$Res> {
  factory _$$RecommendedCompanionResponseDtoImplCopyWith(
          _$RecommendedCompanionResponseDtoImpl value,
          $Res Function(_$RecommendedCompanionResponseDtoImpl) then) =
      __$$RecommendedCompanionResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'request_id') String requestId,
      @JsonKey(name: 'session_id') String sessionId,
      String algo,
      List<RecommendedCompanionItemDto> companions});
}

/// @nodoc
class __$$RecommendedCompanionResponseDtoImplCopyWithImpl<$Res>
    extends _$RecommendedCompanionResponseDtoCopyWithImpl<$Res,
        _$RecommendedCompanionResponseDtoImpl>
    implements _$$RecommendedCompanionResponseDtoImplCopyWith<$Res> {
  __$$RecommendedCompanionResponseDtoImplCopyWithImpl(
      _$RecommendedCompanionResponseDtoImpl _value,
      $Res Function(_$RecommendedCompanionResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestId = null,
    Object? sessionId = null,
    Object? algo = null,
    Object? companions = null,
  }) {
    return _then(_$RecommendedCompanionResponseDtoImpl(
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
              as List<RecommendedCompanionItemDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RecommendedCompanionResponseDtoImpl
    implements _RecommendedCompanionResponseDto {
  const _$RecommendedCompanionResponseDtoImpl(
      {@JsonKey(name: 'request_id') required this.requestId,
      @JsonKey(name: 'session_id') required this.sessionId,
      required this.algo,
      required final List<RecommendedCompanionItemDto> companions})
      : _companions = companions;

  factory _$RecommendedCompanionResponseDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$RecommendedCompanionResponseDtoImplFromJson(json);

  @override
  @JsonKey(name: 'request_id')
  final String requestId;
  @override
  @JsonKey(name: 'session_id')
  final String sessionId;
  @override
  final String algo;
  final List<RecommendedCompanionItemDto> _companions;
  @override
  List<RecommendedCompanionItemDto> get companions {
    if (_companions is EqualUnmodifiableListView) return _companions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_companions);
  }

  @override
  String toString() {
    return 'RecommendedCompanionResponseDto(requestId: $requestId, sessionId: $sessionId, algo: $algo, companions: $companions)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecommendedCompanionResponseDtoImpl &&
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
  _$$RecommendedCompanionResponseDtoImplCopyWith<
          _$RecommendedCompanionResponseDtoImpl>
      get copyWith => __$$RecommendedCompanionResponseDtoImplCopyWithImpl<
          _$RecommendedCompanionResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RecommendedCompanionResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _RecommendedCompanionResponseDto
    implements RecommendedCompanionResponseDto {
  const factory _RecommendedCompanionResponseDto(
          {@JsonKey(name: 'request_id') required final String requestId,
          @JsonKey(name: 'session_id') required final String sessionId,
          required final String algo,
          required final List<RecommendedCompanionItemDto> companions}) =
      _$RecommendedCompanionResponseDtoImpl;

  factory _RecommendedCompanionResponseDto.fromJson(Map<String, dynamic> json) =
      _$RecommendedCompanionResponseDtoImpl.fromJson;

  @override
  @JsonKey(name: 'request_id')
  String get requestId;
  @override
  @JsonKey(name: 'session_id')
  String get sessionId;
  @override
  String get algo;
  @override
  List<RecommendedCompanionItemDto> get companions;
  @override
  @JsonKey(ignore: true)
  _$$RecommendedCompanionResponseDtoImplCopyWith<
          _$RecommendedCompanionResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
