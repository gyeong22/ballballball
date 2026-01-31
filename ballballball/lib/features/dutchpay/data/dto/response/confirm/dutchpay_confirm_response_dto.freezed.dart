// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dutchpay_confirm_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DutchpayConfirmResponseDto _$DutchpayConfirmResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _DutchpayConfirmResponseDto.fromJson(json);
}

/// @nodoc
mixin _$DutchpayConfirmResponseDto {
  String get paymentStatus => throw _privateConstructorUsedError;
  String get dutchpayStatus => throw _privateConstructorUsedError;
  String? get approvedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DutchpayConfirmResponseDtoCopyWith<DutchpayConfirmResponseDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DutchpayConfirmResponseDtoCopyWith<$Res> {
  factory $DutchpayConfirmResponseDtoCopyWith(DutchpayConfirmResponseDto value,
          $Res Function(DutchpayConfirmResponseDto) then) =
      _$DutchpayConfirmResponseDtoCopyWithImpl<$Res,
          DutchpayConfirmResponseDto>;
  @useResult
  $Res call({String paymentStatus, String dutchpayStatus, String? approvedAt});
}

/// @nodoc
class _$DutchpayConfirmResponseDtoCopyWithImpl<$Res,
        $Val extends DutchpayConfirmResponseDto>
    implements $DutchpayConfirmResponseDtoCopyWith<$Res> {
  _$DutchpayConfirmResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? paymentStatus = null,
    Object? dutchpayStatus = null,
    Object? approvedAt = freezed,
  }) {
    return _then(_value.copyWith(
      paymentStatus: null == paymentStatus
          ? _value.paymentStatus
          : paymentStatus // ignore: cast_nullable_to_non_nullable
              as String,
      dutchpayStatus: null == dutchpayStatus
          ? _value.dutchpayStatus
          : dutchpayStatus // ignore: cast_nullable_to_non_nullable
              as String,
      approvedAt: freezed == approvedAt
          ? _value.approvedAt
          : approvedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DutchpayConfirmResponseDtoImplCopyWith<$Res>
    implements $DutchpayConfirmResponseDtoCopyWith<$Res> {
  factory _$$DutchpayConfirmResponseDtoImplCopyWith(
          _$DutchpayConfirmResponseDtoImpl value,
          $Res Function(_$DutchpayConfirmResponseDtoImpl) then) =
      __$$DutchpayConfirmResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String paymentStatus, String dutchpayStatus, String? approvedAt});
}

/// @nodoc
class __$$DutchpayConfirmResponseDtoImplCopyWithImpl<$Res>
    extends _$DutchpayConfirmResponseDtoCopyWithImpl<$Res,
        _$DutchpayConfirmResponseDtoImpl>
    implements _$$DutchpayConfirmResponseDtoImplCopyWith<$Res> {
  __$$DutchpayConfirmResponseDtoImplCopyWithImpl(
      _$DutchpayConfirmResponseDtoImpl _value,
      $Res Function(_$DutchpayConfirmResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? paymentStatus = null,
    Object? dutchpayStatus = null,
    Object? approvedAt = freezed,
  }) {
    return _then(_$DutchpayConfirmResponseDtoImpl(
      paymentStatus: null == paymentStatus
          ? _value.paymentStatus
          : paymentStatus // ignore: cast_nullable_to_non_nullable
              as String,
      dutchpayStatus: null == dutchpayStatus
          ? _value.dutchpayStatus
          : dutchpayStatus // ignore: cast_nullable_to_non_nullable
              as String,
      approvedAt: freezed == approvedAt
          ? _value.approvedAt
          : approvedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DutchpayConfirmResponseDtoImpl implements _DutchpayConfirmResponseDto {
  const _$DutchpayConfirmResponseDtoImpl(
      {required this.paymentStatus,
      required this.dutchpayStatus,
      this.approvedAt});

  factory _$DutchpayConfirmResponseDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$DutchpayConfirmResponseDtoImplFromJson(json);

  @override
  final String paymentStatus;
  @override
  final String dutchpayStatus;
  @override
  final String? approvedAt;

  @override
  String toString() {
    return 'DutchpayConfirmResponseDto(paymentStatus: $paymentStatus, dutchpayStatus: $dutchpayStatus, approvedAt: $approvedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DutchpayConfirmResponseDtoImpl &&
            (identical(other.paymentStatus, paymentStatus) ||
                other.paymentStatus == paymentStatus) &&
            (identical(other.dutchpayStatus, dutchpayStatus) ||
                other.dutchpayStatus == dutchpayStatus) &&
            (identical(other.approvedAt, approvedAt) ||
                other.approvedAt == approvedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, paymentStatus, dutchpayStatus, approvedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DutchpayConfirmResponseDtoImplCopyWith<_$DutchpayConfirmResponseDtoImpl>
      get copyWith => __$$DutchpayConfirmResponseDtoImplCopyWithImpl<
          _$DutchpayConfirmResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DutchpayConfirmResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _DutchpayConfirmResponseDto
    implements DutchpayConfirmResponseDto {
  const factory _DutchpayConfirmResponseDto(
      {required final String paymentStatus,
      required final String dutchpayStatus,
      final String? approvedAt}) = _$DutchpayConfirmResponseDtoImpl;

  factory _DutchpayConfirmResponseDto.fromJson(Map<String, dynamic> json) =
      _$DutchpayConfirmResponseDtoImpl.fromJson;

  @override
  String get paymentStatus;
  @override
  String get dutchpayStatus;
  @override
  String? get approvedAt;
  @override
  @JsonKey(ignore: true)
  _$$DutchpayConfirmResponseDtoImplCopyWith<_$DutchpayConfirmResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
