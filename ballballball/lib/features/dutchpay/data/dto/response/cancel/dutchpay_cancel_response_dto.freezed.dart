// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dutchpay_cancel_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DutchpayCancelResponseDto _$DutchpayCancelResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _DutchpayCancelResponseDto.fromJson(json);
}

/// @nodoc
mixin _$DutchpayCancelResponseDto {
  int get dutchpayId => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  DutchpayRefundSummaryDto get refundSummary =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DutchpayCancelResponseDtoCopyWith<DutchpayCancelResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DutchpayCancelResponseDtoCopyWith<$Res> {
  factory $DutchpayCancelResponseDtoCopyWith(DutchpayCancelResponseDto value,
          $Res Function(DutchpayCancelResponseDto) then) =
      _$DutchpayCancelResponseDtoCopyWithImpl<$Res, DutchpayCancelResponseDto>;
  @useResult
  $Res call(
      {int dutchpayId, String status, DutchpayRefundSummaryDto refundSummary});

  $DutchpayRefundSummaryDtoCopyWith<$Res> get refundSummary;
}

/// @nodoc
class _$DutchpayCancelResponseDtoCopyWithImpl<$Res,
        $Val extends DutchpayCancelResponseDto>
    implements $DutchpayCancelResponseDtoCopyWith<$Res> {
  _$DutchpayCancelResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dutchpayId = null,
    Object? status = null,
    Object? refundSummary = null,
  }) {
    return _then(_value.copyWith(
      dutchpayId: null == dutchpayId
          ? _value.dutchpayId
          : dutchpayId // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      refundSummary: null == refundSummary
          ? _value.refundSummary
          : refundSummary // ignore: cast_nullable_to_non_nullable
              as DutchpayRefundSummaryDto,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $DutchpayRefundSummaryDtoCopyWith<$Res> get refundSummary {
    return $DutchpayRefundSummaryDtoCopyWith<$Res>(_value.refundSummary,
        (value) {
      return _then(_value.copyWith(refundSummary: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DutchpayCancelResponseDtoImplCopyWith<$Res>
    implements $DutchpayCancelResponseDtoCopyWith<$Res> {
  factory _$$DutchpayCancelResponseDtoImplCopyWith(
          _$DutchpayCancelResponseDtoImpl value,
          $Res Function(_$DutchpayCancelResponseDtoImpl) then) =
      __$$DutchpayCancelResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int dutchpayId, String status, DutchpayRefundSummaryDto refundSummary});

  @override
  $DutchpayRefundSummaryDtoCopyWith<$Res> get refundSummary;
}

/// @nodoc
class __$$DutchpayCancelResponseDtoImplCopyWithImpl<$Res>
    extends _$DutchpayCancelResponseDtoCopyWithImpl<$Res,
        _$DutchpayCancelResponseDtoImpl>
    implements _$$DutchpayCancelResponseDtoImplCopyWith<$Res> {
  __$$DutchpayCancelResponseDtoImplCopyWithImpl(
      _$DutchpayCancelResponseDtoImpl _value,
      $Res Function(_$DutchpayCancelResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dutchpayId = null,
    Object? status = null,
    Object? refundSummary = null,
  }) {
    return _then(_$DutchpayCancelResponseDtoImpl(
      dutchpayId: null == dutchpayId
          ? _value.dutchpayId
          : dutchpayId // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      refundSummary: null == refundSummary
          ? _value.refundSummary
          : refundSummary // ignore: cast_nullable_to_non_nullable
              as DutchpayRefundSummaryDto,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DutchpayCancelResponseDtoImpl implements _DutchpayCancelResponseDto {
  const _$DutchpayCancelResponseDtoImpl(
      {required this.dutchpayId,
      required this.status,
      required this.refundSummary});

  factory _$DutchpayCancelResponseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$DutchpayCancelResponseDtoImplFromJson(json);

  @override
  final int dutchpayId;
  @override
  final String status;
  @override
  final DutchpayRefundSummaryDto refundSummary;

  @override
  String toString() {
    return 'DutchpayCancelResponseDto(dutchpayId: $dutchpayId, status: $status, refundSummary: $refundSummary)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DutchpayCancelResponseDtoImpl &&
            (identical(other.dutchpayId, dutchpayId) ||
                other.dutchpayId == dutchpayId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.refundSummary, refundSummary) ||
                other.refundSummary == refundSummary));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, dutchpayId, status, refundSummary);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DutchpayCancelResponseDtoImplCopyWith<_$DutchpayCancelResponseDtoImpl>
      get copyWith => __$$DutchpayCancelResponseDtoImplCopyWithImpl<
          _$DutchpayCancelResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DutchpayCancelResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _DutchpayCancelResponseDto implements DutchpayCancelResponseDto {
  const factory _DutchpayCancelResponseDto(
          {required final int dutchpayId,
          required final String status,
          required final DutchpayRefundSummaryDto refundSummary}) =
      _$DutchpayCancelResponseDtoImpl;

  factory _DutchpayCancelResponseDto.fromJson(Map<String, dynamic> json) =
      _$DutchpayCancelResponseDtoImpl.fromJson;

  @override
  int get dutchpayId;
  @override
  String get status;
  @override
  DutchpayRefundSummaryDto get refundSummary;
  @override
  @JsonKey(ignore: true)
  _$$DutchpayCancelResponseDtoImplCopyWith<_$DutchpayCancelResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

DutchpayRefundSummaryDto _$DutchpayRefundSummaryDtoFromJson(
    Map<String, dynamic> json) {
  return _DutchpayRefundSummaryDto.fromJson(json);
}

/// @nodoc
mixin _$DutchpayRefundSummaryDto {
  int get targetCount => throw _privateConstructorUsedError;
  int get canceledCount => throw _privateConstructorUsedError;
  int get failedCount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DutchpayRefundSummaryDtoCopyWith<DutchpayRefundSummaryDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DutchpayRefundSummaryDtoCopyWith<$Res> {
  factory $DutchpayRefundSummaryDtoCopyWith(DutchpayRefundSummaryDto value,
          $Res Function(DutchpayRefundSummaryDto) then) =
      _$DutchpayRefundSummaryDtoCopyWithImpl<$Res, DutchpayRefundSummaryDto>;
  @useResult
  $Res call({int targetCount, int canceledCount, int failedCount});
}

/// @nodoc
class _$DutchpayRefundSummaryDtoCopyWithImpl<$Res,
        $Val extends DutchpayRefundSummaryDto>
    implements $DutchpayRefundSummaryDtoCopyWith<$Res> {
  _$DutchpayRefundSummaryDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? targetCount = null,
    Object? canceledCount = null,
    Object? failedCount = null,
  }) {
    return _then(_value.copyWith(
      targetCount: null == targetCount
          ? _value.targetCount
          : targetCount // ignore: cast_nullable_to_non_nullable
              as int,
      canceledCount: null == canceledCount
          ? _value.canceledCount
          : canceledCount // ignore: cast_nullable_to_non_nullable
              as int,
      failedCount: null == failedCount
          ? _value.failedCount
          : failedCount // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DutchpayRefundSummaryDtoImplCopyWith<$Res>
    implements $DutchpayRefundSummaryDtoCopyWith<$Res> {
  factory _$$DutchpayRefundSummaryDtoImplCopyWith(
          _$DutchpayRefundSummaryDtoImpl value,
          $Res Function(_$DutchpayRefundSummaryDtoImpl) then) =
      __$$DutchpayRefundSummaryDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int targetCount, int canceledCount, int failedCount});
}

/// @nodoc
class __$$DutchpayRefundSummaryDtoImplCopyWithImpl<$Res>
    extends _$DutchpayRefundSummaryDtoCopyWithImpl<$Res,
        _$DutchpayRefundSummaryDtoImpl>
    implements _$$DutchpayRefundSummaryDtoImplCopyWith<$Res> {
  __$$DutchpayRefundSummaryDtoImplCopyWithImpl(
      _$DutchpayRefundSummaryDtoImpl _value,
      $Res Function(_$DutchpayRefundSummaryDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? targetCount = null,
    Object? canceledCount = null,
    Object? failedCount = null,
  }) {
    return _then(_$DutchpayRefundSummaryDtoImpl(
      targetCount: null == targetCount
          ? _value.targetCount
          : targetCount // ignore: cast_nullable_to_non_nullable
              as int,
      canceledCount: null == canceledCount
          ? _value.canceledCount
          : canceledCount // ignore: cast_nullable_to_non_nullable
              as int,
      failedCount: null == failedCount
          ? _value.failedCount
          : failedCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DutchpayRefundSummaryDtoImpl implements _DutchpayRefundSummaryDto {
  const _$DutchpayRefundSummaryDtoImpl(
      {required this.targetCount,
      required this.canceledCount,
      required this.failedCount});

  factory _$DutchpayRefundSummaryDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$DutchpayRefundSummaryDtoImplFromJson(json);

  @override
  final int targetCount;
  @override
  final int canceledCount;
  @override
  final int failedCount;

  @override
  String toString() {
    return 'DutchpayRefundSummaryDto(targetCount: $targetCount, canceledCount: $canceledCount, failedCount: $failedCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DutchpayRefundSummaryDtoImpl &&
            (identical(other.targetCount, targetCount) ||
                other.targetCount == targetCount) &&
            (identical(other.canceledCount, canceledCount) ||
                other.canceledCount == canceledCount) &&
            (identical(other.failedCount, failedCount) ||
                other.failedCount == failedCount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, targetCount, canceledCount, failedCount);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DutchpayRefundSummaryDtoImplCopyWith<_$DutchpayRefundSummaryDtoImpl>
      get copyWith => __$$DutchpayRefundSummaryDtoImplCopyWithImpl<
          _$DutchpayRefundSummaryDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DutchpayRefundSummaryDtoImplToJson(
      this,
    );
  }
}

abstract class _DutchpayRefundSummaryDto implements DutchpayRefundSummaryDto {
  const factory _DutchpayRefundSummaryDto(
      {required final int targetCount,
      required final int canceledCount,
      required final int failedCount}) = _$DutchpayRefundSummaryDtoImpl;

  factory _DutchpayRefundSummaryDto.fromJson(Map<String, dynamic> json) =
      _$DutchpayRefundSummaryDtoImpl.fromJson;

  @override
  int get targetCount;
  @override
  int get canceledCount;
  @override
  int get failedCount;
  @override
  @JsonKey(ignore: true)
  _$$DutchpayRefundSummaryDtoImplCopyWith<_$DutchpayRefundSummaryDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
