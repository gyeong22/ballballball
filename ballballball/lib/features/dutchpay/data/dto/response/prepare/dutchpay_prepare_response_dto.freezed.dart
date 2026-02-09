// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dutchpay_prepare_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DutchpayPrepareResponseDto _$DutchpayPrepareResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _DutchpayPrepareResponseDto.fromJson(json);
}

/// @nodoc
mixin _$DutchpayPrepareResponseDto {
  String get orderId => throw _privateConstructorUsedError;
  int get amount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DutchpayPrepareResponseDtoCopyWith<DutchpayPrepareResponseDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DutchpayPrepareResponseDtoCopyWith<$Res> {
  factory $DutchpayPrepareResponseDtoCopyWith(DutchpayPrepareResponseDto value,
          $Res Function(DutchpayPrepareResponseDto) then) =
      _$DutchpayPrepareResponseDtoCopyWithImpl<$Res,
          DutchpayPrepareResponseDto>;
  @useResult
  $Res call({String orderId, int amount});
}

/// @nodoc
class _$DutchpayPrepareResponseDtoCopyWithImpl<$Res,
        $Val extends DutchpayPrepareResponseDto>
    implements $DutchpayPrepareResponseDtoCopyWith<$Res> {
  _$DutchpayPrepareResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderId = null,
    Object? amount = null,
  }) {
    return _then(_value.copyWith(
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
abstract class _$$DutchpayPrepareResponseDtoImplCopyWith<$Res>
    implements $DutchpayPrepareResponseDtoCopyWith<$Res> {
  factory _$$DutchpayPrepareResponseDtoImplCopyWith(
          _$DutchpayPrepareResponseDtoImpl value,
          $Res Function(_$DutchpayPrepareResponseDtoImpl) then) =
      __$$DutchpayPrepareResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String orderId, int amount});
}

/// @nodoc
class __$$DutchpayPrepareResponseDtoImplCopyWithImpl<$Res>
    extends _$DutchpayPrepareResponseDtoCopyWithImpl<$Res,
        _$DutchpayPrepareResponseDtoImpl>
    implements _$$DutchpayPrepareResponseDtoImplCopyWith<$Res> {
  __$$DutchpayPrepareResponseDtoImplCopyWithImpl(
      _$DutchpayPrepareResponseDtoImpl _value,
      $Res Function(_$DutchpayPrepareResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? orderId = null,
    Object? amount = null,
  }) {
    return _then(_$DutchpayPrepareResponseDtoImpl(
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
class _$DutchpayPrepareResponseDtoImpl implements _DutchpayPrepareResponseDto {
  const _$DutchpayPrepareResponseDtoImpl(
      {required this.orderId, required this.amount});

  factory _$DutchpayPrepareResponseDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$DutchpayPrepareResponseDtoImplFromJson(json);

  @override
  final String orderId;
  @override
  final int amount;

  @override
  String toString() {
    return 'DutchpayPrepareResponseDto(orderId: $orderId, amount: $amount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DutchpayPrepareResponseDtoImpl &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, orderId, amount);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DutchpayPrepareResponseDtoImplCopyWith<_$DutchpayPrepareResponseDtoImpl>
      get copyWith => __$$DutchpayPrepareResponseDtoImplCopyWithImpl<
          _$DutchpayPrepareResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DutchpayPrepareResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _DutchpayPrepareResponseDto
    implements DutchpayPrepareResponseDto {
  const factory _DutchpayPrepareResponseDto(
      {required final String orderId,
      required final int amount}) = _$DutchpayPrepareResponseDtoImpl;

  factory _DutchpayPrepareResponseDto.fromJson(Map<String, dynamic> json) =
      _$DutchpayPrepareResponseDtoImpl.fromJson;

  @override
  String get orderId;
  @override
  int get amount;
  @override
  @JsonKey(ignore: true)
  _$$DutchpayPrepareResponseDtoImplCopyWith<_$DutchpayPrepareResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
