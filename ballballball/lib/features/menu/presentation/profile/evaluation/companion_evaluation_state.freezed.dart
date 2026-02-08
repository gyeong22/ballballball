// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'companion_evaluation_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$EvaluationMember {
  int get userId => throw _privateConstructorUsedError;
  String get nickname => throw _privateConstructorUsedError;
  String? get profileImageUrl => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $EvaluationMemberCopyWith<EvaluationMember> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EvaluationMemberCopyWith<$Res> {
  factory $EvaluationMemberCopyWith(
          EvaluationMember value, $Res Function(EvaluationMember) then) =
      _$EvaluationMemberCopyWithImpl<$Res, EvaluationMember>;
  @useResult
  $Res call({int userId, String nickname, String? profileImageUrl});
}

/// @nodoc
class _$EvaluationMemberCopyWithImpl<$Res, $Val extends EvaluationMember>
    implements $EvaluationMemberCopyWith<$Res> {
  _$EvaluationMemberCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? nickname = null,
    Object? profileImageUrl = freezed,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      nickname: null == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String,
      profileImageUrl: freezed == profileImageUrl
          ? _value.profileImageUrl
          : profileImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EvaluationMemberImplCopyWith<$Res>
    implements $EvaluationMemberCopyWith<$Res> {
  factory _$$EvaluationMemberImplCopyWith(_$EvaluationMemberImpl value,
          $Res Function(_$EvaluationMemberImpl) then) =
      __$$EvaluationMemberImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int userId, String nickname, String? profileImageUrl});
}

/// @nodoc
class __$$EvaluationMemberImplCopyWithImpl<$Res>
    extends _$EvaluationMemberCopyWithImpl<$Res, _$EvaluationMemberImpl>
    implements _$$EvaluationMemberImplCopyWith<$Res> {
  __$$EvaluationMemberImplCopyWithImpl(_$EvaluationMemberImpl _value,
      $Res Function(_$EvaluationMemberImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? nickname = null,
    Object? profileImageUrl = freezed,
  }) {
    return _then(_$EvaluationMemberImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      nickname: null == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String,
      profileImageUrl: freezed == profileImageUrl
          ? _value.profileImageUrl
          : profileImageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$EvaluationMemberImpl implements _EvaluationMember {
  const _$EvaluationMemberImpl(
      {required this.userId, required this.nickname, this.profileImageUrl});

  @override
  final int userId;
  @override
  final String nickname;
  @override
  final String? profileImageUrl;

  @override
  String toString() {
    return 'EvaluationMember(userId: $userId, nickname: $nickname, profileImageUrl: $profileImageUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EvaluationMemberImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.profileImageUrl, profileImageUrl) ||
                other.profileImageUrl == profileImageUrl));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, nickname, profileImageUrl);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$EvaluationMemberImplCopyWith<_$EvaluationMemberImpl> get copyWith =>
      __$$EvaluationMemberImplCopyWithImpl<_$EvaluationMemberImpl>(
          this, _$identity);
}

abstract class _EvaluationMember implements EvaluationMember {
  const factory _EvaluationMember(
      {required final int userId,
      required final String nickname,
      final String? profileImageUrl}) = _$EvaluationMemberImpl;

  @override
  int get userId;
  @override
  String get nickname;
  @override
  String? get profileImageUrl;
  @override
  @JsonKey(ignore: true)
  _$$EvaluationMemberImplCopyWith<_$EvaluationMemberImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$CompanionEvaluationState {
  List<EvaluationMember> get allMembers => throw _privateConstructorUsedError;
  Map<int, int> get ratings => throw _privateConstructorUsedError;
  bool get isSubmitting => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $CompanionEvaluationStateCopyWith<CompanionEvaluationState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompanionEvaluationStateCopyWith<$Res> {
  factory $CompanionEvaluationStateCopyWith(CompanionEvaluationState value,
          $Res Function(CompanionEvaluationState) then) =
      _$CompanionEvaluationStateCopyWithImpl<$Res, CompanionEvaluationState>;
  @useResult
  $Res call(
      {List<EvaluationMember> allMembers,
      Map<int, int> ratings,
      bool isSubmitting});
}

/// @nodoc
class _$CompanionEvaluationStateCopyWithImpl<$Res,
        $Val extends CompanionEvaluationState>
    implements $CompanionEvaluationStateCopyWith<$Res> {
  _$CompanionEvaluationStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? allMembers = null,
    Object? ratings = null,
    Object? isSubmitting = null,
  }) {
    return _then(_value.copyWith(
      allMembers: null == allMembers
          ? _value.allMembers
          : allMembers // ignore: cast_nullable_to_non_nullable
              as List<EvaluationMember>,
      ratings: null == ratings
          ? _value.ratings
          : ratings // ignore: cast_nullable_to_non_nullable
              as Map<int, int>,
      isSubmitting: null == isSubmitting
          ? _value.isSubmitting
          : isSubmitting // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CompanionEvaluationStateImplCopyWith<$Res>
    implements $CompanionEvaluationStateCopyWith<$Res> {
  factory _$$CompanionEvaluationStateImplCopyWith(
          _$CompanionEvaluationStateImpl value,
          $Res Function(_$CompanionEvaluationStateImpl) then) =
      __$$CompanionEvaluationStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<EvaluationMember> allMembers,
      Map<int, int> ratings,
      bool isSubmitting});
}

/// @nodoc
class __$$CompanionEvaluationStateImplCopyWithImpl<$Res>
    extends _$CompanionEvaluationStateCopyWithImpl<$Res,
        _$CompanionEvaluationStateImpl>
    implements _$$CompanionEvaluationStateImplCopyWith<$Res> {
  __$$CompanionEvaluationStateImplCopyWithImpl(
      _$CompanionEvaluationStateImpl _value,
      $Res Function(_$CompanionEvaluationStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? allMembers = null,
    Object? ratings = null,
    Object? isSubmitting = null,
  }) {
    return _then(_$CompanionEvaluationStateImpl(
      allMembers: null == allMembers
          ? _value._allMembers
          : allMembers // ignore: cast_nullable_to_non_nullable
              as List<EvaluationMember>,
      ratings: null == ratings
          ? _value._ratings
          : ratings // ignore: cast_nullable_to_non_nullable
              as Map<int, int>,
      isSubmitting: null == isSubmitting
          ? _value.isSubmitting
          : isSubmitting // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$CompanionEvaluationStateImpl extends _CompanionEvaluationState {
  const _$CompanionEvaluationStateImpl(
      {final List<EvaluationMember> allMembers = const [],
      final Map<int, int> ratings = const {},
      this.isSubmitting = false})
      : _allMembers = allMembers,
        _ratings = ratings,
        super._();

  final List<EvaluationMember> _allMembers;
  @override
  @JsonKey()
  List<EvaluationMember> get allMembers {
    if (_allMembers is EqualUnmodifiableListView) return _allMembers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_allMembers);
  }

  final Map<int, int> _ratings;
  @override
  @JsonKey()
  Map<int, int> get ratings {
    if (_ratings is EqualUnmodifiableMapView) return _ratings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_ratings);
  }

  @override
  @JsonKey()
  final bool isSubmitting;

  @override
  String toString() {
    return 'CompanionEvaluationState(allMembers: $allMembers, ratings: $ratings, isSubmitting: $isSubmitting)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CompanionEvaluationStateImpl &&
            const DeepCollectionEquality()
                .equals(other._allMembers, _allMembers) &&
            const DeepCollectionEquality().equals(other._ratings, _ratings) &&
            (identical(other.isSubmitting, isSubmitting) ||
                other.isSubmitting == isSubmitting));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_allMembers),
      const DeepCollectionEquality().hash(_ratings),
      isSubmitting);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CompanionEvaluationStateImplCopyWith<_$CompanionEvaluationStateImpl>
      get copyWith => __$$CompanionEvaluationStateImplCopyWithImpl<
          _$CompanionEvaluationStateImpl>(this, _$identity);
}

abstract class _CompanionEvaluationState extends CompanionEvaluationState {
  const factory _CompanionEvaluationState(
      {final List<EvaluationMember> allMembers,
      final Map<int, int> ratings,
      final bool isSubmitting}) = _$CompanionEvaluationStateImpl;
  const _CompanionEvaluationState._() : super._();

  @override
  List<EvaluationMember> get allMembers;
  @override
  Map<int, int> get ratings;
  @override
  bool get isSubmitting;
  @override
  @JsonKey(ignore: true)
  _$$CompanionEvaluationStateImplCopyWith<_$CompanionEvaluationStateImpl>
      get copyWith => throw _privateConstructorUsedError;
}
