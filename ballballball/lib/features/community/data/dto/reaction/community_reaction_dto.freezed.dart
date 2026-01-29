// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_reaction_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CommunityReactionDto _$CommunityReactionDtoFromJson(Map<String, dynamic> json) {
  return _CommunityReactionDto.fromJson(json);
}

/// @nodoc
mixin _$CommunityReactionDto {
  bool get reacted => throw _privateConstructorUsedError;
  String? get reactionType => throw _privateConstructorUsedError;
  int get likeCount => throw _privateConstructorUsedError;
  int get dislikeCount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommunityReactionDtoCopyWith<CommunityReactionDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommunityReactionDtoCopyWith<$Res> {
  factory $CommunityReactionDtoCopyWith(CommunityReactionDto value,
          $Res Function(CommunityReactionDto) then) =
      _$CommunityReactionDtoCopyWithImpl<$Res, CommunityReactionDto>;
  @useResult
  $Res call(
      {bool reacted, String? reactionType, int likeCount, int dislikeCount});
}

/// @nodoc
class _$CommunityReactionDtoCopyWithImpl<$Res,
        $Val extends CommunityReactionDto>
    implements $CommunityReactionDtoCopyWith<$Res> {
  _$CommunityReactionDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reacted = null,
    Object? reactionType = freezed,
    Object? likeCount = null,
    Object? dislikeCount = null,
  }) {
    return _then(_value.copyWith(
      reacted: null == reacted
          ? _value.reacted
          : reacted // ignore: cast_nullable_to_non_nullable
              as bool,
      reactionType: freezed == reactionType
          ? _value.reactionType
          : reactionType // ignore: cast_nullable_to_non_nullable
              as String?,
      likeCount: null == likeCount
          ? _value.likeCount
          : likeCount // ignore: cast_nullable_to_non_nullable
              as int,
      dislikeCount: null == dislikeCount
          ? _value.dislikeCount
          : dislikeCount // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommunityReactionDtoImplCopyWith<$Res>
    implements $CommunityReactionDtoCopyWith<$Res> {
  factory _$$CommunityReactionDtoImplCopyWith(_$CommunityReactionDtoImpl value,
          $Res Function(_$CommunityReactionDtoImpl) then) =
      __$$CommunityReactionDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool reacted, String? reactionType, int likeCount, int dislikeCount});
}

/// @nodoc
class __$$CommunityReactionDtoImplCopyWithImpl<$Res>
    extends _$CommunityReactionDtoCopyWithImpl<$Res, _$CommunityReactionDtoImpl>
    implements _$$CommunityReactionDtoImplCopyWith<$Res> {
  __$$CommunityReactionDtoImplCopyWithImpl(_$CommunityReactionDtoImpl _value,
      $Res Function(_$CommunityReactionDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reacted = null,
    Object? reactionType = freezed,
    Object? likeCount = null,
    Object? dislikeCount = null,
  }) {
    return _then(_$CommunityReactionDtoImpl(
      reacted: null == reacted
          ? _value.reacted
          : reacted // ignore: cast_nullable_to_non_nullable
              as bool,
      reactionType: freezed == reactionType
          ? _value.reactionType
          : reactionType // ignore: cast_nullable_to_non_nullable
              as String?,
      likeCount: null == likeCount
          ? _value.likeCount
          : likeCount // ignore: cast_nullable_to_non_nullable
              as int,
      dislikeCount: null == dislikeCount
          ? _value.dislikeCount
          : dislikeCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CommunityReactionDtoImpl implements _CommunityReactionDto {
  const _$CommunityReactionDtoImpl(
      {this.reacted = false,
      this.reactionType,
      this.likeCount = 0,
      this.dislikeCount = 0});

  factory _$CommunityReactionDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommunityReactionDtoImplFromJson(json);

  @override
  @JsonKey()
  final bool reacted;
  @override
  final String? reactionType;
  @override
  @JsonKey()
  final int likeCount;
  @override
  @JsonKey()
  final int dislikeCount;

  @override
  String toString() {
    return 'CommunityReactionDto(reacted: $reacted, reactionType: $reactionType, likeCount: $likeCount, dislikeCount: $dislikeCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommunityReactionDtoImpl &&
            (identical(other.reacted, reacted) || other.reacted == reacted) &&
            (identical(other.reactionType, reactionType) ||
                other.reactionType == reactionType) &&
            (identical(other.likeCount, likeCount) ||
                other.likeCount == likeCount) &&
            (identical(other.dislikeCount, dislikeCount) ||
                other.dislikeCount == dislikeCount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, reacted, reactionType, likeCount, dislikeCount);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommunityReactionDtoImplCopyWith<_$CommunityReactionDtoImpl>
      get copyWith =>
          __$$CommunityReactionDtoImplCopyWithImpl<_$CommunityReactionDtoImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommunityReactionDtoImplToJson(
      this,
    );
  }
}

abstract class _CommunityReactionDto implements CommunityReactionDto {
  const factory _CommunityReactionDto(
      {final bool reacted,
      final String? reactionType,
      final int likeCount,
      final int dislikeCount}) = _$CommunityReactionDtoImpl;

  factory _CommunityReactionDto.fromJson(Map<String, dynamic> json) =
      _$CommunityReactionDtoImpl.fromJson;

  @override
  bool get reacted;
  @override
  String? get reactionType;
  @override
  int get likeCount;
  @override
  int get dislikeCount;
  @override
  @JsonKey(ignore: true)
  _$$CommunityReactionDtoImplCopyWith<_$CommunityReactionDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
