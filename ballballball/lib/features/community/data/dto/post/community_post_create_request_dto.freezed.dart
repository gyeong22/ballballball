// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_post_create_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CommunityPostCreateRequestDto _$CommunityPostCreateRequestDtoFromJson(
    Map<String, dynamic> json) {
  return _CommunityPostCreateRequestDto.fromJson(json);
}

/// @nodoc
mixin _$CommunityPostCreateRequestDto {
  String get title => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  List<String> get images => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommunityPostCreateRequestDtoCopyWith<CommunityPostCreateRequestDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommunityPostCreateRequestDtoCopyWith<$Res> {
  factory $CommunityPostCreateRequestDtoCopyWith(
          CommunityPostCreateRequestDto value,
          $Res Function(CommunityPostCreateRequestDto) then) =
      _$CommunityPostCreateRequestDtoCopyWithImpl<$Res,
          CommunityPostCreateRequestDto>;
  @useResult
  $Res call(
      {String title, String content, String category, List<String> images});
}

/// @nodoc
class _$CommunityPostCreateRequestDtoCopyWithImpl<$Res,
        $Val extends CommunityPostCreateRequestDto>
    implements $CommunityPostCreateRequestDtoCopyWith<$Res> {
  _$CommunityPostCreateRequestDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? content = null,
    Object? category = null,
    Object? images = null,
  }) {
    return _then(_value.copyWith(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      images: null == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommunityPostCreateRequestDtoImplCopyWith<$Res>
    implements $CommunityPostCreateRequestDtoCopyWith<$Res> {
  factory _$$CommunityPostCreateRequestDtoImplCopyWith(
          _$CommunityPostCreateRequestDtoImpl value,
          $Res Function(_$CommunityPostCreateRequestDtoImpl) then) =
      __$$CommunityPostCreateRequestDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String title, String content, String category, List<String> images});
}

/// @nodoc
class __$$CommunityPostCreateRequestDtoImplCopyWithImpl<$Res>
    extends _$CommunityPostCreateRequestDtoCopyWithImpl<$Res,
        _$CommunityPostCreateRequestDtoImpl>
    implements _$$CommunityPostCreateRequestDtoImplCopyWith<$Res> {
  __$$CommunityPostCreateRequestDtoImplCopyWithImpl(
      _$CommunityPostCreateRequestDtoImpl _value,
      $Res Function(_$CommunityPostCreateRequestDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? content = null,
    Object? category = null,
    Object? images = null,
  }) {
    return _then(_$CommunityPostCreateRequestDtoImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      category: null == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String,
      images: null == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CommunityPostCreateRequestDtoImpl
    implements _CommunityPostCreateRequestDto {
  const _$CommunityPostCreateRequestDtoImpl(
      {required this.title,
      required this.content,
      required this.category,
      final List<String> images = const []})
      : _images = images;

  factory _$CommunityPostCreateRequestDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CommunityPostCreateRequestDtoImplFromJson(json);

  @override
  final String title;
  @override
  final String content;
  @override
  final String category;
  final List<String> _images;
  @override
  @JsonKey()
  List<String> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  String toString() {
    return 'CommunityPostCreateRequestDto(title: $title, content: $content, category: $category, images: $images)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommunityPostCreateRequestDtoImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.category, category) ||
                other.category == category) &&
            const DeepCollectionEquality().equals(other._images, _images));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, title, content, category,
      const DeepCollectionEquality().hash(_images));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CommunityPostCreateRequestDtoImplCopyWith<
          _$CommunityPostCreateRequestDtoImpl>
      get copyWith => __$$CommunityPostCreateRequestDtoImplCopyWithImpl<
          _$CommunityPostCreateRequestDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommunityPostCreateRequestDtoImplToJson(
      this,
    );
  }
}

abstract class _CommunityPostCreateRequestDto
    implements CommunityPostCreateRequestDto {
  const factory _CommunityPostCreateRequestDto(
      {required final String title,
      required final String content,
      required final String category,
      final List<String> images}) = _$CommunityPostCreateRequestDtoImpl;

  factory _CommunityPostCreateRequestDto.fromJson(Map<String, dynamic> json) =
      _$CommunityPostCreateRequestDtoImpl.fromJson;

  @override
  String get title;
  @override
  String get content;
  @override
  String get category;
  @override
  List<String> get images;
  @override
  @JsonKey(ignore: true)
  _$$CommunityPostCreateRequestDtoImplCopyWith<
          _$CommunityPostCreateRequestDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
