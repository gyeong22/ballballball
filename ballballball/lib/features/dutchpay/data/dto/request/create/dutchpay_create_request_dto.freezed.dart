// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dutchpay_create_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DutchpayCreateRequestDto _$DutchpayCreateRequestDtoFromJson(
    Map<String, dynamic> json) {
  return _DutchpayCreateRequestDto.fromJson(json);
}

/// @nodoc
mixin _$DutchpayCreateRequestDto {
  String get title => throw _privateConstructorUsedError;
  String? get expiresAt => throw _privateConstructorUsedError;
  List<DutchpayPaymentRequestDto> get payments =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DutchpayCreateRequestDtoCopyWith<DutchpayCreateRequestDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DutchpayCreateRequestDtoCopyWith<$Res> {
  factory $DutchpayCreateRequestDtoCopyWith(DutchpayCreateRequestDto value,
          $Res Function(DutchpayCreateRequestDto) then) =
      _$DutchpayCreateRequestDtoCopyWithImpl<$Res, DutchpayCreateRequestDto>;
  @useResult
  $Res call(
      {String title,
      String? expiresAt,
      List<DutchpayPaymentRequestDto> payments});
}

/// @nodoc
class _$DutchpayCreateRequestDtoCopyWithImpl<$Res,
        $Val extends DutchpayCreateRequestDto>
    implements $DutchpayCreateRequestDtoCopyWith<$Res> {
  _$DutchpayCreateRequestDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? expiresAt = freezed,
    Object? payments = null,
  }) {
    return _then(_value.copyWith(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      expiresAt: freezed == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as String?,
      payments: null == payments
          ? _value.payments
          : payments // ignore: cast_nullable_to_non_nullable
              as List<DutchpayPaymentRequestDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DutchpayCreateRequestDtoImplCopyWith<$Res>
    implements $DutchpayCreateRequestDtoCopyWith<$Res> {
  factory _$$DutchpayCreateRequestDtoImplCopyWith(
          _$DutchpayCreateRequestDtoImpl value,
          $Res Function(_$DutchpayCreateRequestDtoImpl) then) =
      __$$DutchpayCreateRequestDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String title,
      String? expiresAt,
      List<DutchpayPaymentRequestDto> payments});
}

/// @nodoc
class __$$DutchpayCreateRequestDtoImplCopyWithImpl<$Res>
    extends _$DutchpayCreateRequestDtoCopyWithImpl<$Res,
        _$DutchpayCreateRequestDtoImpl>
    implements _$$DutchpayCreateRequestDtoImplCopyWith<$Res> {
  __$$DutchpayCreateRequestDtoImplCopyWithImpl(
      _$DutchpayCreateRequestDtoImpl _value,
      $Res Function(_$DutchpayCreateRequestDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? expiresAt = freezed,
    Object? payments = null,
  }) {
    return _then(_$DutchpayCreateRequestDtoImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      expiresAt: freezed == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as String?,
      payments: null == payments
          ? _value._payments
          : payments // ignore: cast_nullable_to_non_nullable
              as List<DutchpayPaymentRequestDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DutchpayCreateRequestDtoImpl implements _DutchpayCreateRequestDto {
  const _$DutchpayCreateRequestDtoImpl(
      {required this.title,
      this.expiresAt,
      required final List<DutchpayPaymentRequestDto> payments})
      : _payments = payments;

  factory _$DutchpayCreateRequestDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$DutchpayCreateRequestDtoImplFromJson(json);

  @override
  final String title;
  @override
  final String? expiresAt;
  final List<DutchpayPaymentRequestDto> _payments;
  @override
  List<DutchpayPaymentRequestDto> get payments {
    if (_payments is EqualUnmodifiableListView) return _payments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_payments);
  }

  @override
  String toString() {
    return 'DutchpayCreateRequestDto(title: $title, expiresAt: $expiresAt, payments: $payments)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DutchpayCreateRequestDtoImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            const DeepCollectionEquality().equals(other._payments, _payments));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, title, expiresAt,
      const DeepCollectionEquality().hash(_payments));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DutchpayCreateRequestDtoImplCopyWith<_$DutchpayCreateRequestDtoImpl>
      get copyWith => __$$DutchpayCreateRequestDtoImplCopyWithImpl<
          _$DutchpayCreateRequestDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DutchpayCreateRequestDtoImplToJson(
      this,
    );
  }
}

abstract class _DutchpayCreateRequestDto implements DutchpayCreateRequestDto {
  const factory _DutchpayCreateRequestDto(
          {required final String title,
          final String? expiresAt,
          required final List<DutchpayPaymentRequestDto> payments}) =
      _$DutchpayCreateRequestDtoImpl;

  factory _DutchpayCreateRequestDto.fromJson(Map<String, dynamic> json) =
      _$DutchpayCreateRequestDtoImpl.fromJson;

  @override
  String get title;
  @override
  String? get expiresAt;
  @override
  List<DutchpayPaymentRequestDto> get payments;
  @override
  @JsonKey(ignore: true)
  _$$DutchpayCreateRequestDtoImplCopyWith<_$DutchpayCreateRequestDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

DutchpayPaymentRequestDto _$DutchpayPaymentRequestDtoFromJson(
    Map<String, dynamic> json) {
  return _DutchpayPaymentRequestDto.fromJson(json);
}

/// @nodoc
mixin _$DutchpayPaymentRequestDto {
  int get userId => throw _privateConstructorUsedError;
  int get amount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DutchpayPaymentRequestDtoCopyWith<DutchpayPaymentRequestDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DutchpayPaymentRequestDtoCopyWith<$Res> {
  factory $DutchpayPaymentRequestDtoCopyWith(DutchpayPaymentRequestDto value,
          $Res Function(DutchpayPaymentRequestDto) then) =
      _$DutchpayPaymentRequestDtoCopyWithImpl<$Res, DutchpayPaymentRequestDto>;
  @useResult
  $Res call({int userId, int amount});
}

/// @nodoc
class _$DutchpayPaymentRequestDtoCopyWithImpl<$Res,
        $Val extends DutchpayPaymentRequestDto>
    implements $DutchpayPaymentRequestDtoCopyWith<$Res> {
  _$DutchpayPaymentRequestDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? amount = null,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DutchpayPaymentRequestDtoImplCopyWith<$Res>
    implements $DutchpayPaymentRequestDtoCopyWith<$Res> {
  factory _$$DutchpayPaymentRequestDtoImplCopyWith(
          _$DutchpayPaymentRequestDtoImpl value,
          $Res Function(_$DutchpayPaymentRequestDtoImpl) then) =
      __$$DutchpayPaymentRequestDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int userId, int amount});
}

/// @nodoc
class __$$DutchpayPaymentRequestDtoImplCopyWithImpl<$Res>
    extends _$DutchpayPaymentRequestDtoCopyWithImpl<$Res,
        _$DutchpayPaymentRequestDtoImpl>
    implements _$$DutchpayPaymentRequestDtoImplCopyWith<$Res> {
  __$$DutchpayPaymentRequestDtoImplCopyWithImpl(
      _$DutchpayPaymentRequestDtoImpl _value,
      $Res Function(_$DutchpayPaymentRequestDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? amount = null,
  }) {
    return _then(_$DutchpayPaymentRequestDtoImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DutchpayPaymentRequestDtoImpl implements _DutchpayPaymentRequestDto {
  const _$DutchpayPaymentRequestDtoImpl(
      {required this.userId, required this.amount});

  factory _$DutchpayPaymentRequestDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$DutchpayPaymentRequestDtoImplFromJson(json);

  @override
  final int userId;
  @override
  final int amount;

  @override
  String toString() {
    return 'DutchpayPaymentRequestDto(userId: $userId, amount: $amount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DutchpayPaymentRequestDtoImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, userId, amount);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DutchpayPaymentRequestDtoImplCopyWith<_$DutchpayPaymentRequestDtoImpl>
      get copyWith => __$$DutchpayPaymentRequestDtoImplCopyWithImpl<
          _$DutchpayPaymentRequestDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DutchpayPaymentRequestDtoImplToJson(
      this,
    );
  }
}

abstract class _DutchpayPaymentRequestDto implements DutchpayPaymentRequestDto {
  const factory _DutchpayPaymentRequestDto(
      {required final int userId,
      required final int amount}) = _$DutchpayPaymentRequestDtoImpl;

  factory _DutchpayPaymentRequestDto.fromJson(Map<String, dynamic> json) =
      _$DutchpayPaymentRequestDtoImpl.fromJson;

  @override
  int get userId;
  @override
  int get amount;
  @override
  @JsonKey(ignore: true)
  _$$DutchpayPaymentRequestDtoImplCopyWith<_$DutchpayPaymentRequestDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
