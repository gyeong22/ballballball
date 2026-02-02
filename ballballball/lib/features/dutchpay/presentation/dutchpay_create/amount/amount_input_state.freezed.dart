// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'amount_input_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$AmountInputState {
  List<DutchpayMember> get members => throw _privateConstructorUsedError;
  Map<int, int> get amounts => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $AmountInputStateCopyWith<AmountInputState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AmountInputStateCopyWith<$Res> {
  factory $AmountInputStateCopyWith(
          AmountInputState value, $Res Function(AmountInputState) then) =
      _$AmountInputStateCopyWithImpl<$Res, AmountInputState>;
  @useResult
  $Res call(
      {List<DutchpayMember> members,
      Map<int, int> amounts,
      bool isLoading,
      String? errorMessage});
}

/// @nodoc
class _$AmountInputStateCopyWithImpl<$Res, $Val extends AmountInputState>
    implements $AmountInputStateCopyWith<$Res> {
  _$AmountInputStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? members = null,
    Object? amounts = null,
    Object? isLoading = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_value.copyWith(
      members: null == members
          ? _value.members
          : members // ignore: cast_nullable_to_non_nullable
              as List<DutchpayMember>,
      amounts: null == amounts
          ? _value.amounts
          : amounts // ignore: cast_nullable_to_non_nullable
              as Map<int, int>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AmountInputStateImplCopyWith<$Res>
    implements $AmountInputStateCopyWith<$Res> {
  factory _$$AmountInputStateImplCopyWith(_$AmountInputStateImpl value,
          $Res Function(_$AmountInputStateImpl) then) =
      __$$AmountInputStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<DutchpayMember> members,
      Map<int, int> amounts,
      bool isLoading,
      String? errorMessage});
}

/// @nodoc
class __$$AmountInputStateImplCopyWithImpl<$Res>
    extends _$AmountInputStateCopyWithImpl<$Res, _$AmountInputStateImpl>
    implements _$$AmountInputStateImplCopyWith<$Res> {
  __$$AmountInputStateImplCopyWithImpl(_$AmountInputStateImpl _value,
      $Res Function(_$AmountInputStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? members = null,
    Object? amounts = null,
    Object? isLoading = null,
    Object? errorMessage = freezed,
  }) {
    return _then(_$AmountInputStateImpl(
      members: null == members
          ? _value._members
          : members // ignore: cast_nullable_to_non_nullable
              as List<DutchpayMember>,
      amounts: null == amounts
          ? _value._amounts
          : amounts // ignore: cast_nullable_to_non_nullable
              as Map<int, int>,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$AmountInputStateImpl extends _AmountInputState {
  const _$AmountInputStateImpl(
      {final List<DutchpayMember> members = const [],
      final Map<int, int> amounts = const {},
      this.isLoading = false,
      this.errorMessage})
      : _members = members,
        _amounts = amounts,
        super._();

  final List<DutchpayMember> _members;
  @override
  @JsonKey()
  List<DutchpayMember> get members {
    if (_members is EqualUnmodifiableListView) return _members;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_members);
  }

  final Map<int, int> _amounts;
  @override
  @JsonKey()
  Map<int, int> get amounts {
    if (_amounts is EqualUnmodifiableMapView) return _amounts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_amounts);
  }

  @override
  @JsonKey()
  final bool isLoading;
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'AmountInputState(members: $members, amounts: $amounts, isLoading: $isLoading, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AmountInputStateImpl &&
            const DeepCollectionEquality().equals(other._members, _members) &&
            const DeepCollectionEquality().equals(other._amounts, _amounts) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_members),
      const DeepCollectionEquality().hash(_amounts),
      isLoading,
      errorMessage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AmountInputStateImplCopyWith<_$AmountInputStateImpl> get copyWith =>
      __$$AmountInputStateImplCopyWithImpl<_$AmountInputStateImpl>(
          this, _$identity);
}

abstract class _AmountInputState extends AmountInputState {
  const factory _AmountInputState(
      {final List<DutchpayMember> members,
      final Map<int, int> amounts,
      final bool isLoading,
      final String? errorMessage}) = _$AmountInputStateImpl;
  const _AmountInputState._() : super._();

  @override
  List<DutchpayMember> get members;
  @override
  Map<int, int> get amounts;
  @override
  bool get isLoading;
  @override
  String? get errorMessage;
  @override
  @JsonKey(ignore: true)
  _$$AmountInputStateImplCopyWith<_$AmountInputStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
