// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dutchpay_detail_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DutchpayDetailResponseDto _$DutchpayDetailResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _DutchpayDetailResponseDto.fromJson(json);
}

/// @nodoc
mixin _$DutchpayDetailResponseDto {
  int get dutchpayId => throw _privateConstructorUsedError;
  int get companionId => throw _privateConstructorUsedError;
  int get createdBy => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  int get totalAmount => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get expiresAt => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  DutchpayProgressDto get progress => throw _privateConstructorUsedError;
  List<DutchpaySplitDto> get splits => throw _privateConstructorUsedError;
  List<DutchpayPaymentDto> get payments => throw _privateConstructorUsedError;
  DutchpayMeDto get me => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DutchpayDetailResponseDtoCopyWith<DutchpayDetailResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DutchpayDetailResponseDtoCopyWith<$Res> {
  factory $DutchpayDetailResponseDtoCopyWith(DutchpayDetailResponseDto value,
          $Res Function(DutchpayDetailResponseDto) then) =
      _$DutchpayDetailResponseDtoCopyWithImpl<$Res, DutchpayDetailResponseDto>;
  @useResult
  $Res call(
      {int dutchpayId,
      int companionId,
      int createdBy,
      String title,
      int totalAmount,
      String status,
      String? expiresAt,
      String createdAt,
      DutchpayProgressDto progress,
      List<DutchpaySplitDto> splits,
      List<DutchpayPaymentDto> payments,
      DutchpayMeDto me});

  $DutchpayProgressDtoCopyWith<$Res> get progress;
  $DutchpayMeDtoCopyWith<$Res> get me;
}

/// @nodoc
class _$DutchpayDetailResponseDtoCopyWithImpl<$Res,
        $Val extends DutchpayDetailResponseDto>
    implements $DutchpayDetailResponseDtoCopyWith<$Res> {
  _$DutchpayDetailResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dutchpayId = null,
    Object? companionId = null,
    Object? createdBy = null,
    Object? title = null,
    Object? totalAmount = null,
    Object? status = null,
    Object? expiresAt = freezed,
    Object? createdAt = null,
    Object? progress = null,
    Object? splits = null,
    Object? payments = null,
    Object? me = null,
  }) {
    return _then(_value.copyWith(
      dutchpayId: null == dutchpayId
          ? _value.dutchpayId
          : dutchpayId // ignore: cast_nullable_to_non_nullable
              as int,
      companionId: null == companionId
          ? _value.companionId
          : companionId // ignore: cast_nullable_to_non_nullable
              as int,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      expiresAt: freezed == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      progress: null == progress
          ? _value.progress
          : progress // ignore: cast_nullable_to_non_nullable
              as DutchpayProgressDto,
      splits: null == splits
          ? _value.splits
          : splits // ignore: cast_nullable_to_non_nullable
              as List<DutchpaySplitDto>,
      payments: null == payments
          ? _value.payments
          : payments // ignore: cast_nullable_to_non_nullable
              as List<DutchpayPaymentDto>,
      me: null == me
          ? _value.me
          : me // ignore: cast_nullable_to_non_nullable
              as DutchpayMeDto,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $DutchpayProgressDtoCopyWith<$Res> get progress {
    return $DutchpayProgressDtoCopyWith<$Res>(_value.progress, (value) {
      return _then(_value.copyWith(progress: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $DutchpayMeDtoCopyWith<$Res> get me {
    return $DutchpayMeDtoCopyWith<$Res>(_value.me, (value) {
      return _then(_value.copyWith(me: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DutchpayDetailResponseDtoImplCopyWith<$Res>
    implements $DutchpayDetailResponseDtoCopyWith<$Res> {
  factory _$$DutchpayDetailResponseDtoImplCopyWith(
          _$DutchpayDetailResponseDtoImpl value,
          $Res Function(_$DutchpayDetailResponseDtoImpl) then) =
      __$$DutchpayDetailResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int dutchpayId,
      int companionId,
      int createdBy,
      String title,
      int totalAmount,
      String status,
      String? expiresAt,
      String createdAt,
      DutchpayProgressDto progress,
      List<DutchpaySplitDto> splits,
      List<DutchpayPaymentDto> payments,
      DutchpayMeDto me});

  @override
  $DutchpayProgressDtoCopyWith<$Res> get progress;
  @override
  $DutchpayMeDtoCopyWith<$Res> get me;
}

/// @nodoc
class __$$DutchpayDetailResponseDtoImplCopyWithImpl<$Res>
    extends _$DutchpayDetailResponseDtoCopyWithImpl<$Res,
        _$DutchpayDetailResponseDtoImpl>
    implements _$$DutchpayDetailResponseDtoImplCopyWith<$Res> {
  __$$DutchpayDetailResponseDtoImplCopyWithImpl(
      _$DutchpayDetailResponseDtoImpl _value,
      $Res Function(_$DutchpayDetailResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dutchpayId = null,
    Object? companionId = null,
    Object? createdBy = null,
    Object? title = null,
    Object? totalAmount = null,
    Object? status = null,
    Object? expiresAt = freezed,
    Object? createdAt = null,
    Object? progress = null,
    Object? splits = null,
    Object? payments = null,
    Object? me = null,
  }) {
    return _then(_$DutchpayDetailResponseDtoImpl(
      dutchpayId: null == dutchpayId
          ? _value.dutchpayId
          : dutchpayId // ignore: cast_nullable_to_non_nullable
              as int,
      companionId: null == companionId
          ? _value.companionId
          : companionId // ignore: cast_nullable_to_non_nullable
              as int,
      createdBy: null == createdBy
          ? _value.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      expiresAt: freezed == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      progress: null == progress
          ? _value.progress
          : progress // ignore: cast_nullable_to_non_nullable
              as DutchpayProgressDto,
      splits: null == splits
          ? _value._splits
          : splits // ignore: cast_nullable_to_non_nullable
              as List<DutchpaySplitDto>,
      payments: null == payments
          ? _value._payments
          : payments // ignore: cast_nullable_to_non_nullable
              as List<DutchpayPaymentDto>,
      me: null == me
          ? _value.me
          : me // ignore: cast_nullable_to_non_nullable
              as DutchpayMeDto,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DutchpayDetailResponseDtoImpl implements _DutchpayDetailResponseDto {
  const _$DutchpayDetailResponseDtoImpl(
      {required this.dutchpayId,
      required this.companionId,
      required this.createdBy,
      required this.title,
      required this.totalAmount,
      required this.status,
      this.expiresAt,
      required this.createdAt,
      required this.progress,
      required final List<DutchpaySplitDto> splits,
      required final List<DutchpayPaymentDto> payments,
      required this.me})
      : _splits = splits,
        _payments = payments;

  factory _$DutchpayDetailResponseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$DutchpayDetailResponseDtoImplFromJson(json);

  @override
  final int dutchpayId;
  @override
  final int companionId;
  @override
  final int createdBy;
  @override
  final String title;
  @override
  final int totalAmount;
  @override
  final String status;
  @override
  final String? expiresAt;
  @override
  final String createdAt;
  @override
  final DutchpayProgressDto progress;
  final List<DutchpaySplitDto> _splits;
  @override
  List<DutchpaySplitDto> get splits {
    if (_splits is EqualUnmodifiableListView) return _splits;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_splits);
  }

  final List<DutchpayPaymentDto> _payments;
  @override
  List<DutchpayPaymentDto> get payments {
    if (_payments is EqualUnmodifiableListView) return _payments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_payments);
  }

  @override
  final DutchpayMeDto me;

  @override
  String toString() {
    return 'DutchpayDetailResponseDto(dutchpayId: $dutchpayId, companionId: $companionId, createdBy: $createdBy, title: $title, totalAmount: $totalAmount, status: $status, expiresAt: $expiresAt, createdAt: $createdAt, progress: $progress, splits: $splits, payments: $payments, me: $me)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DutchpayDetailResponseDtoImpl &&
            (identical(other.dutchpayId, dutchpayId) ||
                other.dutchpayId == dutchpayId) &&
            (identical(other.companionId, companionId) ||
                other.companionId == companionId) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.progress, progress) ||
                other.progress == progress) &&
            const DeepCollectionEquality().equals(other._splits, _splits) &&
            const DeepCollectionEquality().equals(other._payments, _payments) &&
            (identical(other.me, me) || other.me == me));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      dutchpayId,
      companionId,
      createdBy,
      title,
      totalAmount,
      status,
      expiresAt,
      createdAt,
      progress,
      const DeepCollectionEquality().hash(_splits),
      const DeepCollectionEquality().hash(_payments),
      me);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DutchpayDetailResponseDtoImplCopyWith<_$DutchpayDetailResponseDtoImpl>
      get copyWith => __$$DutchpayDetailResponseDtoImplCopyWithImpl<
          _$DutchpayDetailResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DutchpayDetailResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _DutchpayDetailResponseDto implements DutchpayDetailResponseDto {
  const factory _DutchpayDetailResponseDto(
      {required final int dutchpayId,
      required final int companionId,
      required final int createdBy,
      required final String title,
      required final int totalAmount,
      required final String status,
      final String? expiresAt,
      required final String createdAt,
      required final DutchpayProgressDto progress,
      required final List<DutchpaySplitDto> splits,
      required final List<DutchpayPaymentDto> payments,
      required final DutchpayMeDto me}) = _$DutchpayDetailResponseDtoImpl;

  factory _DutchpayDetailResponseDto.fromJson(Map<String, dynamic> json) =
      _$DutchpayDetailResponseDtoImpl.fromJson;

  @override
  int get dutchpayId;
  @override
  int get companionId;
  @override
  int get createdBy;
  @override
  String get title;
  @override
  int get totalAmount;
  @override
  String get status;
  @override
  String? get expiresAt;
  @override
  String get createdAt;
  @override
  DutchpayProgressDto get progress;
  @override
  List<DutchpaySplitDto> get splits;
  @override
  List<DutchpayPaymentDto> get payments;
  @override
  DutchpayMeDto get me;
  @override
  @JsonKey(ignore: true)
  _$$DutchpayDetailResponseDtoImplCopyWith<_$DutchpayDetailResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

DutchpayProgressDto _$DutchpayProgressDtoFromJson(Map<String, dynamic> json) {
  return _DutchpayProgressDto.fromJson(json);
}

/// @nodoc
mixin _$DutchpayProgressDto {
  int get paidCount => throw _privateConstructorUsedError;
  int get totalCount => throw _privateConstructorUsedError;
  int get paidAmount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DutchpayProgressDtoCopyWith<DutchpayProgressDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DutchpayProgressDtoCopyWith<$Res> {
  factory $DutchpayProgressDtoCopyWith(
          DutchpayProgressDto value, $Res Function(DutchpayProgressDto) then) =
      _$DutchpayProgressDtoCopyWithImpl<$Res, DutchpayProgressDto>;
  @useResult
  $Res call({int paidCount, int totalCount, int paidAmount});
}

/// @nodoc
class _$DutchpayProgressDtoCopyWithImpl<$Res, $Val extends DutchpayProgressDto>
    implements $DutchpayProgressDtoCopyWith<$Res> {
  _$DutchpayProgressDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? paidCount = null,
    Object? totalCount = null,
    Object? paidAmount = null,
  }) {
    return _then(_value.copyWith(
      paidCount: null == paidCount
          ? _value.paidCount
          : paidCount // ignore: cast_nullable_to_non_nullable
              as int,
      totalCount: null == totalCount
          ? _value.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      paidAmount: null == paidAmount
          ? _value.paidAmount
          : paidAmount // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DutchpayProgressDtoImplCopyWith<$Res>
    implements $DutchpayProgressDtoCopyWith<$Res> {
  factory _$$DutchpayProgressDtoImplCopyWith(_$DutchpayProgressDtoImpl value,
          $Res Function(_$DutchpayProgressDtoImpl) then) =
      __$$DutchpayProgressDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int paidCount, int totalCount, int paidAmount});
}

/// @nodoc
class __$$DutchpayProgressDtoImplCopyWithImpl<$Res>
    extends _$DutchpayProgressDtoCopyWithImpl<$Res, _$DutchpayProgressDtoImpl>
    implements _$$DutchpayProgressDtoImplCopyWith<$Res> {
  __$$DutchpayProgressDtoImplCopyWithImpl(_$DutchpayProgressDtoImpl _value,
      $Res Function(_$DutchpayProgressDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? paidCount = null,
    Object? totalCount = null,
    Object? paidAmount = null,
  }) {
    return _then(_$DutchpayProgressDtoImpl(
      paidCount: null == paidCount
          ? _value.paidCount
          : paidCount // ignore: cast_nullable_to_non_nullable
              as int,
      totalCount: null == totalCount
          ? _value.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      paidAmount: null == paidAmount
          ? _value.paidAmount
          : paidAmount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DutchpayProgressDtoImpl implements _DutchpayProgressDto {
  const _$DutchpayProgressDtoImpl(
      {required this.paidCount,
      required this.totalCount,
      required this.paidAmount});

  factory _$DutchpayProgressDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$DutchpayProgressDtoImplFromJson(json);

  @override
  final int paidCount;
  @override
  final int totalCount;
  @override
  final int paidAmount;

  @override
  String toString() {
    return 'DutchpayProgressDto(paidCount: $paidCount, totalCount: $totalCount, paidAmount: $paidAmount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DutchpayProgressDtoImpl &&
            (identical(other.paidCount, paidCount) ||
                other.paidCount == paidCount) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount) &&
            (identical(other.paidAmount, paidAmount) ||
                other.paidAmount == paidAmount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, paidCount, totalCount, paidAmount);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DutchpayProgressDtoImplCopyWith<_$DutchpayProgressDtoImpl> get copyWith =>
      __$$DutchpayProgressDtoImplCopyWithImpl<_$DutchpayProgressDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DutchpayProgressDtoImplToJson(
      this,
    );
  }
}

abstract class _DutchpayProgressDto implements DutchpayProgressDto {
  const factory _DutchpayProgressDto(
      {required final int paidCount,
      required final int totalCount,
      required final int paidAmount}) = _$DutchpayProgressDtoImpl;

  factory _DutchpayProgressDto.fromJson(Map<String, dynamic> json) =
      _$DutchpayProgressDtoImpl.fromJson;

  @override
  int get paidCount;
  @override
  int get totalCount;
  @override
  int get paidAmount;
  @override
  @JsonKey(ignore: true)
  _$$DutchpayProgressDtoImplCopyWith<_$DutchpayProgressDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DutchpaySplitDto _$DutchpaySplitDtoFromJson(Map<String, dynamic> json) {
  return _DutchpaySplitDto.fromJson(json);
}

/// @nodoc
mixin _$DutchpaySplitDto {
  int get userId => throw _privateConstructorUsedError;
  int get amount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DutchpaySplitDtoCopyWith<DutchpaySplitDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DutchpaySplitDtoCopyWith<$Res> {
  factory $DutchpaySplitDtoCopyWith(
          DutchpaySplitDto value, $Res Function(DutchpaySplitDto) then) =
      _$DutchpaySplitDtoCopyWithImpl<$Res, DutchpaySplitDto>;
  @useResult
  $Res call({int userId, int amount});
}

/// @nodoc
class _$DutchpaySplitDtoCopyWithImpl<$Res, $Val extends DutchpaySplitDto>
    implements $DutchpaySplitDtoCopyWith<$Res> {
  _$DutchpaySplitDtoCopyWithImpl(this._value, this._then);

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
abstract class _$$DutchpaySplitDtoImplCopyWith<$Res>
    implements $DutchpaySplitDtoCopyWith<$Res> {
  factory _$$DutchpaySplitDtoImplCopyWith(_$DutchpaySplitDtoImpl value,
          $Res Function(_$DutchpaySplitDtoImpl) then) =
      __$$DutchpaySplitDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int userId, int amount});
}

/// @nodoc
class __$$DutchpaySplitDtoImplCopyWithImpl<$Res>
    extends _$DutchpaySplitDtoCopyWithImpl<$Res, _$DutchpaySplitDtoImpl>
    implements _$$DutchpaySplitDtoImplCopyWith<$Res> {
  __$$DutchpaySplitDtoImplCopyWithImpl(_$DutchpaySplitDtoImpl _value,
      $Res Function(_$DutchpaySplitDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? amount = null,
  }) {
    return _then(_$DutchpaySplitDtoImpl(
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
class _$DutchpaySplitDtoImpl implements _DutchpaySplitDto {
  const _$DutchpaySplitDtoImpl({required this.userId, required this.amount});

  factory _$DutchpaySplitDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$DutchpaySplitDtoImplFromJson(json);

  @override
  final int userId;
  @override
  final int amount;

  @override
  String toString() {
    return 'DutchpaySplitDto(userId: $userId, amount: $amount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DutchpaySplitDtoImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.amount, amount) || other.amount == amount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, userId, amount);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DutchpaySplitDtoImplCopyWith<_$DutchpaySplitDtoImpl> get copyWith =>
      __$$DutchpaySplitDtoImplCopyWithImpl<_$DutchpaySplitDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DutchpaySplitDtoImplToJson(
      this,
    );
  }
}

abstract class _DutchpaySplitDto implements DutchpaySplitDto {
  const factory _DutchpaySplitDto(
      {required final int userId,
      required final int amount}) = _$DutchpaySplitDtoImpl;

  factory _DutchpaySplitDto.fromJson(Map<String, dynamic> json) =
      _$DutchpaySplitDtoImpl.fromJson;

  @override
  int get userId;
  @override
  int get amount;
  @override
  @JsonKey(ignore: true)
  _$$DutchpaySplitDtoImplCopyWith<_$DutchpaySplitDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DutchpayPaymentDto _$DutchpayPaymentDtoFromJson(Map<String, dynamic> json) {
  return _DutchpayPaymentDto.fromJson(json);
}

/// @nodoc
mixin _$DutchpayPaymentDto {
  int get userId => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'approvedAt')
  String? get paidAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DutchpayPaymentDtoCopyWith<DutchpayPaymentDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DutchpayPaymentDtoCopyWith<$Res> {
  factory $DutchpayPaymentDtoCopyWith(
          DutchpayPaymentDto value, $Res Function(DutchpayPaymentDto) then) =
      _$DutchpayPaymentDtoCopyWithImpl<$Res, DutchpayPaymentDto>;
  @useResult
  $Res call(
      {int userId, String status, @JsonKey(name: 'approvedAt') String? paidAt});
}

/// @nodoc
class _$DutchpayPaymentDtoCopyWithImpl<$Res, $Val extends DutchpayPaymentDto>
    implements $DutchpayPaymentDtoCopyWith<$Res> {
  _$DutchpayPaymentDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? status = null,
    Object? paidAt = freezed,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      paidAt: freezed == paidAt
          ? _value.paidAt
          : paidAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DutchpayPaymentDtoImplCopyWith<$Res>
    implements $DutchpayPaymentDtoCopyWith<$Res> {
  factory _$$DutchpayPaymentDtoImplCopyWith(_$DutchpayPaymentDtoImpl value,
          $Res Function(_$DutchpayPaymentDtoImpl) then) =
      __$$DutchpayPaymentDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int userId, String status, @JsonKey(name: 'approvedAt') String? paidAt});
}

/// @nodoc
class __$$DutchpayPaymentDtoImplCopyWithImpl<$Res>
    extends _$DutchpayPaymentDtoCopyWithImpl<$Res, _$DutchpayPaymentDtoImpl>
    implements _$$DutchpayPaymentDtoImplCopyWith<$Res> {
  __$$DutchpayPaymentDtoImplCopyWithImpl(_$DutchpayPaymentDtoImpl _value,
      $Res Function(_$DutchpayPaymentDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? status = null,
    Object? paidAt = freezed,
  }) {
    return _then(_$DutchpayPaymentDtoImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      paidAt: freezed == paidAt
          ? _value.paidAt
          : paidAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DutchpayPaymentDtoImpl implements _DutchpayPaymentDto {
  const _$DutchpayPaymentDtoImpl(
      {required this.userId,
      required this.status,
      @JsonKey(name: 'approvedAt') this.paidAt});

  factory _$DutchpayPaymentDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$DutchpayPaymentDtoImplFromJson(json);

  @override
  final int userId;
  @override
  final String status;
  @override
  @JsonKey(name: 'approvedAt')
  final String? paidAt;

  @override
  String toString() {
    return 'DutchpayPaymentDto(userId: $userId, status: $status, paidAt: $paidAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DutchpayPaymentDtoImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.paidAt, paidAt) || other.paidAt == paidAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, userId, status, paidAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DutchpayPaymentDtoImplCopyWith<_$DutchpayPaymentDtoImpl> get copyWith =>
      __$$DutchpayPaymentDtoImplCopyWithImpl<_$DutchpayPaymentDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DutchpayPaymentDtoImplToJson(
      this,
    );
  }
}

abstract class _DutchpayPaymentDto implements DutchpayPaymentDto {
  const factory _DutchpayPaymentDto(
          {required final int userId,
          required final String status,
          @JsonKey(name: 'approvedAt') final String? paidAt}) =
      _$DutchpayPaymentDtoImpl;

  factory _DutchpayPaymentDto.fromJson(Map<String, dynamic> json) =
      _$DutchpayPaymentDtoImpl.fromJson;

  @override
  int get userId;
  @override
  String get status;
  @override
  @JsonKey(name: 'approvedAt')
  String? get paidAt;
  @override
  @JsonKey(ignore: true)
  _$$DutchpayPaymentDtoImplCopyWith<_$DutchpayPaymentDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DutchpayMeDto _$DutchpayMeDtoFromJson(Map<String, dynamic> json) {
  return _DutchpayMeDto.fromJson(json);
}

/// @nodoc
mixin _$DutchpayMeDto {
  int get userId => throw _privateConstructorUsedError;
  int get amount => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DutchpayMeDtoCopyWith<DutchpayMeDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DutchpayMeDtoCopyWith<$Res> {
  factory $DutchpayMeDtoCopyWith(
          DutchpayMeDto value, $Res Function(DutchpayMeDto) then) =
      _$DutchpayMeDtoCopyWithImpl<$Res, DutchpayMeDto>;
  @useResult
  $Res call({int userId, int amount, String status});
}

/// @nodoc
class _$DutchpayMeDtoCopyWithImpl<$Res, $Val extends DutchpayMeDto>
    implements $DutchpayMeDtoCopyWith<$Res> {
  _$DutchpayMeDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? amount = null,
    Object? status = null,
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
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DutchpayMeDtoImplCopyWith<$Res>
    implements $DutchpayMeDtoCopyWith<$Res> {
  factory _$$DutchpayMeDtoImplCopyWith(
          _$DutchpayMeDtoImpl value, $Res Function(_$DutchpayMeDtoImpl) then) =
      __$$DutchpayMeDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int userId, int amount, String status});
}

/// @nodoc
class __$$DutchpayMeDtoImplCopyWithImpl<$Res>
    extends _$DutchpayMeDtoCopyWithImpl<$Res, _$DutchpayMeDtoImpl>
    implements _$$DutchpayMeDtoImplCopyWith<$Res> {
  __$$DutchpayMeDtoImplCopyWithImpl(
      _$DutchpayMeDtoImpl _value, $Res Function(_$DutchpayMeDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? amount = null,
    Object? status = null,
  }) {
    return _then(_$DutchpayMeDtoImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DutchpayMeDtoImpl implements _DutchpayMeDto {
  const _$DutchpayMeDtoImpl(
      {required this.userId, required this.amount, required this.status});

  factory _$DutchpayMeDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$DutchpayMeDtoImplFromJson(json);

  @override
  final int userId;
  @override
  final int amount;
  @override
  final String status;

  @override
  String toString() {
    return 'DutchpayMeDto(userId: $userId, amount: $amount, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DutchpayMeDtoImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, userId, amount, status);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DutchpayMeDtoImplCopyWith<_$DutchpayMeDtoImpl> get copyWith =>
      __$$DutchpayMeDtoImplCopyWithImpl<_$DutchpayMeDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DutchpayMeDtoImplToJson(
      this,
    );
  }
}

abstract class _DutchpayMeDto implements DutchpayMeDto {
  const factory _DutchpayMeDto(
      {required final int userId,
      required final int amount,
      required final String status}) = _$DutchpayMeDtoImpl;

  factory _DutchpayMeDto.fromJson(Map<String, dynamic> json) =
      _$DutchpayMeDtoImpl.fromJson;

  @override
  int get userId;
  @override
  int get amount;
  @override
  String get status;
  @override
  @JsonKey(ignore: true)
  _$$DutchpayMeDtoImplCopyWith<_$DutchpayMeDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
