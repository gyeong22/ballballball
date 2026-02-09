// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ticket_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TicketDto _$TicketDtoFromJson(Map<String, dynamic> json) {
  return _TicketDto.fromJson(json);
}

/// @nodoc
mixin _$TicketDto {
  int get attendanceId => throw _privateConstructorUsedError;
  String get verificationId => throw _privateConstructorUsedError;
  String get gameAt => throw _privateConstructorUsedError;
  String? get stadium => throw _privateConstructorUsedError;
  String? get homeTeam => throw _privateConstructorUsedError;
  String? get awayTeam => throw _privateConstructorUsedError;
  String get seat => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TicketDtoCopyWith<TicketDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TicketDtoCopyWith<$Res> {
  factory $TicketDtoCopyWith(TicketDto value, $Res Function(TicketDto) then) =
      _$TicketDtoCopyWithImpl<$Res, TicketDto>;
  @useResult
  $Res call(
      {int attendanceId,
      String verificationId,
      String gameAt,
      String? stadium,
      String? homeTeam,
      String? awayTeam,
      String seat});
}

/// @nodoc
class _$TicketDtoCopyWithImpl<$Res, $Val extends TicketDto>
    implements $TicketDtoCopyWith<$Res> {
  _$TicketDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? attendanceId = null,
    Object? verificationId = null,
    Object? gameAt = null,
    Object? stadium = freezed,
    Object? homeTeam = freezed,
    Object? awayTeam = freezed,
    Object? seat = null,
  }) {
    return _then(_value.copyWith(
      attendanceId: null == attendanceId
          ? _value.attendanceId
          : attendanceId // ignore: cast_nullable_to_non_nullable
              as int,
      verificationId: null == verificationId
          ? _value.verificationId
          : verificationId // ignore: cast_nullable_to_non_nullable
              as String,
      gameAt: null == gameAt
          ? _value.gameAt
          : gameAt // ignore: cast_nullable_to_non_nullable
              as String,
      stadium: freezed == stadium
          ? _value.stadium
          : stadium // ignore: cast_nullable_to_non_nullable
              as String?,
      homeTeam: freezed == homeTeam
          ? _value.homeTeam
          : homeTeam // ignore: cast_nullable_to_non_nullable
              as String?,
      awayTeam: freezed == awayTeam
          ? _value.awayTeam
          : awayTeam // ignore: cast_nullable_to_non_nullable
              as String?,
      seat: null == seat
          ? _value.seat
          : seat // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TicketDtoImplCopyWith<$Res>
    implements $TicketDtoCopyWith<$Res> {
  factory _$$TicketDtoImplCopyWith(
          _$TicketDtoImpl value, $Res Function(_$TicketDtoImpl) then) =
      __$$TicketDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int attendanceId,
      String verificationId,
      String gameAt,
      String? stadium,
      String? homeTeam,
      String? awayTeam,
      String seat});
}

/// @nodoc
class __$$TicketDtoImplCopyWithImpl<$Res>
    extends _$TicketDtoCopyWithImpl<$Res, _$TicketDtoImpl>
    implements _$$TicketDtoImplCopyWith<$Res> {
  __$$TicketDtoImplCopyWithImpl(
      _$TicketDtoImpl _value, $Res Function(_$TicketDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? attendanceId = null,
    Object? verificationId = null,
    Object? gameAt = null,
    Object? stadium = freezed,
    Object? homeTeam = freezed,
    Object? awayTeam = freezed,
    Object? seat = null,
  }) {
    return _then(_$TicketDtoImpl(
      attendanceId: null == attendanceId
          ? _value.attendanceId
          : attendanceId // ignore: cast_nullable_to_non_nullable
              as int,
      verificationId: null == verificationId
          ? _value.verificationId
          : verificationId // ignore: cast_nullable_to_non_nullable
              as String,
      gameAt: null == gameAt
          ? _value.gameAt
          : gameAt // ignore: cast_nullable_to_non_nullable
              as String,
      stadium: freezed == stadium
          ? _value.stadium
          : stadium // ignore: cast_nullable_to_non_nullable
              as String?,
      homeTeam: freezed == homeTeam
          ? _value.homeTeam
          : homeTeam // ignore: cast_nullable_to_non_nullable
              as String?,
      awayTeam: freezed == awayTeam
          ? _value.awayTeam
          : awayTeam // ignore: cast_nullable_to_non_nullable
              as String?,
      seat: null == seat
          ? _value.seat
          : seat // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TicketDtoImpl implements _TicketDto {
  const _$TicketDtoImpl(
      {required this.attendanceId,
      required this.verificationId,
      required this.gameAt,
      this.stadium,
      this.homeTeam,
      this.awayTeam,
      required this.seat});

  factory _$TicketDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$TicketDtoImplFromJson(json);

  @override
  final int attendanceId;
  @override
  final String verificationId;
  @override
  final String gameAt;
  @override
  final String? stadium;
  @override
  final String? homeTeam;
  @override
  final String? awayTeam;
  @override
  final String seat;

  @override
  String toString() {
    return 'TicketDto(attendanceId: $attendanceId, verificationId: $verificationId, gameAt: $gameAt, stadium: $stadium, homeTeam: $homeTeam, awayTeam: $awayTeam, seat: $seat)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TicketDtoImpl &&
            (identical(other.attendanceId, attendanceId) ||
                other.attendanceId == attendanceId) &&
            (identical(other.verificationId, verificationId) ||
                other.verificationId == verificationId) &&
            (identical(other.gameAt, gameAt) || other.gameAt == gameAt) &&
            (identical(other.stadium, stadium) || other.stadium == stadium) &&
            (identical(other.homeTeam, homeTeam) ||
                other.homeTeam == homeTeam) &&
            (identical(other.awayTeam, awayTeam) ||
                other.awayTeam == awayTeam) &&
            (identical(other.seat, seat) || other.seat == seat));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, attendanceId, verificationId,
      gameAt, stadium, homeTeam, awayTeam, seat);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TicketDtoImplCopyWith<_$TicketDtoImpl> get copyWith =>
      __$$TicketDtoImplCopyWithImpl<_$TicketDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TicketDtoImplToJson(
      this,
    );
  }
}

abstract class _TicketDto implements TicketDto {
  const factory _TicketDto(
      {required final int attendanceId,
      required final String verificationId,
      required final String gameAt,
      final String? stadium,
      final String? homeTeam,
      final String? awayTeam,
      required final String seat}) = _$TicketDtoImpl;

  factory _TicketDto.fromJson(Map<String, dynamic> json) =
      _$TicketDtoImpl.fromJson;

  @override
  int get attendanceId;
  @override
  String get verificationId;
  @override
  String get gameAt;
  @override
  String? get stadium;
  @override
  String? get homeTeam;
  @override
  String? get awayTeam;
  @override
  String get seat;
  @override
  @JsonKey(ignore: true)
  _$$TicketDtoImplCopyWith<_$TicketDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TicketListResponseDto _$TicketListResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _TicketListResponseDto.fromJson(json);
}

/// @nodoc
mixin _$TicketListResponseDto {
  List<TicketDto> get tickets => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TicketListResponseDtoCopyWith<TicketListResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TicketListResponseDtoCopyWith<$Res> {
  factory $TicketListResponseDtoCopyWith(TicketListResponseDto value,
          $Res Function(TicketListResponseDto) then) =
      _$TicketListResponseDtoCopyWithImpl<$Res, TicketListResponseDto>;
  @useResult
  $Res call({List<TicketDto> tickets});
}

/// @nodoc
class _$TicketListResponseDtoCopyWithImpl<$Res,
        $Val extends TicketListResponseDto>
    implements $TicketListResponseDtoCopyWith<$Res> {
  _$TicketListResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tickets = null,
  }) {
    return _then(_value.copyWith(
      tickets: null == tickets
          ? _value.tickets
          : tickets // ignore: cast_nullable_to_non_nullable
              as List<TicketDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TicketListResponseDtoImplCopyWith<$Res>
    implements $TicketListResponseDtoCopyWith<$Res> {
  factory _$$TicketListResponseDtoImplCopyWith(
          _$TicketListResponseDtoImpl value,
          $Res Function(_$TicketListResponseDtoImpl) then) =
      __$$TicketListResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<TicketDto> tickets});
}

/// @nodoc
class __$$TicketListResponseDtoImplCopyWithImpl<$Res>
    extends _$TicketListResponseDtoCopyWithImpl<$Res,
        _$TicketListResponseDtoImpl>
    implements _$$TicketListResponseDtoImplCopyWith<$Res> {
  __$$TicketListResponseDtoImplCopyWithImpl(_$TicketListResponseDtoImpl _value,
      $Res Function(_$TicketListResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tickets = null,
  }) {
    return _then(_$TicketListResponseDtoImpl(
      tickets: null == tickets
          ? _value._tickets
          : tickets // ignore: cast_nullable_to_non_nullable
              as List<TicketDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TicketListResponseDtoImpl implements _TicketListResponseDto {
  const _$TicketListResponseDtoImpl({required final List<TicketDto> tickets})
      : _tickets = tickets;

  factory _$TicketListResponseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$TicketListResponseDtoImplFromJson(json);

  final List<TicketDto> _tickets;
  @override
  List<TicketDto> get tickets {
    if (_tickets is EqualUnmodifiableListView) return _tickets;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tickets);
  }

  @override
  String toString() {
    return 'TicketListResponseDto(tickets: $tickets)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TicketListResponseDtoImpl &&
            const DeepCollectionEquality().equals(other._tickets, _tickets));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_tickets));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TicketListResponseDtoImplCopyWith<_$TicketListResponseDtoImpl>
      get copyWith => __$$TicketListResponseDtoImplCopyWithImpl<
          _$TicketListResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TicketListResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _TicketListResponseDto implements TicketListResponseDto {
  const factory _TicketListResponseDto(
      {required final List<TicketDto> tickets}) = _$TicketListResponseDtoImpl;

  factory _TicketListResponseDto.fromJson(Map<String, dynamic> json) =
      _$TicketListResponseDtoImpl.fromJson;

  @override
  List<TicketDto> get tickets;
  @override
  @JsonKey(ignore: true)
  _$$TicketListResponseDtoImplCopyWith<_$TicketListResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
