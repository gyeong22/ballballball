// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_message_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ChatMessageListResponseDto _$ChatMessageListResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _ChatMessageListResponseDto.fromJson(json);
}

/// @nodoc
mixin _$ChatMessageListResponseDto {
  ChatMessageListDataDto get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ChatMessageListResponseDtoCopyWith<ChatMessageListResponseDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatMessageListResponseDtoCopyWith<$Res> {
  factory $ChatMessageListResponseDtoCopyWith(ChatMessageListResponseDto value,
          $Res Function(ChatMessageListResponseDto) then) =
      _$ChatMessageListResponseDtoCopyWithImpl<$Res,
          ChatMessageListResponseDto>;
  @useResult
  $Res call({ChatMessageListDataDto data});

  $ChatMessageListDataDtoCopyWith<$Res> get data;
}

/// @nodoc
class _$ChatMessageListResponseDtoCopyWithImpl<$Res,
        $Val extends ChatMessageListResponseDto>
    implements $ChatMessageListResponseDtoCopyWith<$Res> {
  _$ChatMessageListResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as ChatMessageListDataDto,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ChatMessageListDataDtoCopyWith<$Res> get data {
    return $ChatMessageListDataDtoCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ChatMessageListResponseDtoImplCopyWith<$Res>
    implements $ChatMessageListResponseDtoCopyWith<$Res> {
  factory _$$ChatMessageListResponseDtoImplCopyWith(
          _$ChatMessageListResponseDtoImpl value,
          $Res Function(_$ChatMessageListResponseDtoImpl) then) =
      __$$ChatMessageListResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ChatMessageListDataDto data});

  @override
  $ChatMessageListDataDtoCopyWith<$Res> get data;
}

/// @nodoc
class __$$ChatMessageListResponseDtoImplCopyWithImpl<$Res>
    extends _$ChatMessageListResponseDtoCopyWithImpl<$Res,
        _$ChatMessageListResponseDtoImpl>
    implements _$$ChatMessageListResponseDtoImplCopyWith<$Res> {
  __$$ChatMessageListResponseDtoImplCopyWithImpl(
      _$ChatMessageListResponseDtoImpl _value,
      $Res Function(_$ChatMessageListResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
  }) {
    return _then(_$ChatMessageListResponseDtoImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as ChatMessageListDataDto,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChatMessageListResponseDtoImpl implements _ChatMessageListResponseDto {
  const _$ChatMessageListResponseDtoImpl({required this.data});

  factory _$ChatMessageListResponseDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ChatMessageListResponseDtoImplFromJson(json);

  @override
  final ChatMessageListDataDto data;

  @override
  String toString() {
    return 'ChatMessageListResponseDto(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatMessageListResponseDtoImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatMessageListResponseDtoImplCopyWith<_$ChatMessageListResponseDtoImpl>
      get copyWith => __$$ChatMessageListResponseDtoImplCopyWithImpl<
          _$ChatMessageListResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChatMessageListResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _ChatMessageListResponseDto
    implements ChatMessageListResponseDto {
  const factory _ChatMessageListResponseDto(
          {required final ChatMessageListDataDto data}) =
      _$ChatMessageListResponseDtoImpl;

  factory _ChatMessageListResponseDto.fromJson(Map<String, dynamic> json) =
      _$ChatMessageListResponseDtoImpl.fromJson;

  @override
  ChatMessageListDataDto get data;
  @override
  @JsonKey(ignore: true)
  _$$ChatMessageListResponseDtoImplCopyWith<_$ChatMessageListResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ChatMessageListDataDto _$ChatMessageListDataDtoFromJson(
    Map<String, dynamic> json) {
  return _ChatMessageListDataDto.fromJson(json);
}

/// @nodoc
mixin _$ChatMessageListDataDto {
  List<ChatMessageItemDto> get messages => throw _privateConstructorUsedError;
  int? get nextCursor => throw _privateConstructorUsedError;
  bool get hasNext => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ChatMessageListDataDtoCopyWith<ChatMessageListDataDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatMessageListDataDtoCopyWith<$Res> {
  factory $ChatMessageListDataDtoCopyWith(ChatMessageListDataDto value,
          $Res Function(ChatMessageListDataDto) then) =
      _$ChatMessageListDataDtoCopyWithImpl<$Res, ChatMessageListDataDto>;
  @useResult
  $Res call({List<ChatMessageItemDto> messages, int? nextCursor, bool hasNext});
}

/// @nodoc
class _$ChatMessageListDataDtoCopyWithImpl<$Res,
        $Val extends ChatMessageListDataDto>
    implements $ChatMessageListDataDtoCopyWith<$Res> {
  _$ChatMessageListDataDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? messages = null,
    Object? nextCursor = freezed,
    Object? hasNext = null,
  }) {
    return _then(_value.copyWith(
      messages: null == messages
          ? _value.messages
          : messages // ignore: cast_nullable_to_non_nullable
              as List<ChatMessageItemDto>,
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
abstract class _$$ChatMessageListDataDtoImplCopyWith<$Res>
    implements $ChatMessageListDataDtoCopyWith<$Res> {
  factory _$$ChatMessageListDataDtoImplCopyWith(
          _$ChatMessageListDataDtoImpl value,
          $Res Function(_$ChatMessageListDataDtoImpl) then) =
      __$$ChatMessageListDataDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ChatMessageItemDto> messages, int? nextCursor, bool hasNext});
}

/// @nodoc
class __$$ChatMessageListDataDtoImplCopyWithImpl<$Res>
    extends _$ChatMessageListDataDtoCopyWithImpl<$Res,
        _$ChatMessageListDataDtoImpl>
    implements _$$ChatMessageListDataDtoImplCopyWith<$Res> {
  __$$ChatMessageListDataDtoImplCopyWithImpl(
      _$ChatMessageListDataDtoImpl _value,
      $Res Function(_$ChatMessageListDataDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? messages = null,
    Object? nextCursor = freezed,
    Object? hasNext = null,
  }) {
    return _then(_$ChatMessageListDataDtoImpl(
      messages: null == messages
          ? _value._messages
          : messages // ignore: cast_nullable_to_non_nullable
              as List<ChatMessageItemDto>,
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
class _$ChatMessageListDataDtoImpl implements _ChatMessageListDataDto {
  const _$ChatMessageListDataDtoImpl(
      {final List<ChatMessageItemDto> messages = const [],
      this.nextCursor,
      this.hasNext = false})
      : _messages = messages;

  factory _$ChatMessageListDataDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChatMessageListDataDtoImplFromJson(json);

  final List<ChatMessageItemDto> _messages;
  @override
  @JsonKey()
  List<ChatMessageItemDto> get messages {
    if (_messages is EqualUnmodifiableListView) return _messages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_messages);
  }

  @override
  final int? nextCursor;
  @override
  @JsonKey()
  final bool hasNext;

  @override
  String toString() {
    return 'ChatMessageListDataDto(messages: $messages, nextCursor: $nextCursor, hasNext: $hasNext)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatMessageListDataDtoImpl &&
            const DeepCollectionEquality().equals(other._messages, _messages) &&
            (identical(other.nextCursor, nextCursor) ||
                other.nextCursor == nextCursor) &&
            (identical(other.hasNext, hasNext) || other.hasNext == hasNext));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_messages), nextCursor, hasNext);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatMessageListDataDtoImplCopyWith<_$ChatMessageListDataDtoImpl>
      get copyWith => __$$ChatMessageListDataDtoImplCopyWithImpl<
          _$ChatMessageListDataDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChatMessageListDataDtoImplToJson(
      this,
    );
  }
}

abstract class _ChatMessageListDataDto implements ChatMessageListDataDto {
  const factory _ChatMessageListDataDto(
      {final List<ChatMessageItemDto> messages,
      final int? nextCursor,
      final bool hasNext}) = _$ChatMessageListDataDtoImpl;

  factory _ChatMessageListDataDto.fromJson(Map<String, dynamic> json) =
      _$ChatMessageListDataDtoImpl.fromJson;

  @override
  List<ChatMessageItemDto> get messages;
  @override
  int? get nextCursor;
  @override
  bool get hasNext;
  @override
  @JsonKey(ignore: true)
  _$$ChatMessageListDataDtoImplCopyWith<_$ChatMessageListDataDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ChatMessageItemDto _$ChatMessageItemDtoFromJson(Map<String, dynamic> json) {
  return _ChatMessageItemDto.fromJson(json);
}

/// @nodoc
mixin _$ChatMessageItemDto {
  int get messageId => throw _privateConstructorUsedError;
  int get senderId => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String get createdAt =>
      throw _privateConstructorUsedError; // 추가 사용자 정보 (멤버 목록에서 조합)
  String? get senderNickname => throw _privateConstructorUsedError;
  String? get senderProfileImage => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ChatMessageItemDtoCopyWith<ChatMessageItemDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatMessageItemDtoCopyWith<$Res> {
  factory $ChatMessageItemDtoCopyWith(
          ChatMessageItemDto value, $Res Function(ChatMessageItemDto) then) =
      _$ChatMessageItemDtoCopyWithImpl<$Res, ChatMessageItemDto>;
  @useResult
  $Res call(
      {int messageId,
      int senderId,
      String content,
      String type,
      String createdAt,
      String? senderNickname,
      String? senderProfileImage});
}

/// @nodoc
class _$ChatMessageItemDtoCopyWithImpl<$Res, $Val extends ChatMessageItemDto>
    implements $ChatMessageItemDtoCopyWith<$Res> {
  _$ChatMessageItemDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? messageId = null,
    Object? senderId = null,
    Object? content = null,
    Object? type = null,
    Object? createdAt = null,
    Object? senderNickname = freezed,
    Object? senderProfileImage = freezed,
  }) {
    return _then(_value.copyWith(
      messageId: null == messageId
          ? _value.messageId
          : messageId // ignore: cast_nullable_to_non_nullable
              as int,
      senderId: null == senderId
          ? _value.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as int,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      senderNickname: freezed == senderNickname
          ? _value.senderNickname
          : senderNickname // ignore: cast_nullable_to_non_nullable
              as String?,
      senderProfileImage: freezed == senderProfileImage
          ? _value.senderProfileImage
          : senderProfileImage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChatMessageItemDtoImplCopyWith<$Res>
    implements $ChatMessageItemDtoCopyWith<$Res> {
  factory _$$ChatMessageItemDtoImplCopyWith(_$ChatMessageItemDtoImpl value,
          $Res Function(_$ChatMessageItemDtoImpl) then) =
      __$$ChatMessageItemDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int messageId,
      int senderId,
      String content,
      String type,
      String createdAt,
      String? senderNickname,
      String? senderProfileImage});
}

/// @nodoc
class __$$ChatMessageItemDtoImplCopyWithImpl<$Res>
    extends _$ChatMessageItemDtoCopyWithImpl<$Res, _$ChatMessageItemDtoImpl>
    implements _$$ChatMessageItemDtoImplCopyWith<$Res> {
  __$$ChatMessageItemDtoImplCopyWithImpl(_$ChatMessageItemDtoImpl _value,
      $Res Function(_$ChatMessageItemDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? messageId = null,
    Object? senderId = null,
    Object? content = null,
    Object? type = null,
    Object? createdAt = null,
    Object? senderNickname = freezed,
    Object? senderProfileImage = freezed,
  }) {
    return _then(_$ChatMessageItemDtoImpl(
      messageId: null == messageId
          ? _value.messageId
          : messageId // ignore: cast_nullable_to_non_nullable
              as int,
      senderId: null == senderId
          ? _value.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as int,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
      senderNickname: freezed == senderNickname
          ? _value.senderNickname
          : senderNickname // ignore: cast_nullable_to_non_nullable
              as String?,
      senderProfileImage: freezed == senderProfileImage
          ? _value.senderProfileImage
          : senderProfileImage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChatMessageItemDtoImpl implements _ChatMessageItemDto {
  const _$ChatMessageItemDtoImpl(
      {required this.messageId,
      required this.senderId,
      required this.content,
      required this.type,
      required this.createdAt,
      this.senderNickname,
      this.senderProfileImage});

  factory _$ChatMessageItemDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChatMessageItemDtoImplFromJson(json);

  @override
  final int messageId;
  @override
  final int senderId;
  @override
  final String content;
  @override
  final String type;
  @override
  final String createdAt;
// 추가 사용자 정보 (멤버 목록에서 조합)
  @override
  final String? senderNickname;
  @override
  final String? senderProfileImage;

  @override
  String toString() {
    return 'ChatMessageItemDto(messageId: $messageId, senderId: $senderId, content: $content, type: $type, createdAt: $createdAt, senderNickname: $senderNickname, senderProfileImage: $senderProfileImage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatMessageItemDtoImpl &&
            (identical(other.messageId, messageId) ||
                other.messageId == messageId) &&
            (identical(other.senderId, senderId) ||
                other.senderId == senderId) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.senderNickname, senderNickname) ||
                other.senderNickname == senderNickname) &&
            (identical(other.senderProfileImage, senderProfileImage) ||
                other.senderProfileImage == senderProfileImage));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, messageId, senderId, content,
      type, createdAt, senderNickname, senderProfileImage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatMessageItemDtoImplCopyWith<_$ChatMessageItemDtoImpl> get copyWith =>
      __$$ChatMessageItemDtoImplCopyWithImpl<_$ChatMessageItemDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChatMessageItemDtoImplToJson(
      this,
    );
  }
}

abstract class _ChatMessageItemDto implements ChatMessageItemDto {
  const factory _ChatMessageItemDto(
      {required final int messageId,
      required final int senderId,
      required final String content,
      required final String type,
      required final String createdAt,
      final String? senderNickname,
      final String? senderProfileImage}) = _$ChatMessageItemDtoImpl;

  factory _ChatMessageItemDto.fromJson(Map<String, dynamic> json) =
      _$ChatMessageItemDtoImpl.fromJson;

  @override
  int get messageId;
  @override
  int get senderId;
  @override
  String get content;
  @override
  String get type;
  @override
  String get createdAt;
  @override // 추가 사용자 정보 (멤버 목록에서 조합)
  String? get senderNickname;
  @override
  String? get senderProfileImage;
  @override
  @JsonKey(ignore: true)
  _$$ChatMessageItemDtoImplCopyWith<_$ChatMessageItemDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ChatMessageBroadcastDto _$ChatMessageBroadcastDtoFromJson(
    Map<String, dynamic> json) {
  return _ChatMessageBroadcastDto.fromJson(json);
}

/// @nodoc
mixin _$ChatMessageBroadcastDto {
  int get messageId => throw _privateConstructorUsedError;
  int get roomId => throw _privateConstructorUsedError;
  int get userId => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ChatMessageBroadcastDtoCopyWith<ChatMessageBroadcastDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatMessageBroadcastDtoCopyWith<$Res> {
  factory $ChatMessageBroadcastDtoCopyWith(ChatMessageBroadcastDto value,
          $Res Function(ChatMessageBroadcastDto) then) =
      _$ChatMessageBroadcastDtoCopyWithImpl<$Res, ChatMessageBroadcastDto>;
  @useResult
  $Res call(
      {int messageId,
      int roomId,
      int userId,
      String type,
      String content,
      String createdAt});
}

/// @nodoc
class _$ChatMessageBroadcastDtoCopyWithImpl<$Res,
        $Val extends ChatMessageBroadcastDto>
    implements $ChatMessageBroadcastDtoCopyWith<$Res> {
  _$ChatMessageBroadcastDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? messageId = null,
    Object? roomId = null,
    Object? userId = null,
    Object? type = null,
    Object? content = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      messageId: null == messageId
          ? _value.messageId
          : messageId // ignore: cast_nullable_to_non_nullable
              as int,
      roomId: null == roomId
          ? _value.roomId
          : roomId // ignore: cast_nullable_to_non_nullable
              as int,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChatMessageBroadcastDtoImplCopyWith<$Res>
    implements $ChatMessageBroadcastDtoCopyWith<$Res> {
  factory _$$ChatMessageBroadcastDtoImplCopyWith(
          _$ChatMessageBroadcastDtoImpl value,
          $Res Function(_$ChatMessageBroadcastDtoImpl) then) =
      __$$ChatMessageBroadcastDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int messageId,
      int roomId,
      int userId,
      String type,
      String content,
      String createdAt});
}

/// @nodoc
class __$$ChatMessageBroadcastDtoImplCopyWithImpl<$Res>
    extends _$ChatMessageBroadcastDtoCopyWithImpl<$Res,
        _$ChatMessageBroadcastDtoImpl>
    implements _$$ChatMessageBroadcastDtoImplCopyWith<$Res> {
  __$$ChatMessageBroadcastDtoImplCopyWithImpl(
      _$ChatMessageBroadcastDtoImpl _value,
      $Res Function(_$ChatMessageBroadcastDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? messageId = null,
    Object? roomId = null,
    Object? userId = null,
    Object? type = null,
    Object? content = null,
    Object? createdAt = null,
  }) {
    return _then(_$ChatMessageBroadcastDtoImpl(
      messageId: null == messageId
          ? _value.messageId
          : messageId // ignore: cast_nullable_to_non_nullable
              as int,
      roomId: null == roomId
          ? _value.roomId
          : roomId // ignore: cast_nullable_to_non_nullable
              as int,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChatMessageBroadcastDtoImpl implements _ChatMessageBroadcastDto {
  const _$ChatMessageBroadcastDtoImpl(
      {required this.messageId,
      required this.roomId,
      required this.userId,
      required this.type,
      required this.content,
      required this.createdAt});

  factory _$ChatMessageBroadcastDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChatMessageBroadcastDtoImplFromJson(json);

  @override
  final int messageId;
  @override
  final int roomId;
  @override
  final int userId;
  @override
  final String type;
  @override
  final String content;
  @override
  final String createdAt;

  @override
  String toString() {
    return 'ChatMessageBroadcastDto(messageId: $messageId, roomId: $roomId, userId: $userId, type: $type, content: $content, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatMessageBroadcastDtoImpl &&
            (identical(other.messageId, messageId) ||
                other.messageId == messageId) &&
            (identical(other.roomId, roomId) || other.roomId == roomId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, messageId, roomId, userId, type, content, createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatMessageBroadcastDtoImplCopyWith<_$ChatMessageBroadcastDtoImpl>
      get copyWith => __$$ChatMessageBroadcastDtoImplCopyWithImpl<
          _$ChatMessageBroadcastDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChatMessageBroadcastDtoImplToJson(
      this,
    );
  }
}

abstract class _ChatMessageBroadcastDto implements ChatMessageBroadcastDto {
  const factory _ChatMessageBroadcastDto(
      {required final int messageId,
      required final int roomId,
      required final int userId,
      required final String type,
      required final String content,
      required final String createdAt}) = _$ChatMessageBroadcastDtoImpl;

  factory _ChatMessageBroadcastDto.fromJson(Map<String, dynamic> json) =
      _$ChatMessageBroadcastDtoImpl.fromJson;

  @override
  int get messageId;
  @override
  int get roomId;
  @override
  int get userId;
  @override
  String get type;
  @override
  String get content;
  @override
  String get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$ChatMessageBroadcastDtoImplCopyWith<_$ChatMessageBroadcastDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ChatSendRequestDto _$ChatSendRequestDtoFromJson(Map<String, dynamic> json) {
  return _ChatSendRequestDto.fromJson(json);
}

/// @nodoc
mixin _$ChatSendRequestDto {
  String get content => throw _privateConstructorUsedError;
  int get senderId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ChatSendRequestDtoCopyWith<ChatSendRequestDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatSendRequestDtoCopyWith<$Res> {
  factory $ChatSendRequestDtoCopyWith(
          ChatSendRequestDto value, $Res Function(ChatSendRequestDto) then) =
      _$ChatSendRequestDtoCopyWithImpl<$Res, ChatSendRequestDto>;
  @useResult
  $Res call({String content, int senderId});
}

/// @nodoc
class _$ChatSendRequestDtoCopyWithImpl<$Res, $Val extends ChatSendRequestDto>
    implements $ChatSendRequestDtoCopyWith<$Res> {
  _$ChatSendRequestDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? content = null,
    Object? senderId = null,
  }) {
    return _then(_value.copyWith(
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      senderId: null == senderId
          ? _value.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChatSendRequestDtoImplCopyWith<$Res>
    implements $ChatSendRequestDtoCopyWith<$Res> {
  factory _$$ChatSendRequestDtoImplCopyWith(_$ChatSendRequestDtoImpl value,
          $Res Function(_$ChatSendRequestDtoImpl) then) =
      __$$ChatSendRequestDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String content, int senderId});
}

/// @nodoc
class __$$ChatSendRequestDtoImplCopyWithImpl<$Res>
    extends _$ChatSendRequestDtoCopyWithImpl<$Res, _$ChatSendRequestDtoImpl>
    implements _$$ChatSendRequestDtoImplCopyWith<$Res> {
  __$$ChatSendRequestDtoImplCopyWithImpl(_$ChatSendRequestDtoImpl _value,
      $Res Function(_$ChatSendRequestDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? content = null,
    Object? senderId = null,
  }) {
    return _then(_$ChatSendRequestDtoImpl(
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      senderId: null == senderId
          ? _value.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChatSendRequestDtoImpl implements _ChatSendRequestDto {
  const _$ChatSendRequestDtoImpl(
      {required this.content, required this.senderId});

  factory _$ChatSendRequestDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChatSendRequestDtoImplFromJson(json);

  @override
  final String content;
  @override
  final int senderId;

  @override
  String toString() {
    return 'ChatSendRequestDto(content: $content, senderId: $senderId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatSendRequestDtoImpl &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.senderId, senderId) ||
                other.senderId == senderId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, content, senderId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatSendRequestDtoImplCopyWith<_$ChatSendRequestDtoImpl> get copyWith =>
      __$$ChatSendRequestDtoImplCopyWithImpl<_$ChatSendRequestDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChatSendRequestDtoImplToJson(
      this,
    );
  }
}

abstract class _ChatSendRequestDto implements ChatSendRequestDto {
  const factory _ChatSendRequestDto(
      {required final String content,
      required final int senderId}) = _$ChatSendRequestDtoImpl;

  factory _ChatSendRequestDto.fromJson(Map<String, dynamic> json) =
      _$ChatSendRequestDtoImpl.fromJson;

  @override
  String get content;
  @override
  int get senderId;
  @override
  @JsonKey(ignore: true)
  _$$ChatSendRequestDtoImplCopyWith<_$ChatSendRequestDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
