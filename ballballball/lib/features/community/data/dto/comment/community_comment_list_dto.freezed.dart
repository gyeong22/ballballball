// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_comment_list_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CommunityCommentListDto _$CommunityCommentListDtoFromJson(
    Map<String, dynamic> json) {
  return _CommunityCommentListDto.fromJson(json);
}

/// @nodoc
mixin _$CommunityCommentListDto {
  List<CommunityCommentDto> get items => throw _privateConstructorUsedError;
  String? get nextCursor => throw _privateConstructorUsedError;
  bool get hasMore => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommunityCommentListDtoCopyWith<CommunityCommentListDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommunityCommentListDtoCopyWith<$Res> {
  factory $CommunityCommentListDtoCopyWith(CommunityCommentListDto value,
          $Res Function(CommunityCommentListDto) then) =
      _$CommunityCommentListDtoCopyWithImpl<$Res, CommunityCommentListDto>;
  @useResult
  $Res call(
      {List<CommunityCommentDto> items, String? nextCursor, bool hasMore});
}

/// @nodoc
class _$CommunityCommentListDtoCopyWithImpl<$Res,
        $Val extends CommunityCommentListDto>
    implements $CommunityCommentListDtoCopyWith<$Res> {
  _$CommunityCommentListDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? nextCursor = freezed,
    Object? hasMore = null,
  }) {
    return _then(_value.copyWith(
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<CommunityCommentDto>,
      nextCursor: freezed == nextCursor
          ? _value.nextCursor
          : nextCursor // ignore: cast_nullable_to_non_nullable
              as String?,
      hasMore: null == hasMore
          ? _value.hasMore
          : hasMore // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommunityCommentListDtoImplCopyWith<$Res>
    implements $CommunityCommentListDtoCopyWith<$Res> {
  factory _$$CommunityCommentListDtoImplCopyWith(
          _$CommunityCommentListDtoImpl value,
          $Res Function(_$CommunityCommentListDtoImpl) then) =
      __$$CommunityCommentListDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<CommunityCommentDto> items, String? nextCursor, bool hasMore});
}

/// @nodoc
class __$$CommunityCommentListDtoImplCopyWithImpl<$Res>
    extends _$CommunityCommentListDtoCopyWithImpl<$Res,
        _$CommunityCommentListDtoImpl>
    implements _$$CommunityCommentListDtoImplCopyWith<$Res> {
  __$$CommunityCommentListDtoImplCopyWithImpl(
      _$CommunityCommentListDtoImpl _value,
      $Res Function(_$CommunityCommentListDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? nextCursor = freezed,
    Object? hasMore = null,
  }) {
    return _then(_$CommunityCommentListDtoImpl(
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<CommunityCommentDto>,
      nextCursor: freezed == nextCursor
          ? _value.nextCursor
          : nextCursor // ignore: cast_nullable_to_non_nullable
              as String?,
      hasMore: null == hasMore
          ? _value.hasMore
          : hasMore // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CommunityCommentListDtoImpl implements _CommunityCommentListDto {
  const _$CommunityCommentListDtoImpl(
      {final List<CommunityCommentDto> items = const [],
      this.nextCursor,
      this.hasMore = false})
      : _items = items;

  factory _$CommunityCommentListDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommunityCommentListDtoImplFromJson(json);

  final List<CommunityCommentDto> _items;
  @override
  @JsonKey()
  List<CommunityCommentDto> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final String? nextCursor;
  @override
  @JsonKey()
  final bool hasMore;

  @override
  String toString() {
    return 'CommunityCommentListDto(items: $items, nextCursor: $nextCursor, hasMore: $hasMore)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommunityCommentListDtoImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.nextCursor, nextCursor) ||
                other.nextCursor == nextCursor) &&
            (identical(other.hasMore, hasMore) || other.hasMore == hasMore));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_items), nextCursor, hasMore);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommunityCommentListDtoImplCopyWith<_$CommunityCommentListDtoImpl>
      get copyWith => __$$CommunityCommentListDtoImplCopyWithImpl<
          _$CommunityCommentListDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommunityCommentListDtoImplToJson(
      this,
    );
  }
}

abstract class _CommunityCommentListDto implements CommunityCommentListDto {
  const factory _CommunityCommentListDto(
      {final List<CommunityCommentDto> items,
      final String? nextCursor,
      final bool hasMore}) = _$CommunityCommentListDtoImpl;

  factory _CommunityCommentListDto.fromJson(Map<String, dynamic> json) =
      _$CommunityCommentListDtoImpl.fromJson;

  @override
  List<CommunityCommentDto> get items;
  @override
  String? get nextCursor;
  @override
  bool get hasMore;
  @override
  @JsonKey(ignore: true)
  _$$CommunityCommentListDtoImplCopyWith<_$CommunityCommentListDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
