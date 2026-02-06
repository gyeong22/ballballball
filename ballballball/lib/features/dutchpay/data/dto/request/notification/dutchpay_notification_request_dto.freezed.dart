// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dutchpay_notification_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DutchpayNotificationRequestDto _$DutchpayNotificationRequestDtoFromJson(
    Map<String, dynamic> json) {
  return _DutchpayNotificationRequestDto.fromJson(json);
}

/// @nodoc
mixin _$DutchpayNotificationRequestDto {
  String? get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DutchpayNotificationRequestDtoCopyWith<DutchpayNotificationRequestDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DutchpayNotificationRequestDtoCopyWith<$Res> {
  factory $DutchpayNotificationRequestDtoCopyWith(
          DutchpayNotificationRequestDto value,
          $Res Function(DutchpayNotificationRequestDto) then) =
      _$DutchpayNotificationRequestDtoCopyWithImpl<$Res,
          DutchpayNotificationRequestDto>;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class _$DutchpayNotificationRequestDtoCopyWithImpl<$Res,
        $Val extends DutchpayNotificationRequestDto>
    implements $DutchpayNotificationRequestDtoCopyWith<$Res> {
  _$DutchpayNotificationRequestDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_value.copyWith(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DutchpayNotificationRequestDtoImplCopyWith<$Res>
    implements $DutchpayNotificationRequestDtoCopyWith<$Res> {
  factory _$$DutchpayNotificationRequestDtoImplCopyWith(
          _$DutchpayNotificationRequestDtoImpl value,
          $Res Function(_$DutchpayNotificationRequestDtoImpl) then) =
      __$$DutchpayNotificationRequestDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$DutchpayNotificationRequestDtoImplCopyWithImpl<$Res>
    extends _$DutchpayNotificationRequestDtoCopyWithImpl<$Res,
        _$DutchpayNotificationRequestDtoImpl>
    implements _$$DutchpayNotificationRequestDtoImplCopyWith<$Res> {
  __$$DutchpayNotificationRequestDtoImplCopyWithImpl(
      _$DutchpayNotificationRequestDtoImpl _value,
      $Res Function(_$DutchpayNotificationRequestDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$DutchpayNotificationRequestDtoImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DutchpayNotificationRequestDtoImpl
    implements _DutchpayNotificationRequestDto {
  const _$DutchpayNotificationRequestDtoImpl({this.message});

  factory _$DutchpayNotificationRequestDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$DutchpayNotificationRequestDtoImplFromJson(json);

  @override
  final String? message;

  @override
  String toString() {
    return 'DutchpayNotificationRequestDto(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DutchpayNotificationRequestDtoImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DutchpayNotificationRequestDtoImplCopyWith<
          _$DutchpayNotificationRequestDtoImpl>
      get copyWith => __$$DutchpayNotificationRequestDtoImplCopyWithImpl<
          _$DutchpayNotificationRequestDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DutchpayNotificationRequestDtoImplToJson(
      this,
    );
  }
}

abstract class _DutchpayNotificationRequestDto
    implements DutchpayNotificationRequestDto {
  const factory _DutchpayNotificationRequestDto({final String? message}) =
      _$DutchpayNotificationRequestDtoImpl;

  factory _DutchpayNotificationRequestDto.fromJson(Map<String, dynamic> json) =
      _$DutchpayNotificationRequestDtoImpl.fromJson;

  @override
  String? get message;
  @override
  @JsonKey(ignore: true)
  _$$DutchpayNotificationRequestDtoImplCopyWith<
          _$DutchpayNotificationRequestDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
