// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

NotificationDto _$NotificationDtoFromJson(Map<String, dynamic> json) {
  return _NotificationDto.fromJson(json);
}

/// @nodoc
mixin _$NotificationDto {
  int get notificationId => throw _privateConstructorUsedError;
  int? get senderId => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  int? get referenceId => throw _privateConstructorUsedError;
  String get message =>
      throw _privateConstructorUsedError; // Java boolean isRead -> Jackson serializes as "read"
  @JsonKey(name: 'read')
  bool get isRead => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NotificationDtoCopyWith<NotificationDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationDtoCopyWith<$Res> {
  factory $NotificationDtoCopyWith(
          NotificationDto value, $Res Function(NotificationDto) then) =
      _$NotificationDtoCopyWithImpl<$Res, NotificationDto>;
  @useResult
  $Res call(
      {int notificationId,
      int? senderId,
      String type,
      int? referenceId,
      String message,
      @JsonKey(name: 'read') bool isRead,
      DateTime createdAt});
}

/// @nodoc
class _$NotificationDtoCopyWithImpl<$Res, $Val extends NotificationDto>
    implements $NotificationDtoCopyWith<$Res> {
  _$NotificationDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notificationId = null,
    Object? senderId = freezed,
    Object? type = null,
    Object? referenceId = freezed,
    Object? message = null,
    Object? isRead = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      notificationId: null == notificationId
          ? _value.notificationId
          : notificationId // ignore: cast_nullable_to_non_nullable
              as int,
      senderId: freezed == senderId
          ? _value.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as int?,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      referenceId: freezed == referenceId
          ? _value.referenceId
          : referenceId // ignore: cast_nullable_to_non_nullable
              as int?,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      isRead: null == isRead
          ? _value.isRead
          : isRead // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NotificationDtoImplCopyWith<$Res>
    implements $NotificationDtoCopyWith<$Res> {
  factory _$$NotificationDtoImplCopyWith(_$NotificationDtoImpl value,
          $Res Function(_$NotificationDtoImpl) then) =
      __$$NotificationDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int notificationId,
      int? senderId,
      String type,
      int? referenceId,
      String message,
      @JsonKey(name: 'read') bool isRead,
      DateTime createdAt});
}

/// @nodoc
class __$$NotificationDtoImplCopyWithImpl<$Res>
    extends _$NotificationDtoCopyWithImpl<$Res, _$NotificationDtoImpl>
    implements _$$NotificationDtoImplCopyWith<$Res> {
  __$$NotificationDtoImplCopyWithImpl(
      _$NotificationDtoImpl _value, $Res Function(_$NotificationDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notificationId = null,
    Object? senderId = freezed,
    Object? type = null,
    Object? referenceId = freezed,
    Object? message = null,
    Object? isRead = null,
    Object? createdAt = null,
  }) {
    return _then(_$NotificationDtoImpl(
      notificationId: null == notificationId
          ? _value.notificationId
          : notificationId // ignore: cast_nullable_to_non_nullable
              as int,
      senderId: freezed == senderId
          ? _value.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as int?,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      referenceId: freezed == referenceId
          ? _value.referenceId
          : referenceId // ignore: cast_nullable_to_non_nullable
              as int?,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      isRead: null == isRead
          ? _value.isRead
          : isRead // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NotificationDtoImpl implements _NotificationDto {
  const _$NotificationDtoImpl(
      {required this.notificationId,
      this.senderId,
      required this.type,
      this.referenceId,
      required this.message,
      @JsonKey(name: 'read') required this.isRead,
      required this.createdAt});

  factory _$NotificationDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$NotificationDtoImplFromJson(json);

  @override
  final int notificationId;
  @override
  final int? senderId;
  @override
  final String type;
  @override
  final int? referenceId;
  @override
  final String message;
// Java boolean isRead -> Jackson serializes as "read"
  @override
  @JsonKey(name: 'read')
  final bool isRead;
  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'NotificationDto(notificationId: $notificationId, senderId: $senderId, type: $type, referenceId: $referenceId, message: $message, isRead: $isRead, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotificationDtoImpl &&
            (identical(other.notificationId, notificationId) ||
                other.notificationId == notificationId) &&
            (identical(other.senderId, senderId) ||
                other.senderId == senderId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.referenceId, referenceId) ||
                other.referenceId == referenceId) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.isRead, isRead) || other.isRead == isRead) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, notificationId, senderId, type,
      referenceId, message, isRead, createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NotificationDtoImplCopyWith<_$NotificationDtoImpl> get copyWith =>
      __$$NotificationDtoImplCopyWithImpl<_$NotificationDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NotificationDtoImplToJson(
      this,
    );
  }
}

abstract class _NotificationDto implements NotificationDto {
  const factory _NotificationDto(
      {required final int notificationId,
      final int? senderId,
      required final String type,
      final int? referenceId,
      required final String message,
      @JsonKey(name: 'read') required final bool isRead,
      required final DateTime createdAt}) = _$NotificationDtoImpl;

  factory _NotificationDto.fromJson(Map<String, dynamic> json) =
      _$NotificationDtoImpl.fromJson;

  @override
  int get notificationId;
  @override
  int? get senderId;
  @override
  String get type;
  @override
  int? get referenceId;
  @override
  String get message;
  @override // Java boolean isRead -> Jackson serializes as "read"
  @JsonKey(name: 'read')
  bool get isRead;
  @override
  DateTime get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$NotificationDtoImplCopyWith<_$NotificationDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NotificationListResponseDto _$NotificationListResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _NotificationListResponseDto.fromJson(json);
}

/// @nodoc
mixin _$NotificationListResponseDto {
  List<NotificationDto> get notifications => throw _privateConstructorUsedError;
  int? get nextCursor => throw _privateConstructorUsedError;
  bool get hasNext => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NotificationListResponseDtoCopyWith<NotificationListResponseDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationListResponseDtoCopyWith<$Res> {
  factory $NotificationListResponseDtoCopyWith(
          NotificationListResponseDto value,
          $Res Function(NotificationListResponseDto) then) =
      _$NotificationListResponseDtoCopyWithImpl<$Res,
          NotificationListResponseDto>;
  @useResult
  $Res call(
      {List<NotificationDto> notifications, int? nextCursor, bool hasNext});
}

/// @nodoc
class _$NotificationListResponseDtoCopyWithImpl<$Res,
        $Val extends NotificationListResponseDto>
    implements $NotificationListResponseDtoCopyWith<$Res> {
  _$NotificationListResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notifications = null,
    Object? nextCursor = freezed,
    Object? hasNext = null,
  }) {
    return _then(_value.copyWith(
      notifications: null == notifications
          ? _value.notifications
          : notifications // ignore: cast_nullable_to_non_nullable
              as List<NotificationDto>,
      nextCursor: freezed == nextCursor
          ? _value.nextCursor
          : nextCursor // ignore: cast_nullable_to_non_nullable
              as int?,
      hasNext: null == hasNext
          ? _value.hasNext
          : hasNext // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NotificationListResponseDtoImplCopyWith<$Res>
    implements $NotificationListResponseDtoCopyWith<$Res> {
  factory _$$NotificationListResponseDtoImplCopyWith(
          _$NotificationListResponseDtoImpl value,
          $Res Function(_$NotificationListResponseDtoImpl) then) =
      __$$NotificationListResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<NotificationDto> notifications, int? nextCursor, bool hasNext});
}

/// @nodoc
class __$$NotificationListResponseDtoImplCopyWithImpl<$Res>
    extends _$NotificationListResponseDtoCopyWithImpl<$Res,
        _$NotificationListResponseDtoImpl>
    implements _$$NotificationListResponseDtoImplCopyWith<$Res> {
  __$$NotificationListResponseDtoImplCopyWithImpl(
      _$NotificationListResponseDtoImpl _value,
      $Res Function(_$NotificationListResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notifications = null,
    Object? nextCursor = freezed,
    Object? hasNext = null,
  }) {
    return _then(_$NotificationListResponseDtoImpl(
      notifications: null == notifications
          ? _value._notifications
          : notifications // ignore: cast_nullable_to_non_nullable
              as List<NotificationDto>,
      nextCursor: freezed == nextCursor
          ? _value.nextCursor
          : nextCursor // ignore: cast_nullable_to_non_nullable
              as int?,
      hasNext: null == hasNext
          ? _value.hasNext
          : hasNext // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NotificationListResponseDtoImpl
    implements _NotificationListResponseDto {
  const _$NotificationListResponseDtoImpl(
      {required final List<NotificationDto> notifications,
      this.nextCursor,
      required this.hasNext})
      : _notifications = notifications;

  factory _$NotificationListResponseDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$NotificationListResponseDtoImplFromJson(json);

  final List<NotificationDto> _notifications;
  @override
  List<NotificationDto> get notifications {
    if (_notifications is EqualUnmodifiableListView) return _notifications;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_notifications);
  }

  @override
  final int? nextCursor;
  @override
  final bool hasNext;

  @override
  String toString() {
    return 'NotificationListResponseDto(notifications: $notifications, nextCursor: $nextCursor, hasNext: $hasNext)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotificationListResponseDtoImpl &&
            const DeepCollectionEquality()
                .equals(other._notifications, _notifications) &&
            (identical(other.nextCursor, nextCursor) ||
                other.nextCursor == nextCursor) &&
            (identical(other.hasNext, hasNext) || other.hasNext == hasNext));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_notifications), nextCursor, hasNext);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NotificationListResponseDtoImplCopyWith<_$NotificationListResponseDtoImpl>
      get copyWith => __$$NotificationListResponseDtoImplCopyWithImpl<
          _$NotificationListResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NotificationListResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _NotificationListResponseDto
    implements NotificationListResponseDto {
  const factory _NotificationListResponseDto(
      {required final List<NotificationDto> notifications,
      final int? nextCursor,
      required final bool hasNext}) = _$NotificationListResponseDtoImpl;

  factory _NotificationListResponseDto.fromJson(Map<String, dynamic> json) =
      _$NotificationListResponseDtoImpl.fromJson;

  @override
  List<NotificationDto> get notifications;
  @override
  int? get nextCursor;
  @override
  bool get hasNext;
  @override
  @JsonKey(ignore: true)
  _$$NotificationListResponseDtoImplCopyWith<_$NotificationListResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
