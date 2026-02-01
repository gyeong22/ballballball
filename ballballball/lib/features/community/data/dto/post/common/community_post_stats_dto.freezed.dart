// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_post_stats_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CommunityPostStatsDto _$CommunityPostStatsDtoFromJson(
    Map<String, dynamic> json) {
  return _CommunityPostStatsDto.fromJson(json);
}

/// @nodoc
mixin _$CommunityPostStatsDto {
  int get viewCount => throw _privateConstructorUsedError;
  int get likeCount => throw _privateConstructorUsedError;
  int get commentCount => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommunityPostStatsDtoCopyWith<CommunityPostStatsDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommunityPostStatsDtoCopyWith<$Res> {
  factory $CommunityPostStatsDtoCopyWith(CommunityPostStatsDto value,
          $Res Function(CommunityPostStatsDto) then) =
      _$CommunityPostStatsDtoCopyWithImpl<$Res, CommunityPostStatsDto>;
  @useResult
  $Res call({int viewCount, int likeCount, int commentCount});
}

/// @nodoc
class _$CommunityPostStatsDtoCopyWithImpl<$Res,
        $Val extends CommunityPostStatsDto>
    implements $CommunityPostStatsDtoCopyWith<$Res> {
  _$CommunityPostStatsDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? viewCount = null,
    Object? likeCount = null,
    Object? commentCount = null,
  }) {
    return _then(_value.copyWith(
      viewCount: null == viewCount
          ? _value.viewCount
          : viewCount // ignore: cast_nullable_to_non_nullable
              as int,
      likeCount: null == likeCount
          ? _value.likeCount
          : likeCount // ignore: cast_nullable_to_non_nullable
              as int,
      commentCount: null == commentCount
          ? _value.commentCount
          : commentCount // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommunityPostStatsDtoImplCopyWith<$Res>
    implements $CommunityPostStatsDtoCopyWith<$Res> {
  factory _$$CommunityPostStatsDtoImplCopyWith(
          _$CommunityPostStatsDtoImpl value,
          $Res Function(_$CommunityPostStatsDtoImpl) then) =
      __$$CommunityPostStatsDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int viewCount, int likeCount, int commentCount});
}

/// @nodoc
class __$$CommunityPostStatsDtoImplCopyWithImpl<$Res>
    extends _$CommunityPostStatsDtoCopyWithImpl<$Res,
        _$CommunityPostStatsDtoImpl>
    implements _$$CommunityPostStatsDtoImplCopyWith<$Res> {
  __$$CommunityPostStatsDtoImplCopyWithImpl(_$CommunityPostStatsDtoImpl _value,
      $Res Function(_$CommunityPostStatsDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? viewCount = null,
    Object? likeCount = null,
    Object? commentCount = null,
  }) {
    return _then(_$CommunityPostStatsDtoImpl(
      viewCount: null == viewCount
          ? _value.viewCount
          : viewCount // ignore: cast_nullable_to_non_nullable
              as int,
      likeCount: null == likeCount
          ? _value.likeCount
          : likeCount // ignore: cast_nullable_to_non_nullable
              as int,
      commentCount: null == commentCount
          ? _value.commentCount
          : commentCount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CommunityPostStatsDtoImpl implements _CommunityPostStatsDto {
  const _$CommunityPostStatsDtoImpl(
      {this.viewCount = 0, this.likeCount = 0, this.commentCount = 0});

  factory _$CommunityPostStatsDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommunityPostStatsDtoImplFromJson(json);

  @override
  @JsonKey()
  final int viewCount;
  @override
  @JsonKey()
  final int likeCount;
  @override
  @JsonKey()
  final int commentCount;

  @override
  String toString() {
    return 'CommunityPostStatsDto(viewCount: $viewCount, likeCount: $likeCount, commentCount: $commentCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommunityPostStatsDtoImpl &&
            (identical(other.viewCount, viewCount) ||
                other.viewCount == viewCount) &&
            (identical(other.likeCount, likeCount) ||
                other.likeCount == likeCount) &&
            (identical(other.commentCount, commentCount) ||
                other.commentCount == commentCount));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, viewCount, likeCount, commentCount);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommunityPostStatsDtoImplCopyWith<_$CommunityPostStatsDtoImpl>
      get copyWith => __$$CommunityPostStatsDtoImplCopyWithImpl<
          _$CommunityPostStatsDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommunityPostStatsDtoImplToJson(
      this,
    );
  }
}

abstract class _CommunityPostStatsDto implements CommunityPostStatsDto {
  const factory _CommunityPostStatsDto(
      {final int viewCount,
      final int likeCount,
      final int commentCount}) = _$CommunityPostStatsDtoImpl;

  factory _CommunityPostStatsDto.fromJson(Map<String, dynamic> json) =
      _$CommunityPostStatsDtoImpl.fromJson;

  @override
  int get viewCount;
  @override
  int get likeCount;
  @override
  int get commentCount;
  @override
  @JsonKey(ignore: true)
  _$$CommunityPostStatsDtoImplCopyWith<_$CommunityPostStatsDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
