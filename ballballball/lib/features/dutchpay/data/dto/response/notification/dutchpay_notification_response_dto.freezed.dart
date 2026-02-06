// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dutchpay_notification_response_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DutchpayNotificationResponseDto _$DutchpayNotificationResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _DutchpayNotificationResponseDto.fromJson(json);
}

/// @nodoc
mixin _$DutchpayNotificationResponseDto {
  int get chatMessageId => throw _privateConstructorUsedError;
  int get companionId => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  String get sendAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DutchpayNotificationResponseDtoCopyWith<DutchpayNotificationResponseDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DutchpayNotificationResponseDtoCopyWith<$Res> {
  factory $DutchpayNotificationResponseDtoCopyWith(
          DutchpayNotificationResponseDto value,
          $Res Function(DutchpayNotificationResponseDto) then) =
      _$DutchpayNotificationResponseDtoCopyWithImpl<$Res,
          DutchpayNotificationResponseDto>;
  @useResult
  $Res call(
      {int chatMessageId, int companionId, String content, String sendAt});
}

/// @nodoc
class _$DutchpayNotificationResponseDtoCopyWithImpl<$Res,
        $Val extends DutchpayNotificationResponseDto>
    implements $DutchpayNotificationResponseDtoCopyWith<$Res> {
  _$DutchpayNotificationResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? chatMessageId = null,
    Object? companionId = null,
    Object? content = null,
    Object? sendAt = null,
  }) {
    return _then(_value.copyWith(
      chatMessageId: null == chatMessageId
          ? _value.chatMessageId
          : chatMessageId // ignore: cast_nullable_to_non_nullable
              as int,
      companionId: null == companionId
          ? _value.companionId
          : companionId // ignore: cast_nullable_to_non_nullable
              as int,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      sendAt: null == sendAt
          ? _value.sendAt
          : sendAt // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DutchpayNotificationResponseDtoImplCopyWith<$Res>
    implements $DutchpayNotificationResponseDtoCopyWith<$Res> {
  factory _$$DutchpayNotificationResponseDtoImplCopyWith(
          _$DutchpayNotificationResponseDtoImpl value,
          $Res Function(_$DutchpayNotificationResponseDtoImpl) then) =
      __$$DutchpayNotificationResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int chatMessageId, int companionId, String content, String sendAt});
}

/// @nodoc
class __$$DutchpayNotificationResponseDtoImplCopyWithImpl<$Res>
    extends _$DutchpayNotificationResponseDtoCopyWithImpl<$Res,
        _$DutchpayNotificationResponseDtoImpl>
    implements _$$DutchpayNotificationResponseDtoImplCopyWith<$Res> {
  __$$DutchpayNotificationResponseDtoImplCopyWithImpl(
      _$DutchpayNotificationResponseDtoImpl _value,
      $Res Function(_$DutchpayNotificationResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? chatMessageId = null,
    Object? companionId = null,
    Object? content = null,
    Object? sendAt = null,
  }) {
    return _then(_$DutchpayNotificationResponseDtoImpl(
      chatMessageId: null == chatMessageId
          ? _value.chatMessageId
          : chatMessageId // ignore: cast_nullable_to_non_nullable
              as int,
      companionId: null == companionId
          ? _value.companionId
          : companionId // ignore: cast_nullable_to_non_nullable
              as int,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      sendAt: null == sendAt
          ? _value.sendAt
          : sendAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DutchpayNotificationResponseDtoImpl
    implements _DutchpayNotificationResponseDto {
  const _$DutchpayNotificationResponseDtoImpl(
      {required this.chatMessageId,
      required this.companionId,
      required this.content,
      required this.sendAt});

  factory _$DutchpayNotificationResponseDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$DutchpayNotificationResponseDtoImplFromJson(json);

  @override
  final int chatMessageId;
  @override
  final int companionId;
  @override
  final String content;
  @override
  final String sendAt;

  @override
  String toString() {
    return 'DutchpayNotificationResponseDto(chatMessageId: $chatMessageId, companionId: $companionId, content: $content, sendAt: $sendAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DutchpayNotificationResponseDtoImpl &&
            (identical(other.chatMessageId, chatMessageId) ||
                other.chatMessageId == chatMessageId) &&
            (identical(other.companionId, companionId) ||
                other.companionId == companionId) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.sendAt, sendAt) || other.sendAt == sendAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, chatMessageId, companionId, content, sendAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DutchpayNotificationResponseDtoImplCopyWith<
          _$DutchpayNotificationResponseDtoImpl>
      get copyWith => __$$DutchpayNotificationResponseDtoImplCopyWithImpl<
          _$DutchpayNotificationResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DutchpayNotificationResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _DutchpayNotificationResponseDto
    implements DutchpayNotificationResponseDto {
  const factory _DutchpayNotificationResponseDto(
      {required final int chatMessageId,
      required final int companionId,
      required final String content,
      required final String sendAt}) = _$DutchpayNotificationResponseDtoImpl;

  factory _DutchpayNotificationResponseDto.fromJson(Map<String, dynamic> json) =
      _$DutchpayNotificationResponseDtoImpl.fromJson;

  @override
  int get chatMessageId;
  @override
  int get companionId;
  @override
  String get content;
  @override
  String get sendAt;
  @override
  @JsonKey(ignore: true)
  _$$DutchpayNotificationResponseDtoImplCopyWith<
          _$DutchpayNotificationResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
