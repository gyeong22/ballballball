// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chatbot_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ChatbotState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
            int roomId, List<ChatbotMessage> messages, bool isSending)
        loaded,
    required TResult Function(String message) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
            int roomId, List<ChatbotMessage> messages, bool isSending)?
        loaded,
    TResult? Function(String message)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(int roomId, List<ChatbotMessage> messages, bool isSending)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ChatbotInitial value) initial,
    required TResult Function(ChatbotLoading value) loading,
    required TResult Function(ChatbotLoaded value) loaded,
    required TResult Function(ChatbotError value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ChatbotInitial value)? initial,
    TResult? Function(ChatbotLoading value)? loading,
    TResult? Function(ChatbotLoaded value)? loaded,
    TResult? Function(ChatbotError value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ChatbotInitial value)? initial,
    TResult Function(ChatbotLoading value)? loading,
    TResult Function(ChatbotLoaded value)? loaded,
    TResult Function(ChatbotError value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ChatbotStateCopyWith<$Res> {
  factory $ChatbotStateCopyWith(
          ChatbotState value, $Res Function(ChatbotState) then) =
      _$ChatbotStateCopyWithImpl<$Res, ChatbotState>;
}

/// @nodoc
class _$ChatbotStateCopyWithImpl<$Res, $Val extends ChatbotState>
    implements $ChatbotStateCopyWith<$Res> {
  _$ChatbotStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$ChatbotInitialImplCopyWith<$Res> {
  factory _$$ChatbotInitialImplCopyWith(_$ChatbotInitialImpl value,
          $Res Function(_$ChatbotInitialImpl) then) =
      __$$ChatbotInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ChatbotInitialImplCopyWithImpl<$Res>
    extends _$ChatbotStateCopyWithImpl<$Res, _$ChatbotInitialImpl>
    implements _$$ChatbotInitialImplCopyWith<$Res> {
  __$$ChatbotInitialImplCopyWithImpl(
      _$ChatbotInitialImpl _value, $Res Function(_$ChatbotInitialImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$ChatbotInitialImpl implements ChatbotInitial {
  const _$ChatbotInitialImpl();

  @override
  String toString() {
    return 'ChatbotState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ChatbotInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
            int roomId, List<ChatbotMessage> messages, bool isSending)
        loaded,
    required TResult Function(String message) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
            int roomId, List<ChatbotMessage> messages, bool isSending)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(int roomId, List<ChatbotMessage> messages, bool isSending)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ChatbotInitial value) initial,
    required TResult Function(ChatbotLoading value) loading,
    required TResult Function(ChatbotLoaded value) loaded,
    required TResult Function(ChatbotError value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ChatbotInitial value)? initial,
    TResult? Function(ChatbotLoading value)? loading,
    TResult? Function(ChatbotLoaded value)? loaded,
    TResult? Function(ChatbotError value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ChatbotInitial value)? initial,
    TResult Function(ChatbotLoading value)? loading,
    TResult Function(ChatbotLoaded value)? loaded,
    TResult Function(ChatbotError value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class ChatbotInitial implements ChatbotState {
  const factory ChatbotInitial() = _$ChatbotInitialImpl;
}

/// @nodoc
abstract class _$$ChatbotLoadingImplCopyWith<$Res> {
  factory _$$ChatbotLoadingImplCopyWith(_$ChatbotLoadingImpl value,
          $Res Function(_$ChatbotLoadingImpl) then) =
      __$$ChatbotLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ChatbotLoadingImplCopyWithImpl<$Res>
    extends _$ChatbotStateCopyWithImpl<$Res, _$ChatbotLoadingImpl>
    implements _$$ChatbotLoadingImplCopyWith<$Res> {
  __$$ChatbotLoadingImplCopyWithImpl(
      _$ChatbotLoadingImpl _value, $Res Function(_$ChatbotLoadingImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$ChatbotLoadingImpl implements ChatbotLoading {
  const _$ChatbotLoadingImpl();

  @override
  String toString() {
    return 'ChatbotState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ChatbotLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
            int roomId, List<ChatbotMessage> messages, bool isSending)
        loaded,
    required TResult Function(String message) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
            int roomId, List<ChatbotMessage> messages, bool isSending)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(int roomId, List<ChatbotMessage> messages, bool isSending)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ChatbotInitial value) initial,
    required TResult Function(ChatbotLoading value) loading,
    required TResult Function(ChatbotLoaded value) loaded,
    required TResult Function(ChatbotError value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ChatbotInitial value)? initial,
    TResult? Function(ChatbotLoading value)? loading,
    TResult? Function(ChatbotLoaded value)? loaded,
    TResult? Function(ChatbotError value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ChatbotInitial value)? initial,
    TResult Function(ChatbotLoading value)? loading,
    TResult Function(ChatbotLoaded value)? loaded,
    TResult Function(ChatbotError value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class ChatbotLoading implements ChatbotState {
  const factory ChatbotLoading() = _$ChatbotLoadingImpl;
}

/// @nodoc
abstract class _$$ChatbotLoadedImplCopyWith<$Res> {
  factory _$$ChatbotLoadedImplCopyWith(
          _$ChatbotLoadedImpl value, $Res Function(_$ChatbotLoadedImpl) then) =
      __$$ChatbotLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int roomId, List<ChatbotMessage> messages, bool isSending});
}

/// @nodoc
class __$$ChatbotLoadedImplCopyWithImpl<$Res>
    extends _$ChatbotStateCopyWithImpl<$Res, _$ChatbotLoadedImpl>
    implements _$$ChatbotLoadedImplCopyWith<$Res> {
  __$$ChatbotLoadedImplCopyWithImpl(
      _$ChatbotLoadedImpl _value, $Res Function(_$ChatbotLoadedImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? roomId = null,
    Object? messages = null,
    Object? isSending = null,
  }) {
    return _then(_$ChatbotLoadedImpl(
      roomId: null == roomId
          ? _value.roomId
          : roomId // ignore: cast_nullable_to_non_nullable
              as int,
      messages: null == messages
          ? _value._messages
          : messages // ignore: cast_nullable_to_non_nullable
              as List<ChatbotMessage>,
      isSending: null == isSending
          ? _value.isSending
          : isSending // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$ChatbotLoadedImpl implements ChatbotLoaded {
  const _$ChatbotLoadedImpl(
      {required this.roomId,
      required final List<ChatbotMessage> messages,
      this.isSending = false})
      : _messages = messages;

  @override
  final int roomId;
  final List<ChatbotMessage> _messages;
  @override
  List<ChatbotMessage> get messages {
    if (_messages is EqualUnmodifiableListView) return _messages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_messages);
  }

  @override
  @JsonKey()
  final bool isSending;

  @override
  String toString() {
    return 'ChatbotState.loaded(roomId: $roomId, messages: $messages, isSending: $isSending)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatbotLoadedImpl &&
            (identical(other.roomId, roomId) || other.roomId == roomId) &&
            const DeepCollectionEquality().equals(other._messages, _messages) &&
            (identical(other.isSending, isSending) ||
                other.isSending == isSending));
  }

  @override
  int get hashCode => Object.hash(runtimeType, roomId,
      const DeepCollectionEquality().hash(_messages), isSending);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatbotLoadedImplCopyWith<_$ChatbotLoadedImpl> get copyWith =>
      __$$ChatbotLoadedImplCopyWithImpl<_$ChatbotLoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
            int roomId, List<ChatbotMessage> messages, bool isSending)
        loaded,
    required TResult Function(String message) error,
  }) {
    return loaded(roomId, messages, isSending);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
            int roomId, List<ChatbotMessage> messages, bool isSending)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    return loaded?.call(roomId, messages, isSending);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(int roomId, List<ChatbotMessage> messages, bool isSending)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(roomId, messages, isSending);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ChatbotInitial value) initial,
    required TResult Function(ChatbotLoading value) loading,
    required TResult Function(ChatbotLoaded value) loaded,
    required TResult Function(ChatbotError value) error,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ChatbotInitial value)? initial,
    TResult? Function(ChatbotLoading value)? loading,
    TResult? Function(ChatbotLoaded value)? loaded,
    TResult? Function(ChatbotError value)? error,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ChatbotInitial value)? initial,
    TResult Function(ChatbotLoading value)? loading,
    TResult Function(ChatbotLoaded value)? loaded,
    TResult Function(ChatbotError value)? error,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class ChatbotLoaded implements ChatbotState {
  const factory ChatbotLoaded(
      {required final int roomId,
      required final List<ChatbotMessage> messages,
      final bool isSending}) = _$ChatbotLoadedImpl;

  int get roomId;
  List<ChatbotMessage> get messages;
  bool get isSending;
  @JsonKey(ignore: true)
  _$$ChatbotLoadedImplCopyWith<_$ChatbotLoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ChatbotErrorImplCopyWith<$Res> {
  factory _$$ChatbotErrorImplCopyWith(
          _$ChatbotErrorImpl value, $Res Function(_$ChatbotErrorImpl) then) =
      __$$ChatbotErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$ChatbotErrorImplCopyWithImpl<$Res>
    extends _$ChatbotStateCopyWithImpl<$Res, _$ChatbotErrorImpl>
    implements _$$ChatbotErrorImplCopyWith<$Res> {
  __$$ChatbotErrorImplCopyWithImpl(
      _$ChatbotErrorImpl _value, $Res Function(_$ChatbotErrorImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$ChatbotErrorImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ChatbotErrorImpl implements ChatbotError {
  const _$ChatbotErrorImpl({required this.message});

  @override
  final String message;

  @override
  String toString() {
    return 'ChatbotState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ChatbotErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ChatbotErrorImplCopyWith<_$ChatbotErrorImpl> get copyWith =>
      __$$ChatbotErrorImplCopyWithImpl<_$ChatbotErrorImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
            int roomId, List<ChatbotMessage> messages, bool isSending)
        loaded,
    required TResult Function(String message) error,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
            int roomId, List<ChatbotMessage> messages, bool isSending)?
        loaded,
    TResult? Function(String message)? error,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(int roomId, List<ChatbotMessage> messages, bool isSending)?
        loaded,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ChatbotInitial value) initial,
    required TResult Function(ChatbotLoading value) loading,
    required TResult Function(ChatbotLoaded value) loaded,
    required TResult Function(ChatbotError value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ChatbotInitial value)? initial,
    TResult? Function(ChatbotLoading value)? loading,
    TResult? Function(ChatbotLoaded value)? loaded,
    TResult? Function(ChatbotError value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ChatbotInitial value)? initial,
    TResult Function(ChatbotLoading value)? loading,
    TResult Function(ChatbotLoaded value)? loaded,
    TResult Function(ChatbotError value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class ChatbotError implements ChatbotState {
  const factory ChatbotError({required final String message}) =
      _$ChatbotErrorImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$ChatbotErrorImplCopyWith<_$ChatbotErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
