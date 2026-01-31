// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dutchpay_confirm_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DutchpayConfirmRequestDto _$DutchpayConfirmRequestDtoFromJson(
    Map<String, dynamic> json) {
  return _DutchpayConfirmRequestDto.fromJson(json);
}

/// @nodoc
mixin _$DutchpayConfirmRequestDto {
  String get paymentKey => throw _privateConstructorUsedError;
  String get orderId => throw _privateConstructorUsedError;
  int get amount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DutchpayConfirmRequestDtoCopyWith<DutchpayConfirmRequestDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DutchpayConfirmRequestDtoCopyWith<$Res> {
  factory $DutchpayConfirmRequestDtoCopyWith(DutchpayConfirmRequestDto value,
          $Res Function(DutchpayConfirmRequestDto) then) =
      _$DutchpayConfirmRequestDtoCopyWithImpl<$Res, DutchpayConfirmRequestDto>;
  @useResult
  $Res call({String paymentKey, String orderId, int amount});
}

/// @nodoc
class _$DutchpayConfirmRequestDtoCopyWithImpl<$Res,
        $Val extends DutchpayConfirmRequestDto>
    implements $DutchpayConfirmRequestDtoCopyWith<$Res> {
  _$DutchpayConfirmRequestDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? paymentKey = null,
    Object? orderId = null,
    Object? amount = null,
  }) {
    return _then(_value.copyWith(
      paymentKey: null == paymentKey
          ? _value.paymentKey
          : paymentKey // ignore: cast_nullable_to_non_nullable
              as String,
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DutchpayConfirmRequestDtoImplCopyWith<$Res>
    implements $DutchpayConfirmRequestDtoCopyWith<$Res> {
  factory _$$DutchpayConfirmRequestDtoImplCopyWith(
          _$DutchpayConfirmRequestDtoImpl value,
          $Res Function(_$DutchpayConfirmRequestDtoImpl) then) =
      __$$DutchpayConfirmRequestDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String paymentKey, String orderId, int amount});
}

/// @nodoc
class __$$DutchpayConfirmRequestDtoImplCopyWithImpl<$Res>
    extends _$DutchpayConfirmRequestDtoCopyWithImpl<$Res,
        _$DutchpayConfirmRequestDtoImpl>
    implements _$$DutchpayConfirmRequestDtoImplCopyWith<$Res> {
  __$$DutchpayConfirmRequestDtoImplCopyWithImpl(
      _$DutchpayConfirmRequestDtoImpl _value,
      $Res Function(_$DutchpayConfirmRequestDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? paymentKey = null,
    Object? orderId = null,
    Object? amount = null,
  }) {
    return _then(_$DutchpayConfirmRequestDtoImpl(
      paymentKey: null == paymentKey
          ? _value.paymentKey
          : paymentKey // ignore: cast_nullable_to_non_nullable
              as String,
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DutchpayConfirmRequestDtoImpl implements _DutchpayConfirmRequestDto {
  const _$DutchpayConfirmRequestDtoImpl(
      {required this.paymentKey, required this.orderId, required this.amount});

  factory _$DutchpayConfirmRequestDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$DutchpayConfirmRequestDtoImplFromJson(json);

  @override
  final String paymentKey;
  @override
  final String orderId;
  @override
  final int amount;

  @override
  String toString() {
    return 'DutchpayConfirmRequestDto(paymentKey: $paymentKey, orderId: $orderId, amount: $amount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DutchpayConfirmRequestDtoImpl &&
            (identical(other.paymentKey, paymentKey) ||
                other.paymentKey == paymentKey) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, paymentKey, orderId, amount);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DutchpayConfirmRequestDtoImplCopyWith<_$DutchpayConfirmRequestDtoImpl>
      get copyWith => __$$DutchpayConfirmRequestDtoImplCopyWithImpl<
          _$DutchpayConfirmRequestDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DutchpayConfirmRequestDtoImplToJson(
      this,
    );
  }
}

abstract class _DutchpayConfirmRequestDto implements DutchpayConfirmRequestDto {
  const factory _DutchpayConfirmRequestDto(
      {required final String paymentKey,
      required final String orderId,
      required final int amount}) = _$DutchpayConfirmRequestDtoImpl;

  factory _DutchpayConfirmRequestDto.fromJson(Map<String, dynamic> json) =
      _$DutchpayConfirmRequestDtoImpl.fromJson;

  @override
  String get paymentKey;
  @override
  String get orderId;
  @override
  int get amount;
  @override
  @JsonKey(ignore: true)
  _$$DutchpayConfirmRequestDtoImplCopyWith<_$DutchpayConfirmRequestDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
