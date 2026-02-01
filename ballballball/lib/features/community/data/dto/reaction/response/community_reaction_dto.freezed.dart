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
  int get postId => throw _privateConstructorUsedError;
  String? get myReaction => throw _privateConstructorUsedError;
  CommunityPostStatsDto get stats => throw _privateConstructorUsedError;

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
  $Res call({int postId, String? myReaction, CommunityPostStatsDto stats});

  $CommunityPostStatsDtoCopyWith<$Res> get stats;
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
    Object? postId = null,
    Object? myReaction = freezed,
    Object? stats = null,
  }) {
    return _then(_value.copyWith(
      postId: null == postId
          ? _value.postId
          : postId // ignore: cast_nullable_to_non_nullable
              as int,
      myReaction: freezed == myReaction
          ? _value.myReaction
          : myReaction // ignore: cast_nullable_to_non_nullable
              as String?,
      stats: null == stats
          ? _value.stats
          : stats // ignore: cast_nullable_to_non_nullable
              as CommunityPostStatsDto,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $CommunityPostStatsDtoCopyWith<$Res> get stats {
    return $CommunityPostStatsDtoCopyWith<$Res>(_value.stats, (value) {
      return _then(_value.copyWith(stats: value) as $Val);
    });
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
  $Res call({int postId, String? myReaction, CommunityPostStatsDto stats});

  @override
  $CommunityPostStatsDtoCopyWith<$Res> get stats;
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
    Object? postId = null,
    Object? myReaction = freezed,
    Object? stats = null,
  }) {
    return _then(_$CommunityReactionDtoImpl(
      postId: null == postId
          ? _value.postId
          : postId // ignore: cast_nullable_to_non_nullable
              as int,
      myReaction: freezed == myReaction
          ? _value.myReaction
          : myReaction // ignore: cast_nullable_to_non_nullable
              as String?,
      stats: null == stats
          ? _value.stats
          : stats // ignore: cast_nullable_to_non_nullable
              as CommunityPostStatsDto,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CommunityReactionDtoImpl implements _CommunityReactionDto {
  const _$CommunityReactionDtoImpl(
      {this.postId = 0,
      this.myReaction,
      this.stats = const CommunityPostStatsDto()});

  factory _$CommunityReactionDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommunityReactionDtoImplFromJson(json);

  @override
  @JsonKey()
  final int postId;
  @override
  final String? myReaction;
  @override
  @JsonKey()
  final CommunityPostStatsDto stats;

  @override
  String toString() {
    return 'CommunityReactionDto(postId: $postId, myReaction: $myReaction, stats: $stats)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommunityReactionDtoImpl &&
            (identical(other.postId, postId) || other.postId == postId) &&
            (identical(other.myReaction, myReaction) ||
                other.myReaction == myReaction) &&
            (identical(other.stats, stats) || other.stats == stats));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, postId, myReaction, stats);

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
      {final int postId,
      final String? myReaction,
      final CommunityPostStatsDto stats}) = _$CommunityReactionDtoImpl;

  factory _CommunityReactionDto.fromJson(Map<String, dynamic> json) =
      _$CommunityReactionDtoImpl.fromJson;

  @override
  int get postId;
  @override
  String? get myReaction;
  @override
  CommunityPostStatsDto get stats;
  @override
  @JsonKey(ignore: true)
  _$$CommunityReactionDtoImplCopyWith<_$CommunityReactionDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
