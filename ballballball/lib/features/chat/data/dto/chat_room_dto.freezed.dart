// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_room_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ChatRoomListResponseDto _$ChatRoomListResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _ChatRoomListResponseDto.fromJson(json);
}

/// @nodoc
mixin _$ChatRoomListResponseDto {
  ChatRoomListDataDto get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ChatRoomListResponseDtoCopyWith<ChatRoomListResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatRoomListResponseDtoCopyWith<$Res> {
  factory $ChatRoomListResponseDtoCopyWith(ChatRoomListResponseDto value,
          $Res Function(ChatRoomListResponseDto) then) =
      _$ChatRoomListResponseDtoCopyWithImpl<$Res, ChatRoomListResponseDto>;
  @useResult
  $Res call({ChatRoomListDataDto data});

  $ChatRoomListDataDtoCopyWith<$Res> get data;
}

/// @nodoc
class _$ChatRoomListResponseDtoCopyWithImpl<$Res,
        $Val extends ChatRoomListResponseDto>
    implements $ChatRoomListResponseDtoCopyWith<$Res> {
  _$ChatRoomListResponseDtoCopyWithImpl(this._value, this._then);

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
              as ChatRoomListDataDto,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ChatRoomListDataDtoCopyWith<$Res> get data {
    return $ChatRoomListDataDtoCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ChatRoomListResponseDtoImplCopyWith<$Res>
    implements $ChatRoomListResponseDtoCopyWith<$Res> {
  factory _$$ChatRoomListResponseDtoImplCopyWith(
          _$ChatRoomListResponseDtoImpl value,
          $Res Function(_$ChatRoomListResponseDtoImpl) then) =
      __$$ChatRoomListResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ChatRoomListDataDto data});

  @override
  $ChatRoomListDataDtoCopyWith<$Res> get data;
}

/// @nodoc
class __$$ChatRoomListResponseDtoImplCopyWithImpl<$Res>
    extends _$ChatRoomListResponseDtoCopyWithImpl<$Res,
        _$ChatRoomListResponseDtoImpl>
    implements _$$ChatRoomListResponseDtoImplCopyWith<$Res> {
  __$$ChatRoomListResponseDtoImplCopyWithImpl(
      _$ChatRoomListResponseDtoImpl _value,
      $Res Function(_$ChatRoomListResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
  }) {
    return _then(_$ChatRoomListResponseDtoImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as ChatRoomListDataDto,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChatRoomListResponseDtoImpl implements _ChatRoomListResponseDto {
  const _$ChatRoomListResponseDtoImpl({required this.data});

  factory _$ChatRoomListResponseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChatRoomListResponseDtoImplFromJson(json);

  @override
  final ChatRoomListDataDto data;

  @override
  String toString() {
    return 'ChatRoomListResponseDto(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatRoomListResponseDtoImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatRoomListResponseDtoImplCopyWith<_$ChatRoomListResponseDtoImpl>
      get copyWith => __$$ChatRoomListResponseDtoImplCopyWithImpl<
          _$ChatRoomListResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChatRoomListResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _ChatRoomListResponseDto implements ChatRoomListResponseDto {
  const factory _ChatRoomListResponseDto(
          {required final ChatRoomListDataDto data}) =
      _$ChatRoomListResponseDtoImpl;

  factory _ChatRoomListResponseDto.fromJson(Map<String, dynamic> json) =
      _$ChatRoomListResponseDtoImpl.fromJson;

  @override
  ChatRoomListDataDto get data;
  @override
  @JsonKey(ignore: true)
  _$$ChatRoomListResponseDtoImplCopyWith<_$ChatRoomListResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ChatRoomListDataDto _$ChatRoomListDataDtoFromJson(Map<String, dynamic> json) {
  return _ChatRoomListDataDto.fromJson(json);
}

/// @nodoc
mixin _$ChatRoomListDataDto {
  @JsonKey(name: 'items')
  List<ChatRoomListItemDto> get rooms => throw _privateConstructorUsedError;
  int? get nextCursor => throw _privateConstructorUsedError;
  bool get hasNext => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ChatRoomListDataDtoCopyWith<ChatRoomListDataDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatRoomListDataDtoCopyWith<$Res> {
  factory $ChatRoomListDataDtoCopyWith(
          ChatRoomListDataDto value, $Res Function(ChatRoomListDataDto) then) =
      _$ChatRoomListDataDtoCopyWithImpl<$Res, ChatRoomListDataDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'items') List<ChatRoomListItemDto> rooms,
      int? nextCursor,
      bool hasNext});
}

/// @nodoc
class _$ChatRoomListDataDtoCopyWithImpl<$Res, $Val extends ChatRoomListDataDto>
    implements $ChatRoomListDataDtoCopyWith<$Res> {
  _$ChatRoomListDataDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rooms = null,
    Object? nextCursor = freezed,
    Object? hasNext = null,
  }) {
    return _then(_value.copyWith(
      rooms: null == rooms
          ? _value.rooms
          : rooms // ignore: cast_nullable_to_non_nullable
              as List<ChatRoomListItemDto>,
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
abstract class _$$ChatRoomListDataDtoImplCopyWith<$Res>
    implements $ChatRoomListDataDtoCopyWith<$Res> {
  factory _$$ChatRoomListDataDtoImplCopyWith(_$ChatRoomListDataDtoImpl value,
          $Res Function(_$ChatRoomListDataDtoImpl) then) =
      __$$ChatRoomListDataDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'items') List<ChatRoomListItemDto> rooms,
      int? nextCursor,
      bool hasNext});
}

/// @nodoc
class __$$ChatRoomListDataDtoImplCopyWithImpl<$Res>
    extends _$ChatRoomListDataDtoCopyWithImpl<$Res, _$ChatRoomListDataDtoImpl>
    implements _$$ChatRoomListDataDtoImplCopyWith<$Res> {
  __$$ChatRoomListDataDtoImplCopyWithImpl(_$ChatRoomListDataDtoImpl _value,
      $Res Function(_$ChatRoomListDataDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? rooms = null,
    Object? nextCursor = freezed,
    Object? hasNext = null,
  }) {
    return _then(_$ChatRoomListDataDtoImpl(
      rooms: null == rooms
          ? _value._rooms
          : rooms // ignore: cast_nullable_to_non_nullable
              as List<ChatRoomListItemDto>,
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
class _$ChatRoomListDataDtoImpl implements _ChatRoomListDataDto {
  const _$ChatRoomListDataDtoImpl(
      {@JsonKey(name: 'items') final List<ChatRoomListItemDto> rooms = const [],
      this.nextCursor,
      this.hasNext = false})
      : _rooms = rooms;

  factory _$ChatRoomListDataDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChatRoomListDataDtoImplFromJson(json);

  final List<ChatRoomListItemDto> _rooms;
  @override
  @JsonKey(name: 'items')
  List<ChatRoomListItemDto> get rooms {
    if (_rooms is EqualUnmodifiableListView) return _rooms;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rooms);
  }

  @override
  final int? nextCursor;
  @override
  @JsonKey()
  final bool hasNext;

  @override
  String toString() {
    return 'ChatRoomListDataDto(rooms: $rooms, nextCursor: $nextCursor, hasNext: $hasNext)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatRoomListDataDtoImpl &&
            const DeepCollectionEquality().equals(other._rooms, _rooms) &&
            (identical(other.nextCursor, nextCursor) ||
                other.nextCursor == nextCursor) &&
            (identical(other.hasNext, hasNext) || other.hasNext == hasNext));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_rooms), nextCursor, hasNext);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatRoomListDataDtoImplCopyWith<_$ChatRoomListDataDtoImpl> get copyWith =>
      __$$ChatRoomListDataDtoImplCopyWithImpl<_$ChatRoomListDataDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChatRoomListDataDtoImplToJson(
      this,
    );
  }
}

abstract class _ChatRoomListDataDto implements ChatRoomListDataDto {
  const factory _ChatRoomListDataDto(
      {@JsonKey(name: 'items') final List<ChatRoomListItemDto> rooms,
      final int? nextCursor,
      final bool hasNext}) = _$ChatRoomListDataDtoImpl;

  factory _ChatRoomListDataDto.fromJson(Map<String, dynamic> json) =
      _$ChatRoomListDataDtoImpl.fromJson;

  @override
  @JsonKey(name: 'items')
  List<ChatRoomListItemDto> get rooms;
  @override
  int? get nextCursor;
  @override
  bool get hasNext;
  @override
  @JsonKey(ignore: true)
  _$$ChatRoomListDataDtoImplCopyWith<_$ChatRoomListDataDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ChatRoomListItemDto _$ChatRoomListItemDtoFromJson(Map<String, dynamic> json) {
  return _ChatRoomListItemDto.fromJson(json);
}

/// @nodoc
mixin _$ChatRoomListItemDto {
  int get roomId => throw _privateConstructorUsedError;
  String get roomType => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get roomStatus => throw _privateConstructorUsedError;
  int? get lastMessageId => throw _privateConstructorUsedError;
  int? get lastMessageUserId => throw _privateConstructorUsedError;
  String? get lastMessageType => throw _privateConstructorUsedError;
  String? get lastMessageContent => throw _privateConstructorUsedError;
  String? get lastMessageCreatedAt => throw _privateConstructorUsedError;
  int get unreadCount => throw _privateConstructorUsedError;
  int get companionId => throw _privateConstructorUsedError;
  String? get companionTitle => throw _privateConstructorUsedError;
  int get memberCount => throw _privateConstructorUsedError;
  int get maxParticipants => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ChatRoomListItemDtoCopyWith<ChatRoomListItemDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatRoomListItemDtoCopyWith<$Res> {
  factory $ChatRoomListItemDtoCopyWith(
          ChatRoomListItemDto value, $Res Function(ChatRoomListItemDto) then) =
      _$ChatRoomListItemDtoCopyWithImpl<$Res, ChatRoomListItemDto>;
  @useResult
  $Res call(
      {int roomId,
      String roomType,
      String title,
      String roomStatus,
      int? lastMessageId,
      int? lastMessageUserId,
      String? lastMessageType,
      String? lastMessageContent,
      String? lastMessageCreatedAt,
      int unreadCount,
      int companionId,
      String? companionTitle,
      int memberCount,
      int maxParticipants});
}

/// @nodoc
class _$ChatRoomListItemDtoCopyWithImpl<$Res, $Val extends ChatRoomListItemDto>
    implements $ChatRoomListItemDtoCopyWith<$Res> {
  _$ChatRoomListItemDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? roomId = null,
    Object? roomType = null,
    Object? title = null,
    Object? roomStatus = null,
    Object? lastMessageId = freezed,
    Object? lastMessageUserId = freezed,
    Object? lastMessageType = freezed,
    Object? lastMessageContent = freezed,
    Object? lastMessageCreatedAt = freezed,
    Object? unreadCount = null,
    Object? companionId = null,
    Object? companionTitle = freezed,
    Object? memberCount = null,
    Object? maxParticipants = null,
  }) {
    return _then(_value.copyWith(
      roomId: null == roomId
          ? _value.roomId
          : roomId // ignore: cast_nullable_to_non_nullable
              as int,
      roomType: null == roomType
          ? _value.roomType
          : roomType // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      roomStatus: null == roomStatus
          ? _value.roomStatus
          : roomStatus // ignore: cast_nullable_to_non_nullable
              as String,
      lastMessageId: freezed == lastMessageId
          ? _value.lastMessageId
          : lastMessageId // ignore: cast_nullable_to_non_nullable
              as int?,
      lastMessageUserId: freezed == lastMessageUserId
          ? _value.lastMessageUserId
          : lastMessageUserId // ignore: cast_nullable_to_non_nullable
              as int?,
      lastMessageType: freezed == lastMessageType
          ? _value.lastMessageType
          : lastMessageType // ignore: cast_nullable_to_non_nullable
              as String?,
      lastMessageContent: freezed == lastMessageContent
          ? _value.lastMessageContent
          : lastMessageContent // ignore: cast_nullable_to_non_nullable
              as String?,
      lastMessageCreatedAt: freezed == lastMessageCreatedAt
          ? _value.lastMessageCreatedAt
          : lastMessageCreatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      unreadCount: null == unreadCount
          ? _value.unreadCount
          : unreadCount // ignore: cast_nullable_to_non_nullable
              as int,
      companionId: null == companionId
          ? _value.companionId
          : companionId // ignore: cast_nullable_to_non_nullable
              as int,
      companionTitle: freezed == companionTitle
          ? _value.companionTitle
          : companionTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      memberCount: null == memberCount
          ? _value.memberCount
          : memberCount // ignore: cast_nullable_to_non_nullable
              as int,
      maxParticipants: null == maxParticipants
          ? _value.maxParticipants
          : maxParticipants // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChatRoomListItemDtoImplCopyWith<$Res>
    implements $ChatRoomListItemDtoCopyWith<$Res> {
  factory _$$ChatRoomListItemDtoImplCopyWith(_$ChatRoomListItemDtoImpl value,
          $Res Function(_$ChatRoomListItemDtoImpl) then) =
      __$$ChatRoomListItemDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int roomId,
      String roomType,
      String title,
      String roomStatus,
      int? lastMessageId,
      int? lastMessageUserId,
      String? lastMessageType,
      String? lastMessageContent,
      String? lastMessageCreatedAt,
      int unreadCount,
      int companionId,
      String? companionTitle,
      int memberCount,
      int maxParticipants});
}

/// @nodoc
class __$$ChatRoomListItemDtoImplCopyWithImpl<$Res>
    extends _$ChatRoomListItemDtoCopyWithImpl<$Res, _$ChatRoomListItemDtoImpl>
    implements _$$ChatRoomListItemDtoImplCopyWith<$Res> {
  __$$ChatRoomListItemDtoImplCopyWithImpl(_$ChatRoomListItemDtoImpl _value,
      $Res Function(_$ChatRoomListItemDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? roomId = null,
    Object? roomType = null,
    Object? title = null,
    Object? roomStatus = null,
    Object? lastMessageId = freezed,
    Object? lastMessageUserId = freezed,
    Object? lastMessageType = freezed,
    Object? lastMessageContent = freezed,
    Object? lastMessageCreatedAt = freezed,
    Object? unreadCount = null,
    Object? companionId = null,
    Object? companionTitle = freezed,
    Object? memberCount = null,
    Object? maxParticipants = null,
  }) {
    return _then(_$ChatRoomListItemDtoImpl(
      roomId: null == roomId
          ? _value.roomId
          : roomId // ignore: cast_nullable_to_non_nullable
              as int,
      roomType: null == roomType
          ? _value.roomType
          : roomType // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      roomStatus: null == roomStatus
          ? _value.roomStatus
          : roomStatus // ignore: cast_nullable_to_non_nullable
              as String,
      lastMessageId: freezed == lastMessageId
          ? _value.lastMessageId
          : lastMessageId // ignore: cast_nullable_to_non_nullable
              as int?,
      lastMessageUserId: freezed == lastMessageUserId
          ? _value.lastMessageUserId
          : lastMessageUserId // ignore: cast_nullable_to_non_nullable
              as int?,
      lastMessageType: freezed == lastMessageType
          ? _value.lastMessageType
          : lastMessageType // ignore: cast_nullable_to_non_nullable
              as String?,
      lastMessageContent: freezed == lastMessageContent
          ? _value.lastMessageContent
          : lastMessageContent // ignore: cast_nullable_to_non_nullable
              as String?,
      lastMessageCreatedAt: freezed == lastMessageCreatedAt
          ? _value.lastMessageCreatedAt
          : lastMessageCreatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      unreadCount: null == unreadCount
          ? _value.unreadCount
          : unreadCount // ignore: cast_nullable_to_non_nullable
              as int,
      companionId: null == companionId
          ? _value.companionId
          : companionId // ignore: cast_nullable_to_non_nullable
              as int,
      companionTitle: freezed == companionTitle
          ? _value.companionTitle
          : companionTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      memberCount: null == memberCount
          ? _value.memberCount
          : memberCount // ignore: cast_nullable_to_non_nullable
              as int,
      maxParticipants: null == maxParticipants
          ? _value.maxParticipants
          : maxParticipants // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChatRoomListItemDtoImpl implements _ChatRoomListItemDto {
  const _$ChatRoomListItemDtoImpl(
      {required this.roomId,
      required this.roomType,
      this.title = '',
      required this.roomStatus,
      this.lastMessageId,
      this.lastMessageUserId,
      this.lastMessageType,
      this.lastMessageContent,
      this.lastMessageCreatedAt,
      this.unreadCount = 0,
      this.companionId = 0,
      this.companionTitle,
      this.memberCount = 0,
      this.maxParticipants = 0});

  factory _$ChatRoomListItemDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChatRoomListItemDtoImplFromJson(json);

  @override
  final int roomId;
  @override
  final String roomType;
  @override
  @JsonKey()
  final String title;
  @override
  final String roomStatus;
  @override
  final int? lastMessageId;
  @override
  final int? lastMessageUserId;
  @override
  final String? lastMessageType;
  @override
  final String? lastMessageContent;
  @override
  final String? lastMessageCreatedAt;
  @override
  @JsonKey()
  final int unreadCount;
  @override
  @JsonKey()
  final int companionId;
  @override
  final String? companionTitle;
  @override
  @JsonKey()
  final int memberCount;
  @override
  @JsonKey()
  final int maxParticipants;

  @override
  String toString() {
    return 'ChatRoomListItemDto(roomId: $roomId, roomType: $roomType, title: $title, roomStatus: $roomStatus, lastMessageId: $lastMessageId, lastMessageUserId: $lastMessageUserId, lastMessageType: $lastMessageType, lastMessageContent: $lastMessageContent, lastMessageCreatedAt: $lastMessageCreatedAt, unreadCount: $unreadCount, companionId: $companionId, companionTitle: $companionTitle, memberCount: $memberCount, maxParticipants: $maxParticipants)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatRoomListItemDtoImpl &&
            (identical(other.roomId, roomId) || other.roomId == roomId) &&
            (identical(other.roomType, roomType) ||
                other.roomType == roomType) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.roomStatus, roomStatus) ||
                other.roomStatus == roomStatus) &&
            (identical(other.lastMessageId, lastMessageId) ||
                other.lastMessageId == lastMessageId) &&
            (identical(other.lastMessageUserId, lastMessageUserId) ||
                other.lastMessageUserId == lastMessageUserId) &&
            (identical(other.lastMessageType, lastMessageType) ||
                other.lastMessageType == lastMessageType) &&
            (identical(other.lastMessageContent, lastMessageContent) ||
                other.lastMessageContent == lastMessageContent) &&
            (identical(other.lastMessageCreatedAt, lastMessageCreatedAt) ||
                other.lastMessageCreatedAt == lastMessageCreatedAt) &&
            (identical(other.unreadCount, unreadCount) ||
                other.unreadCount == unreadCount) &&
            (identical(other.companionId, companionId) ||
                other.companionId == companionId) &&
            (identical(other.companionTitle, companionTitle) ||
                other.companionTitle == companionTitle) &&
            (identical(other.memberCount, memberCount) ||
                other.memberCount == memberCount) &&
            (identical(other.maxParticipants, maxParticipants) ||
                other.maxParticipants == maxParticipants));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      roomId,
      roomType,
      title,
      roomStatus,
      lastMessageId,
      lastMessageUserId,
      lastMessageType,
      lastMessageContent,
      lastMessageCreatedAt,
      unreadCount,
      companionId,
      companionTitle,
      memberCount,
      maxParticipants);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatRoomListItemDtoImplCopyWith<_$ChatRoomListItemDtoImpl> get copyWith =>
      __$$ChatRoomListItemDtoImplCopyWithImpl<_$ChatRoomListItemDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChatRoomListItemDtoImplToJson(
      this,
    );
  }
}

abstract class _ChatRoomListItemDto implements ChatRoomListItemDto {
  const factory _ChatRoomListItemDto(
      {required final int roomId,
      required final String roomType,
      final String title,
      required final String roomStatus,
      final int? lastMessageId,
      final int? lastMessageUserId,
      final String? lastMessageType,
      final String? lastMessageContent,
      final String? lastMessageCreatedAt,
      final int unreadCount,
      final int companionId,
      final String? companionTitle,
      final int memberCount,
      final int maxParticipants}) = _$ChatRoomListItemDtoImpl;

  factory _ChatRoomListItemDto.fromJson(Map<String, dynamic> json) =
      _$ChatRoomListItemDtoImpl.fromJson;

  @override
  int get roomId;
  @override
  String get roomType;
  @override
  String get title;
  @override
  String get roomStatus;
  @override
  int? get lastMessageId;
  @override
  int? get lastMessageUserId;
  @override
  String? get lastMessageType;
  @override
  String? get lastMessageContent;
  @override
  String? get lastMessageCreatedAt;
  @override
  int get unreadCount;
  @override
  int get companionId;
  @override
  String? get companionTitle;
  @override
  int get memberCount;
  @override
  int get maxParticipants;
  @override
  @JsonKey(ignore: true)
  _$$ChatRoomListItemDtoImplCopyWith<_$ChatRoomListItemDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ChatRoomMemberListResponseDto _$ChatRoomMemberListResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _ChatRoomMemberListResponseDto.fromJson(json);
}

/// @nodoc
mixin _$ChatRoomMemberListResponseDto {
  ChatRoomMemberListDataDto get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ChatRoomMemberListResponseDtoCopyWith<ChatRoomMemberListResponseDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatRoomMemberListResponseDtoCopyWith<$Res> {
  factory $ChatRoomMemberListResponseDtoCopyWith(
          ChatRoomMemberListResponseDto value,
          $Res Function(ChatRoomMemberListResponseDto) then) =
      _$ChatRoomMemberListResponseDtoCopyWithImpl<$Res,
          ChatRoomMemberListResponseDto>;
  @useResult
  $Res call({ChatRoomMemberListDataDto data});

  $ChatRoomMemberListDataDtoCopyWith<$Res> get data;
}

/// @nodoc
class _$ChatRoomMemberListResponseDtoCopyWithImpl<$Res,
        $Val extends ChatRoomMemberListResponseDto>
    implements $ChatRoomMemberListResponseDtoCopyWith<$Res> {
  _$ChatRoomMemberListResponseDtoCopyWithImpl(this._value, this._then);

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
              as ChatRoomMemberListDataDto,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ChatRoomMemberListDataDtoCopyWith<$Res> get data {
    return $ChatRoomMemberListDataDtoCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ChatRoomMemberListResponseDtoImplCopyWith<$Res>
    implements $ChatRoomMemberListResponseDtoCopyWith<$Res> {
  factory _$$ChatRoomMemberListResponseDtoImplCopyWith(
          _$ChatRoomMemberListResponseDtoImpl value,
          $Res Function(_$ChatRoomMemberListResponseDtoImpl) then) =
      __$$ChatRoomMemberListResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({ChatRoomMemberListDataDto data});

  @override
  $ChatRoomMemberListDataDtoCopyWith<$Res> get data;
}

/// @nodoc
class __$$ChatRoomMemberListResponseDtoImplCopyWithImpl<$Res>
    extends _$ChatRoomMemberListResponseDtoCopyWithImpl<$Res,
        _$ChatRoomMemberListResponseDtoImpl>
    implements _$$ChatRoomMemberListResponseDtoImplCopyWith<$Res> {
  __$$ChatRoomMemberListResponseDtoImplCopyWithImpl(
      _$ChatRoomMemberListResponseDtoImpl _value,
      $Res Function(_$ChatRoomMemberListResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
  }) {
    return _then(_$ChatRoomMemberListResponseDtoImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as ChatRoomMemberListDataDto,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChatRoomMemberListResponseDtoImpl
    implements _ChatRoomMemberListResponseDto {
  const _$ChatRoomMemberListResponseDtoImpl({required this.data});

  factory _$ChatRoomMemberListResponseDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ChatRoomMemberListResponseDtoImplFromJson(json);

  @override
  final ChatRoomMemberListDataDto data;

  @override
  String toString() {
    return 'ChatRoomMemberListResponseDto(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatRoomMemberListResponseDtoImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatRoomMemberListResponseDtoImplCopyWith<
          _$ChatRoomMemberListResponseDtoImpl>
      get copyWith => __$$ChatRoomMemberListResponseDtoImplCopyWithImpl<
          _$ChatRoomMemberListResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChatRoomMemberListResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _ChatRoomMemberListResponseDto
    implements ChatRoomMemberListResponseDto {
  const factory _ChatRoomMemberListResponseDto(
          {required final ChatRoomMemberListDataDto data}) =
      _$ChatRoomMemberListResponseDtoImpl;

  factory _ChatRoomMemberListResponseDto.fromJson(Map<String, dynamic> json) =
      _$ChatRoomMemberListResponseDtoImpl.fromJson;

  @override
  ChatRoomMemberListDataDto get data;
  @override
  @JsonKey(ignore: true)
  _$$ChatRoomMemberListResponseDtoImplCopyWith<
          _$ChatRoomMemberListResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ChatRoomMemberListDataDto _$ChatRoomMemberListDataDtoFromJson(
    Map<String, dynamic> json) {
  return _ChatRoomMemberListDataDto.fromJson(json);
}

/// @nodoc
mixin _$ChatRoomMemberListDataDto {
  @JsonKey(name: 'items')
  List<ChatRoomMemberItemDto> get members => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ChatRoomMemberListDataDtoCopyWith<ChatRoomMemberListDataDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatRoomMemberListDataDtoCopyWith<$Res> {
  factory $ChatRoomMemberListDataDtoCopyWith(ChatRoomMemberListDataDto value,
          $Res Function(ChatRoomMemberListDataDto) then) =
      _$ChatRoomMemberListDataDtoCopyWithImpl<$Res, ChatRoomMemberListDataDto>;
  @useResult
  $Res call({@JsonKey(name: 'items') List<ChatRoomMemberItemDto> members});
}

/// @nodoc
class _$ChatRoomMemberListDataDtoCopyWithImpl<$Res,
        $Val extends ChatRoomMemberListDataDto>
    implements $ChatRoomMemberListDataDtoCopyWith<$Res> {
  _$ChatRoomMemberListDataDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? members = null,
  }) {
    return _then(_value.copyWith(
      members: null == members
          ? _value.members
          : members // ignore: cast_nullable_to_non_nullable
              as List<ChatRoomMemberItemDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChatRoomMemberListDataDtoImplCopyWith<$Res>
    implements $ChatRoomMemberListDataDtoCopyWith<$Res> {
  factory _$$ChatRoomMemberListDataDtoImplCopyWith(
          _$ChatRoomMemberListDataDtoImpl value,
          $Res Function(_$ChatRoomMemberListDataDtoImpl) then) =
      __$$ChatRoomMemberListDataDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'items') List<ChatRoomMemberItemDto> members});
}

/// @nodoc
class __$$ChatRoomMemberListDataDtoImplCopyWithImpl<$Res>
    extends _$ChatRoomMemberListDataDtoCopyWithImpl<$Res,
        _$ChatRoomMemberListDataDtoImpl>
    implements _$$ChatRoomMemberListDataDtoImplCopyWith<$Res> {
  __$$ChatRoomMemberListDataDtoImplCopyWithImpl(
      _$ChatRoomMemberListDataDtoImpl _value,
      $Res Function(_$ChatRoomMemberListDataDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? members = null,
  }) {
    return _then(_$ChatRoomMemberListDataDtoImpl(
      members: null == members
          ? _value._members
          : members // ignore: cast_nullable_to_non_nullable
              as List<ChatRoomMemberItemDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChatRoomMemberListDataDtoImpl implements _ChatRoomMemberListDataDto {
  const _$ChatRoomMemberListDataDtoImpl(
      {@JsonKey(name: 'items')
      final List<ChatRoomMemberItemDto> members = const []})
      : _members = members;

  factory _$ChatRoomMemberListDataDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChatRoomMemberListDataDtoImplFromJson(json);

  final List<ChatRoomMemberItemDto> _members;
  @override
  @JsonKey(name: 'items')
  List<ChatRoomMemberItemDto> get members {
    if (_members is EqualUnmodifiableListView) return _members;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_members);
  }

  @override
  String toString() {
    return 'ChatRoomMemberListDataDto(members: $members)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatRoomMemberListDataDtoImpl &&
            const DeepCollectionEquality().equals(other._members, _members));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_members));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatRoomMemberListDataDtoImplCopyWith<_$ChatRoomMemberListDataDtoImpl>
      get copyWith => __$$ChatRoomMemberListDataDtoImplCopyWithImpl<
          _$ChatRoomMemberListDataDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChatRoomMemberListDataDtoImplToJson(
      this,
    );
  }
}

abstract class _ChatRoomMemberListDataDto implements ChatRoomMemberListDataDto {
  const factory _ChatRoomMemberListDataDto(
          {@JsonKey(name: 'items') final List<ChatRoomMemberItemDto> members}) =
      _$ChatRoomMemberListDataDtoImpl;

  factory _ChatRoomMemberListDataDto.fromJson(Map<String, dynamic> json) =
      _$ChatRoomMemberListDataDtoImpl.fromJson;

  @override
  @JsonKey(name: 'items')
  List<ChatRoomMemberItemDto> get members;
  @override
  @JsonKey(ignore: true)
  _$$ChatRoomMemberListDataDtoImplCopyWith<_$ChatRoomMemberListDataDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ChatRoomMemberItemDto _$ChatRoomMemberItemDtoFromJson(
    Map<String, dynamic> json) {
  return _ChatRoomMemberItemDto.fromJson(json);
}

/// @nodoc
mixin _$ChatRoomMemberItemDto {
  int get userId => throw _privateConstructorUsedError;
  String get role => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  int? get lastReadMessageId => throw _privateConstructorUsedError; // 사용자 상세 정보
  String? get nickname => throw _privateConstructorUsedError;
  @JsonKey(name: 'profileImageUrl')
  String? get profileImageUrl => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ChatRoomMemberItemDtoCopyWith<ChatRoomMemberItemDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatRoomMemberItemDtoCopyWith<$Res> {
  factory $ChatRoomMemberItemDtoCopyWith(ChatRoomMemberItemDto value,
          $Res Function(ChatRoomMemberItemDto) then) =
      _$ChatRoomMemberItemDtoCopyWithImpl<$Res, ChatRoomMemberItemDto>;
  @useResult
  $Res call(
      {int userId,
      String role,
      String status,
      int? lastReadMessageId,
      String? nickname,
      @JsonKey(name: 'profileImageUrl') String? profileImageUrl});
}

/// @nodoc
class _$ChatRoomMemberItemDtoCopyWithImpl<$Res,
        $Val extends ChatRoomMemberItemDto>
    implements $ChatRoomMemberItemDtoCopyWith<$Res> {
  _$ChatRoomMemberItemDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? role = null,
    Object? status = null,
    Object? lastReadMessageId = freezed,
    Object? nickname = freezed,
    Object? profileImageUrl = freezed,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      lastReadMessageId: freezed == lastReadMessageId
          ? _value.lastReadMessageId
          : lastReadMessageId // ignore: cast_nullable_to_non_nullable
              as int?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      profileImageUrl: freezed == profileImageUrl
          ? _value.profileImageUrl
          : profileImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ChatRoomMemberItemDtoImplCopyWith<$Res>
    implements $ChatRoomMemberItemDtoCopyWith<$Res> {
  factory _$$ChatRoomMemberItemDtoImplCopyWith(
          _$ChatRoomMemberItemDtoImpl value,
          $Res Function(_$ChatRoomMemberItemDtoImpl) then) =
      __$$ChatRoomMemberItemDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int userId,
      String role,
      String status,
      int? lastReadMessageId,
      String? nickname,
      @JsonKey(name: 'profileImageUrl') String? profileImageUrl});
}

/// @nodoc
class __$$ChatRoomMemberItemDtoImplCopyWithImpl<$Res>
    extends _$ChatRoomMemberItemDtoCopyWithImpl<$Res,
        _$ChatRoomMemberItemDtoImpl>
    implements _$$ChatRoomMemberItemDtoImplCopyWith<$Res> {
  __$$ChatRoomMemberItemDtoImplCopyWithImpl(_$ChatRoomMemberItemDtoImpl _value,
      $Res Function(_$ChatRoomMemberItemDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? role = null,
    Object? status = null,
    Object? lastReadMessageId = freezed,
    Object? nickname = freezed,
    Object? profileImageUrl = freezed,
  }) {
    return _then(_$ChatRoomMemberItemDtoImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      role: null == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      lastReadMessageId: freezed == lastReadMessageId
          ? _value.lastReadMessageId
          : lastReadMessageId // ignore: cast_nullable_to_non_nullable
              as int?,
      nickname: freezed == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String?,
      profileImageUrl: freezed == profileImageUrl
          ? _value.profileImageUrl
          : profileImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ChatRoomMemberItemDtoImpl implements _ChatRoomMemberItemDto {
  const _$ChatRoomMemberItemDtoImpl(
      {required this.userId,
      required this.role,
      required this.status,
      this.lastReadMessageId,
      this.nickname,
      @JsonKey(name: 'profileImageUrl') this.profileImageUrl});

  factory _$ChatRoomMemberItemDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ChatRoomMemberItemDtoImplFromJson(json);

  @override
  final int userId;
  @override
  final String role;
  @override
  final String status;
  @override
  final int? lastReadMessageId;
// 사용자 상세 정보
  @override
  final String? nickname;
  @override
  @JsonKey(name: 'profileImageUrl')
  final String? profileImageUrl;

  @override
  String toString() {
    return 'ChatRoomMemberItemDto(userId: $userId, role: $role, status: $status, lastReadMessageId: $lastReadMessageId, nickname: $nickname, profileImageUrl: $profileImageUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatRoomMemberItemDtoImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.lastReadMessageId, lastReadMessageId) ||
                other.lastReadMessageId == lastReadMessageId) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.profileImageUrl, profileImageUrl) ||
                other.profileImageUrl == profileImageUrl));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, userId, role, status,
      lastReadMessageId, nickname, profileImageUrl);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatRoomMemberItemDtoImplCopyWith<_$ChatRoomMemberItemDtoImpl>
      get copyWith => __$$ChatRoomMemberItemDtoImplCopyWithImpl<
          _$ChatRoomMemberItemDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ChatRoomMemberItemDtoImplToJson(
      this,
    );
  }
}

abstract class _ChatRoomMemberItemDto implements ChatRoomMemberItemDto {
  const factory _ChatRoomMemberItemDto(
          {required final int userId,
          required final String role,
          required final String status,
          final int? lastReadMessageId,
          final String? nickname,
          @JsonKey(name: 'profileImageUrl') final String? profileImageUrl}) =
      _$ChatRoomMemberItemDtoImpl;

  factory _ChatRoomMemberItemDto.fromJson(Map<String, dynamic> json) =
      _$ChatRoomMemberItemDtoImpl.fromJson;

  @override
  int get userId;
  @override
  String get role;
  @override
  String get status;
  @override
  int? get lastReadMessageId;
  @override // 사용자 상세 정보
  String? get nickname;
  @override
  @JsonKey(name: 'profileImageUrl')
  String? get profileImageUrl;
  @override
  @JsonKey(ignore: true)
  _$$ChatRoomMemberItemDtoImplCopyWith<_$ChatRoomMemberItemDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CreateCompanionChatRoomRequestDto _$CreateCompanionChatRoomRequestDtoFromJson(
    Map<String, dynamic> json) {
  return _CreateCompanionChatRoomRequestDto.fromJson(json);
}

/// @nodoc
mixin _$CreateCompanionChatRoomRequestDto {
  int get companionId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CreateCompanionChatRoomRequestDtoCopyWith<CreateCompanionChatRoomRequestDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateCompanionChatRoomRequestDtoCopyWith<$Res> {
  factory $CreateCompanionChatRoomRequestDtoCopyWith(
          CreateCompanionChatRoomRequestDto value,
          $Res Function(CreateCompanionChatRoomRequestDto) then) =
      _$CreateCompanionChatRoomRequestDtoCopyWithImpl<$Res,
          CreateCompanionChatRoomRequestDto>;
  @useResult
  $Res call({int companionId});
}

/// @nodoc
class _$CreateCompanionChatRoomRequestDtoCopyWithImpl<$Res,
        $Val extends CreateCompanionChatRoomRequestDto>
    implements $CreateCompanionChatRoomRequestDtoCopyWith<$Res> {
  _$CreateCompanionChatRoomRequestDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? companionId = null,
  }) {
    return _then(_value.copyWith(
      companionId: null == companionId
          ? _value.companionId
          : companionId // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateCompanionChatRoomRequestDtoImplCopyWith<$Res>
    implements $CreateCompanionChatRoomRequestDtoCopyWith<$Res> {
  factory _$$CreateCompanionChatRoomRequestDtoImplCopyWith(
          _$CreateCompanionChatRoomRequestDtoImpl value,
          $Res Function(_$CreateCompanionChatRoomRequestDtoImpl) then) =
      __$$CreateCompanionChatRoomRequestDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int companionId});
}

/// @nodoc
class __$$CreateCompanionChatRoomRequestDtoImplCopyWithImpl<$Res>
    extends _$CreateCompanionChatRoomRequestDtoCopyWithImpl<$Res,
        _$CreateCompanionChatRoomRequestDtoImpl>
    implements _$$CreateCompanionChatRoomRequestDtoImplCopyWith<$Res> {
  __$$CreateCompanionChatRoomRequestDtoImplCopyWithImpl(
      _$CreateCompanionChatRoomRequestDtoImpl _value,
      $Res Function(_$CreateCompanionChatRoomRequestDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? companionId = null,
  }) {
    return _then(_$CreateCompanionChatRoomRequestDtoImpl(
      companionId: null == companionId
          ? _value.companionId
          : companionId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateCompanionChatRoomRequestDtoImpl
    implements _CreateCompanionChatRoomRequestDto {
  const _$CreateCompanionChatRoomRequestDtoImpl({required this.companionId});

  factory _$CreateCompanionChatRoomRequestDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CreateCompanionChatRoomRequestDtoImplFromJson(json);

  @override
  final int companionId;

  @override
  String toString() {
    return 'CreateCompanionChatRoomRequestDto(companionId: $companionId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateCompanionChatRoomRequestDtoImpl &&
            (identical(other.companionId, companionId) ||
                other.companionId == companionId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, companionId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateCompanionChatRoomRequestDtoImplCopyWith<
          _$CreateCompanionChatRoomRequestDtoImpl>
      get copyWith => __$$CreateCompanionChatRoomRequestDtoImplCopyWithImpl<
          _$CreateCompanionChatRoomRequestDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateCompanionChatRoomRequestDtoImplToJson(
      this,
    );
  }
}

abstract class _CreateCompanionChatRoomRequestDto
    implements CreateCompanionChatRoomRequestDto {
  const factory _CreateCompanionChatRoomRequestDto(
          {required final int companionId}) =
      _$CreateCompanionChatRoomRequestDtoImpl;

  factory _CreateCompanionChatRoomRequestDto.fromJson(
          Map<String, dynamic> json) =
      _$CreateCompanionChatRoomRequestDtoImpl.fromJson;

  @override
  int get companionId;
  @override
  @JsonKey(ignore: true)
  _$$CreateCompanionChatRoomRequestDtoImplCopyWith<
          _$CreateCompanionChatRoomRequestDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CreateCompanionChatRoomResponseDto _$CreateCompanionChatRoomResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _CreateCompanionChatRoomResponseDto.fromJson(json);
}

/// @nodoc
mixin _$CreateCompanionChatRoomResponseDto {
  CreateCompanionChatRoomDataDto get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CreateCompanionChatRoomResponseDtoCopyWith<
          CreateCompanionChatRoomResponseDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateCompanionChatRoomResponseDtoCopyWith<$Res> {
  factory $CreateCompanionChatRoomResponseDtoCopyWith(
          CreateCompanionChatRoomResponseDto value,
          $Res Function(CreateCompanionChatRoomResponseDto) then) =
      _$CreateCompanionChatRoomResponseDtoCopyWithImpl<$Res,
          CreateCompanionChatRoomResponseDto>;
  @useResult
  $Res call({CreateCompanionChatRoomDataDto data});

  $CreateCompanionChatRoomDataDtoCopyWith<$Res> get data;
}

/// @nodoc
class _$CreateCompanionChatRoomResponseDtoCopyWithImpl<$Res,
        $Val extends CreateCompanionChatRoomResponseDto>
    implements $CreateCompanionChatRoomResponseDtoCopyWith<$Res> {
  _$CreateCompanionChatRoomResponseDtoCopyWithImpl(this._value, this._then);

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
              as CreateCompanionChatRoomDataDto,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $CreateCompanionChatRoomDataDtoCopyWith<$Res> get data {
    return $CreateCompanionChatRoomDataDtoCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CreateCompanionChatRoomResponseDtoImplCopyWith<$Res>
    implements $CreateCompanionChatRoomResponseDtoCopyWith<$Res> {
  factory _$$CreateCompanionChatRoomResponseDtoImplCopyWith(
          _$CreateCompanionChatRoomResponseDtoImpl value,
          $Res Function(_$CreateCompanionChatRoomResponseDtoImpl) then) =
      __$$CreateCompanionChatRoomResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({CreateCompanionChatRoomDataDto data});

  @override
  $CreateCompanionChatRoomDataDtoCopyWith<$Res> get data;
}

/// @nodoc
class __$$CreateCompanionChatRoomResponseDtoImplCopyWithImpl<$Res>
    extends _$CreateCompanionChatRoomResponseDtoCopyWithImpl<$Res,
        _$CreateCompanionChatRoomResponseDtoImpl>
    implements _$$CreateCompanionChatRoomResponseDtoImplCopyWith<$Res> {
  __$$CreateCompanionChatRoomResponseDtoImplCopyWithImpl(
      _$CreateCompanionChatRoomResponseDtoImpl _value,
      $Res Function(_$CreateCompanionChatRoomResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
  }) {
    return _then(_$CreateCompanionChatRoomResponseDtoImpl(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as CreateCompanionChatRoomDataDto,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateCompanionChatRoomResponseDtoImpl
    implements _CreateCompanionChatRoomResponseDto {
  const _$CreateCompanionChatRoomResponseDtoImpl({required this.data});

  factory _$CreateCompanionChatRoomResponseDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CreateCompanionChatRoomResponseDtoImplFromJson(json);

  @override
  final CreateCompanionChatRoomDataDto data;

  @override
  String toString() {
    return 'CreateCompanionChatRoomResponseDto(data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateCompanionChatRoomResponseDtoImpl &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, data);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateCompanionChatRoomResponseDtoImplCopyWith<
          _$CreateCompanionChatRoomResponseDtoImpl>
      get copyWith => __$$CreateCompanionChatRoomResponseDtoImplCopyWithImpl<
          _$CreateCompanionChatRoomResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateCompanionChatRoomResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _CreateCompanionChatRoomResponseDto
    implements CreateCompanionChatRoomResponseDto {
  const factory _CreateCompanionChatRoomResponseDto(
          {required final CreateCompanionChatRoomDataDto data}) =
      _$CreateCompanionChatRoomResponseDtoImpl;

  factory _CreateCompanionChatRoomResponseDto.fromJson(
          Map<String, dynamic> json) =
      _$CreateCompanionChatRoomResponseDtoImpl.fromJson;

  @override
  CreateCompanionChatRoomDataDto get data;
  @override
  @JsonKey(ignore: true)
  _$$CreateCompanionChatRoomResponseDtoImplCopyWith<
          _$CreateCompanionChatRoomResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CreateCompanionChatRoomDataDto _$CreateCompanionChatRoomDataDtoFromJson(
    Map<String, dynamic> json) {
  return _CreateCompanionChatRoomDataDto.fromJson(json);
}

/// @nodoc
mixin _$CreateCompanionChatRoomDataDto {
  int get roomId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CreateCompanionChatRoomDataDtoCopyWith<CreateCompanionChatRoomDataDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateCompanionChatRoomDataDtoCopyWith<$Res> {
  factory $CreateCompanionChatRoomDataDtoCopyWith(
          CreateCompanionChatRoomDataDto value,
          $Res Function(CreateCompanionChatRoomDataDto) then) =
      _$CreateCompanionChatRoomDataDtoCopyWithImpl<$Res,
          CreateCompanionChatRoomDataDto>;
  @useResult
  $Res call({int roomId});
}

/// @nodoc
class _$CreateCompanionChatRoomDataDtoCopyWithImpl<$Res,
        $Val extends CreateCompanionChatRoomDataDto>
    implements $CreateCompanionChatRoomDataDtoCopyWith<$Res> {
  _$CreateCompanionChatRoomDataDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? roomId = null,
  }) {
    return _then(_value.copyWith(
      roomId: null == roomId
          ? _value.roomId
          : roomId // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateCompanionChatRoomDataDtoImplCopyWith<$Res>
    implements $CreateCompanionChatRoomDataDtoCopyWith<$Res> {
  factory _$$CreateCompanionChatRoomDataDtoImplCopyWith(
          _$CreateCompanionChatRoomDataDtoImpl value,
          $Res Function(_$CreateCompanionChatRoomDataDtoImpl) then) =
      __$$CreateCompanionChatRoomDataDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int roomId});
}

/// @nodoc
class __$$CreateCompanionChatRoomDataDtoImplCopyWithImpl<$Res>
    extends _$CreateCompanionChatRoomDataDtoCopyWithImpl<$Res,
        _$CreateCompanionChatRoomDataDtoImpl>
    implements _$$CreateCompanionChatRoomDataDtoImplCopyWith<$Res> {
  __$$CreateCompanionChatRoomDataDtoImplCopyWithImpl(
      _$CreateCompanionChatRoomDataDtoImpl _value,
      $Res Function(_$CreateCompanionChatRoomDataDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? roomId = null,
  }) {
    return _then(_$CreateCompanionChatRoomDataDtoImpl(
      roomId: null == roomId
          ? _value.roomId
          : roomId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateCompanionChatRoomDataDtoImpl
    implements _CreateCompanionChatRoomDataDto {
  const _$CreateCompanionChatRoomDataDtoImpl({required this.roomId});

  factory _$CreateCompanionChatRoomDataDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CreateCompanionChatRoomDataDtoImplFromJson(json);

  @override
  final int roomId;

  @override
  String toString() {
    return 'CreateCompanionChatRoomDataDto(roomId: $roomId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateCompanionChatRoomDataDtoImpl &&
            (identical(other.roomId, roomId) || other.roomId == roomId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, roomId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateCompanionChatRoomDataDtoImplCopyWith<
          _$CreateCompanionChatRoomDataDtoImpl>
      get copyWith => __$$CreateCompanionChatRoomDataDtoImplCopyWithImpl<
          _$CreateCompanionChatRoomDataDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateCompanionChatRoomDataDtoImplToJson(
      this,
    );
  }
}

abstract class _CreateCompanionChatRoomDataDto
    implements CreateCompanionChatRoomDataDto {
  const factory _CreateCompanionChatRoomDataDto({required final int roomId}) =
      _$CreateCompanionChatRoomDataDtoImpl;

  factory _CreateCompanionChatRoomDataDto.fromJson(Map<String, dynamic> json) =
      _$CreateCompanionChatRoomDataDtoImpl.fromJson;

  @override
  int get roomId;
  @override
  @JsonKey(ignore: true)
  _$$CreateCompanionChatRoomDataDtoImplCopyWith<
          _$CreateCompanionChatRoomDataDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

OpenChatRoomDto _$OpenChatRoomDtoFromJson(Map<String, dynamic> json) {
  return _OpenChatRoomDto.fromJson(json);
}

/// @nodoc
mixin _$OpenChatRoomDto {
  int get roomId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OpenChatRoomDtoCopyWith<OpenChatRoomDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OpenChatRoomDtoCopyWith<$Res> {
  factory $OpenChatRoomDtoCopyWith(
          OpenChatRoomDto value, $Res Function(OpenChatRoomDto) then) =
      _$OpenChatRoomDtoCopyWithImpl<$Res, OpenChatRoomDto>;
  @useResult
  $Res call({int roomId, String title, String? description});
}

/// @nodoc
class _$OpenChatRoomDtoCopyWithImpl<$Res, $Val extends OpenChatRoomDto>
    implements $OpenChatRoomDtoCopyWith<$Res> {
  _$OpenChatRoomDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? roomId = null,
    Object? title = null,
    Object? description = freezed,
  }) {
    return _then(_value.copyWith(
      roomId: null == roomId
          ? _value.roomId
          : roomId // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OpenChatRoomDtoImplCopyWith<$Res>
    implements $OpenChatRoomDtoCopyWith<$Res> {
  factory _$$OpenChatRoomDtoImplCopyWith(_$OpenChatRoomDtoImpl value,
          $Res Function(_$OpenChatRoomDtoImpl) then) =
      __$$OpenChatRoomDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int roomId, String title, String? description});
}

/// @nodoc
class __$$OpenChatRoomDtoImplCopyWithImpl<$Res>
    extends _$OpenChatRoomDtoCopyWithImpl<$Res, _$OpenChatRoomDtoImpl>
    implements _$$OpenChatRoomDtoImplCopyWith<$Res> {
  __$$OpenChatRoomDtoImplCopyWithImpl(
      _$OpenChatRoomDtoImpl _value, $Res Function(_$OpenChatRoomDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? roomId = null,
    Object? title = null,
    Object? description = freezed,
  }) {
    return _then(_$OpenChatRoomDtoImpl(
      roomId: null == roomId
          ? _value.roomId
          : roomId // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OpenChatRoomDtoImpl implements _OpenChatRoomDto {
  const _$OpenChatRoomDtoImpl(
      {required this.roomId, required this.title, this.description});

  factory _$OpenChatRoomDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$OpenChatRoomDtoImplFromJson(json);

  @override
  final int roomId;
  @override
  final String title;
  @override
  final String? description;

  @override
  String toString() {
    return 'OpenChatRoomDto(roomId: $roomId, title: $title, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OpenChatRoomDtoImpl &&
            (identical(other.roomId, roomId) || other.roomId == roomId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, roomId, title, description);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OpenChatRoomDtoImplCopyWith<_$OpenChatRoomDtoImpl> get copyWith =>
      __$$OpenChatRoomDtoImplCopyWithImpl<_$OpenChatRoomDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OpenChatRoomDtoImplToJson(
      this,
    );
  }
}

abstract class _OpenChatRoomDto implements OpenChatRoomDto {
  const factory _OpenChatRoomDto(
      {required final int roomId,
      required final String title,
      final String? description}) = _$OpenChatRoomDtoImpl;

  factory _OpenChatRoomDto.fromJson(Map<String, dynamic> json) =
      _$OpenChatRoomDtoImpl.fromJson;

  @override
  int get roomId;
  @override
  String get title;
  @override
  String? get description;
  @override
  @JsonKey(ignore: true)
  _$$OpenChatRoomDtoImplCopyWith<_$OpenChatRoomDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreateOpenChatRoomRequestDto _$CreateOpenChatRoomRequestDtoFromJson(
    Map<String, dynamic> json) {
  return _CreateOpenChatRoomRequestDto.fromJson(json);
}

/// @nodoc
mixin _$CreateOpenChatRoomRequestDto {
  String get title => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CreateOpenChatRoomRequestDtoCopyWith<CreateOpenChatRoomRequestDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateOpenChatRoomRequestDtoCopyWith<$Res> {
  factory $CreateOpenChatRoomRequestDtoCopyWith(
          CreateOpenChatRoomRequestDto value,
          $Res Function(CreateOpenChatRoomRequestDto) then) =
      _$CreateOpenChatRoomRequestDtoCopyWithImpl<$Res,
          CreateOpenChatRoomRequestDto>;
  @useResult
  $Res call({String title, String? description});
}

/// @nodoc
class _$CreateOpenChatRoomRequestDtoCopyWithImpl<$Res,
        $Val extends CreateOpenChatRoomRequestDto>
    implements $CreateOpenChatRoomRequestDtoCopyWith<$Res> {
  _$CreateOpenChatRoomRequestDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? description = freezed,
  }) {
    return _then(_value.copyWith(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateOpenChatRoomRequestDtoImplCopyWith<$Res>
    implements $CreateOpenChatRoomRequestDtoCopyWith<$Res> {
  factory _$$CreateOpenChatRoomRequestDtoImplCopyWith(
          _$CreateOpenChatRoomRequestDtoImpl value,
          $Res Function(_$CreateOpenChatRoomRequestDtoImpl) then) =
      __$$CreateOpenChatRoomRequestDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String title, String? description});
}

/// @nodoc
class __$$CreateOpenChatRoomRequestDtoImplCopyWithImpl<$Res>
    extends _$CreateOpenChatRoomRequestDtoCopyWithImpl<$Res,
        _$CreateOpenChatRoomRequestDtoImpl>
    implements _$$CreateOpenChatRoomRequestDtoImplCopyWith<$Res> {
  __$$CreateOpenChatRoomRequestDtoImplCopyWithImpl(
      _$CreateOpenChatRoomRequestDtoImpl _value,
      $Res Function(_$CreateOpenChatRoomRequestDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? description = freezed,
  }) {
    return _then(_$CreateOpenChatRoomRequestDtoImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateOpenChatRoomRequestDtoImpl
    implements _CreateOpenChatRoomRequestDto {
  const _$CreateOpenChatRoomRequestDtoImpl(
      {required this.title, this.description});

  factory _$CreateOpenChatRoomRequestDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CreateOpenChatRoomRequestDtoImplFromJson(json);

  @override
  final String title;
  @override
  final String? description;

  @override
  String toString() {
    return 'CreateOpenChatRoomRequestDto(title: $title, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateOpenChatRoomRequestDtoImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, title, description);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateOpenChatRoomRequestDtoImplCopyWith<
          _$CreateOpenChatRoomRequestDtoImpl>
      get copyWith => __$$CreateOpenChatRoomRequestDtoImplCopyWithImpl<
          _$CreateOpenChatRoomRequestDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateOpenChatRoomRequestDtoImplToJson(
      this,
    );
  }
}

abstract class _CreateOpenChatRoomRequestDto
    implements CreateOpenChatRoomRequestDto {
  const factory _CreateOpenChatRoomRequestDto(
      {required final String title,
      final String? description}) = _$CreateOpenChatRoomRequestDtoImpl;

  factory _CreateOpenChatRoomRequestDto.fromJson(Map<String, dynamic> json) =
      _$CreateOpenChatRoomRequestDtoImpl.fromJson;

  @override
  String get title;
  @override
  String? get description;
  @override
  @JsonKey(ignore: true)
  _$$CreateOpenChatRoomRequestDtoImplCopyWith<
          _$CreateOpenChatRoomRequestDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
