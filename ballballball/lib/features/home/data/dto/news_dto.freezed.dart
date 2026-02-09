// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'news_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

NewsItemDto _$NewsItemDtoFromJson(Map<String, dynamic> json) {
  return _NewsItemDto.fromJson(json);
}

/// @nodoc
mixin _$NewsItemDto {
  int get newsId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  DateTime? get publishedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NewsItemDtoCopyWith<NewsItemDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NewsItemDtoCopyWith<$Res> {
  factory $NewsItemDtoCopyWith(
          NewsItemDto value, $Res Function(NewsItemDto) then) =
      _$NewsItemDtoCopyWithImpl<$Res, NewsItemDto>;
  @useResult
  $Res call(
      {int newsId,
      String title,
      String url,
      String? imageUrl,
      DateTime? publishedAt});
}

/// @nodoc
class _$NewsItemDtoCopyWithImpl<$Res, $Val extends NewsItemDto>
    implements $NewsItemDtoCopyWith<$Res> {
  _$NewsItemDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? newsId = null,
    Object? title = null,
    Object? url = null,
    Object? imageUrl = freezed,
    Object? publishedAt = freezed,
  }) {
    return _then(_value.copyWith(
      newsId: null == newsId
          ? _value.newsId
          : newsId // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      publishedAt: freezed == publishedAt
          ? _value.publishedAt
          : publishedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NewsItemDtoImplCopyWith<$Res>
    implements $NewsItemDtoCopyWith<$Res> {
  factory _$$NewsItemDtoImplCopyWith(
          _$NewsItemDtoImpl value, $Res Function(_$NewsItemDtoImpl) then) =
      __$$NewsItemDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int newsId,
      String title,
      String url,
      String? imageUrl,
      DateTime? publishedAt});
}

/// @nodoc
class __$$NewsItemDtoImplCopyWithImpl<$Res>
    extends _$NewsItemDtoCopyWithImpl<$Res, _$NewsItemDtoImpl>
    implements _$$NewsItemDtoImplCopyWith<$Res> {
  __$$NewsItemDtoImplCopyWithImpl(
      _$NewsItemDtoImpl _value, $Res Function(_$NewsItemDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? newsId = null,
    Object? title = null,
    Object? url = null,
    Object? imageUrl = freezed,
    Object? publishedAt = freezed,
  }) {
    return _then(_$NewsItemDtoImpl(
      newsId: null == newsId
          ? _value.newsId
          : newsId // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      publishedAt: freezed == publishedAt
          ? _value.publishedAt
          : publishedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NewsItemDtoImpl implements _NewsItemDto {
  const _$NewsItemDtoImpl(
      {required this.newsId,
      required this.title,
      required this.url,
      this.imageUrl,
      this.publishedAt});

  factory _$NewsItemDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$NewsItemDtoImplFromJson(json);

  @override
  final int newsId;
  @override
  final String title;
  @override
  final String url;
  @override
  final String? imageUrl;
  @override
  final DateTime? publishedAt;

  @override
  String toString() {
    return 'NewsItemDto(newsId: $newsId, title: $title, url: $url, imageUrl: $imageUrl, publishedAt: $publishedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NewsItemDtoImpl &&
            (identical(other.newsId, newsId) || other.newsId == newsId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.publishedAt, publishedAt) ||
                other.publishedAt == publishedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, newsId, title, url, imageUrl, publishedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NewsItemDtoImplCopyWith<_$NewsItemDtoImpl> get copyWith =>
      __$$NewsItemDtoImplCopyWithImpl<_$NewsItemDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NewsItemDtoImplToJson(
      this,
    );
  }
}

abstract class _NewsItemDto implements NewsItemDto {
  const factory _NewsItemDto(
      {required final int newsId,
      required final String title,
      required final String url,
      final String? imageUrl,
      final DateTime? publishedAt}) = _$NewsItemDtoImpl;

  factory _NewsItemDto.fromJson(Map<String, dynamic> json) =
      _$NewsItemDtoImpl.fromJson;

  @override
  int get newsId;
  @override
  String get title;
  @override
  String get url;
  @override
  String? get imageUrl;
  @override
  DateTime? get publishedAt;
  @override
  @JsonKey(ignore: true)
  _$$NewsItemDtoImplCopyWith<_$NewsItemDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NewsListResponseDto _$NewsListResponseDtoFromJson(Map<String, dynamic> json) {
  return _NewsListResponseDto.fromJson(json);
}

/// @nodoc
mixin _$NewsListResponseDto {
  List<NewsItemDto> get items => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $NewsListResponseDtoCopyWith<NewsListResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NewsListResponseDtoCopyWith<$Res> {
  factory $NewsListResponseDtoCopyWith(
          NewsListResponseDto value, $Res Function(NewsListResponseDto) then) =
      _$NewsListResponseDtoCopyWithImpl<$Res, NewsListResponseDto>;
  @useResult
  $Res call({List<NewsItemDto> items});
}

/// @nodoc
class _$NewsListResponseDtoCopyWithImpl<$Res, $Val extends NewsListResponseDto>
    implements $NewsListResponseDtoCopyWith<$Res> {
  _$NewsListResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
  }) {
    return _then(_value.copyWith(
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<NewsItemDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NewsListResponseDtoImplCopyWith<$Res>
    implements $NewsListResponseDtoCopyWith<$Res> {
  factory _$$NewsListResponseDtoImplCopyWith(_$NewsListResponseDtoImpl value,
          $Res Function(_$NewsListResponseDtoImpl) then) =
      __$$NewsListResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<NewsItemDto> items});
}

/// @nodoc
class __$$NewsListResponseDtoImplCopyWithImpl<$Res>
    extends _$NewsListResponseDtoCopyWithImpl<$Res, _$NewsListResponseDtoImpl>
    implements _$$NewsListResponseDtoImplCopyWith<$Res> {
  __$$NewsListResponseDtoImplCopyWithImpl(_$NewsListResponseDtoImpl _value,
      $Res Function(_$NewsListResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? items = null,
  }) {
    return _then(_$NewsListResponseDtoImpl(
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<NewsItemDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NewsListResponseDtoImpl implements _NewsListResponseDto {
  const _$NewsListResponseDtoImpl({required final List<NewsItemDto> items})
      : _items = items;

  factory _$NewsListResponseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$NewsListResponseDtoImplFromJson(json);

  final List<NewsItemDto> _items;
  @override
  List<NewsItemDto> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  String toString() {
    return 'NewsListResponseDto(items: $items)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NewsListResponseDtoImpl &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_items));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$NewsListResponseDtoImplCopyWith<_$NewsListResponseDtoImpl> get copyWith =>
      __$$NewsListResponseDtoImplCopyWithImpl<_$NewsListResponseDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NewsListResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _NewsListResponseDto implements NewsListResponseDto {
  const factory _NewsListResponseDto({required final List<NewsItemDto> items}) =
      _$NewsListResponseDtoImpl;

  factory _NewsListResponseDto.fromJson(Map<String, dynamic> json) =
      _$NewsListResponseDtoImpl.fromJson;

  @override
  List<NewsItemDto> get items;
  @override
  @JsonKey(ignore: true)
  _$$NewsListResponseDtoImplCopyWith<_$NewsListResponseDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
