// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dutchpay_create_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DutchpayCreateResponseDto _$DutchpayCreateResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _DutchpayCreateResponseDto.fromJson(json);
}

/// @nodoc
mixin _$DutchpayCreateResponseDto {
  int get dutchpayId => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  int get totalAmount => throw _privateConstructorUsedError;
  String? get expiresAt => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DutchpayCreateResponseDtoCopyWith<DutchpayCreateResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DutchpayCreateResponseDtoCopyWith<$Res> {
  factory $DutchpayCreateResponseDtoCopyWith(DutchpayCreateResponseDto value,
          $Res Function(DutchpayCreateResponseDto) then) =
      _$DutchpayCreateResponseDtoCopyWithImpl<$Res, DutchpayCreateResponseDto>;
  @useResult
  $Res call(
      {int dutchpayId,
      String status,
      int totalAmount,
      String? expiresAt,
      String createdAt});
}

/// @nodoc
class _$DutchpayCreateResponseDtoCopyWithImpl<$Res,
        $Val extends DutchpayCreateResponseDto>
    implements $DutchpayCreateResponseDtoCopyWith<$Res> {
  _$DutchpayCreateResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dutchpayId = null,
    Object? status = null,
    Object? totalAmount = null,
    Object? expiresAt = freezed,
    Object? createdAt = null,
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
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as int,
      expiresAt: freezed == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DutchpayCreateResponseDtoImplCopyWith<$Res>
    implements $DutchpayCreateResponseDtoCopyWith<$Res> {
  factory _$$DutchpayCreateResponseDtoImplCopyWith(
          _$DutchpayCreateResponseDtoImpl value,
          $Res Function(_$DutchpayCreateResponseDtoImpl) then) =
      __$$DutchpayCreateResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int dutchpayId,
      String status,
      int totalAmount,
      String? expiresAt,
      String createdAt});
}

/// @nodoc
class __$$DutchpayCreateResponseDtoImplCopyWithImpl<$Res>
    extends _$DutchpayCreateResponseDtoCopyWithImpl<$Res,
        _$DutchpayCreateResponseDtoImpl>
    implements _$$DutchpayCreateResponseDtoImplCopyWith<$Res> {
  __$$DutchpayCreateResponseDtoImplCopyWithImpl(
      _$DutchpayCreateResponseDtoImpl _value,
      $Res Function(_$DutchpayCreateResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dutchpayId = null,
    Object? status = null,
    Object? totalAmount = null,
    Object? expiresAt = freezed,
    Object? createdAt = null,
  }) {
    return _then(_$DutchpayCreateResponseDtoImpl(
      dutchpayId: null == dutchpayId
          ? _value.dutchpayId
          : dutchpayId // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as int,
      expiresAt: freezed == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DutchpayCreateResponseDtoImpl implements _DutchpayCreateResponseDto {
  const _$DutchpayCreateResponseDtoImpl(
      {required this.dutchpayId,
      required this.status,
      required this.totalAmount,
      this.expiresAt,
      required this.createdAt});

  factory _$DutchpayCreateResponseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$DutchpayCreateResponseDtoImplFromJson(json);

  @override
  final int dutchpayId;
  @override
  final String status;
  @override
  final int totalAmount;
  @override
  final String? expiresAt;
  @override
  final String createdAt;

  @override
  String toString() {
    return 'DutchpayCreateResponseDto(dutchpayId: $dutchpayId, status: $status, totalAmount: $totalAmount, expiresAt: $expiresAt, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DutchpayCreateResponseDtoImpl &&
            (identical(other.dutchpayId, dutchpayId) ||
                other.dutchpayId == dutchpayId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, dutchpayId, status, totalAmount, expiresAt, createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DutchpayCreateResponseDtoImplCopyWith<_$DutchpayCreateResponseDtoImpl>
      get copyWith => __$$DutchpayCreateResponseDtoImplCopyWithImpl<
          _$DutchpayCreateResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DutchpayCreateResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _DutchpayCreateResponseDto implements DutchpayCreateResponseDto {
  const factory _DutchpayCreateResponseDto(
      {required final int dutchpayId,
      required final String status,
      required final int totalAmount,
      final String? expiresAt,
      required final String createdAt}) = _$DutchpayCreateResponseDtoImpl;

  factory _DutchpayCreateResponseDto.fromJson(Map<String, dynamic> json) =
      _$DutchpayCreateResponseDtoImpl.fromJson;

  @override
  int get dutchpayId;
  @override
  String get status;
  @override
  int get totalAmount;
  @override
  String? get expiresAt;
  @override
  String get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$DutchpayCreateResponseDtoImplCopyWith<_$DutchpayCreateResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
