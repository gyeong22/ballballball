// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_post_list_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CommunityPostListDto _$CommunityPostListDtoFromJson(Map<String, dynamic> json) {
  return _CommunityPostListDto.fromJson(json);
}

/// @nodoc
mixin _$CommunityPostListDto {
  List<CommunityPostListItemDto> get items =>
      throw _privateConstructorUsedError;
  int? get nextCursor => throw _privateConstructorUsedError;
  bool get hasNext => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommunityPostListDtoCopyWith<CommunityPostListDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommunityPostListDtoCopyWith<$Res> {
  factory $CommunityPostListDtoCopyWith(CommunityPostListDto value,
          $Res Function(CommunityPostListDto) then) =
      _$CommunityPostListDtoCopyWithImpl<$Res, CommunityPostListDto>;
  @useResult
  $Res call(
      {List<CommunityPostListItemDto> items, int? nextCursor, bool hasNext});
}

/// @nodoc
class _$CommunityPostListDtoCopyWithImpl<$Res,
        $Val extends CommunityPostListDto>
    implements $CommunityPostListDtoCopyWith<$Res> {
  _$CommunityPostListDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? nextCursor = freezed,
    Object? hasNext = null,
  }) {
    return _then(_value.copyWith(
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<CommunityPostListItemDto>,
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
abstract class _$$CommunityPostListDtoImplCopyWith<$Res>
    implements $CommunityPostListDtoCopyWith<$Res> {
  factory _$$CommunityPostListDtoImplCopyWith(_$CommunityPostListDtoImpl value,
          $Res Function(_$CommunityPostListDtoImpl) then) =
      __$$CommunityPostListDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<CommunityPostListItemDto> items, int? nextCursor, bool hasNext});
}

/// @nodoc
class __$$CommunityPostListDtoImplCopyWithImpl<$Res>
    extends _$CommunityPostListDtoCopyWithImpl<$Res, _$CommunityPostListDtoImpl>
    implements _$$CommunityPostListDtoImplCopyWith<$Res> {
  __$$CommunityPostListDtoImplCopyWithImpl(_$CommunityPostListDtoImpl _value,
      $Res Function(_$CommunityPostListDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
    Object? nextCursor = freezed,
    Object? hasNext = null,
  }) {
    return _then(_$CommunityPostListDtoImpl(
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<CommunityPostListItemDto>,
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
class _$CommunityPostListDtoImpl implements _CommunityPostListDto {
  const _$CommunityPostListDtoImpl(
      {final List<CommunityPostListItemDto> items = const [],
      this.nextCursor,
      this.hasNext = false})
      : _items = items;

  factory _$CommunityPostListDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CommunityPostListDtoImplFromJson(json);

  final List<CommunityPostListItemDto> _items;
  @override
  @JsonKey()
  List<CommunityPostListItemDto> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final int? nextCursor;
  @override
  @JsonKey()
  final bool hasNext;

  @override
  String toString() {
    return 'CommunityPostListDto(items: $items, nextCursor: $nextCursor, hasNext: $hasNext)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommunityPostListDtoImpl &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.nextCursor, nextCursor) ||
                other.nextCursor == nextCursor) &&
            (identical(other.hasNext, hasNext) || other.hasNext == hasNext));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_items), nextCursor, hasNext);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommunityPostListDtoImplCopyWith<_$CommunityPostListDtoImpl>
      get copyWith =>
          __$$CommunityPostListDtoImplCopyWithImpl<_$CommunityPostListDtoImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommunityPostListDtoImplToJson(
      this,
    );
  }
}

abstract class _CommunityPostListDto implements CommunityPostListDto {
  const factory _CommunityPostListDto(
      {final List<CommunityPostListItemDto> items,
      final int? nextCursor,
      final bool hasNext}) = _$CommunityPostListDtoImpl;

  factory _CommunityPostListDto.fromJson(Map<String, dynamic> json) =
      _$CommunityPostListDtoImpl.fromJson;

  @override
  List<CommunityPostListItemDto> get items;
  @override
  int? get nextCursor;
  @override
  bool get hasNext;
  @override
  @JsonKey(ignore: true)
  _$$CommunityPostListDtoImplCopyWith<_$CommunityPostListDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
