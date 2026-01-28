// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_post_update_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CommunityPostUpdateRequestDto _$CommunityPostUpdateRequestDtoFromJson(
    Map<String, dynamic> json) {
  return _CommunityPostUpdateRequestDto.fromJson(json);
}

/// @nodoc
mixin _$CommunityPostUpdateRequestDto {
  String? get title => throw _privateConstructorUsedError;
  String? get content => throw _privateConstructorUsedError;
  String? get category => throw _privateConstructorUsedError;
  List<String>? get images => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CommunityPostUpdateRequestDtoCopyWith<CommunityPostUpdateRequestDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CommunityPostUpdateRequestDtoCopyWith<$Res> {
  factory $CommunityPostUpdateRequestDtoCopyWith(
          CommunityPostUpdateRequestDto value,
          $Res Function(CommunityPostUpdateRequestDto) then) =
      _$CommunityPostUpdateRequestDtoCopyWithImpl<$Res,
          CommunityPostUpdateRequestDto>;
  @useResult
  $Res call(
      {String? title, String? content, String? category, List<String>? images});
}

/// @nodoc
class _$CommunityPostUpdateRequestDtoCopyWithImpl<$Res,
        $Val extends CommunityPostUpdateRequestDto>
    implements $CommunityPostUpdateRequestDtoCopyWith<$Res> {
  _$CommunityPostUpdateRequestDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = freezed,
    Object? content = freezed,
    Object? category = freezed,
    Object? images = freezed,
  }) {
    return _then(_value.copyWith(
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      images: freezed == images
          ? _value.images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CommunityPostUpdateRequestDtoImplCopyWith<$Res>
    implements $CommunityPostUpdateRequestDtoCopyWith<$Res> {
  factory _$$CommunityPostUpdateRequestDtoImplCopyWith(
          _$CommunityPostUpdateRequestDtoImpl value,
          $Res Function(_$CommunityPostUpdateRequestDtoImpl) then) =
      __$$CommunityPostUpdateRequestDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? title, String? content, String? category, List<String>? images});
}

/// @nodoc
class __$$CommunityPostUpdateRequestDtoImplCopyWithImpl<$Res>
    extends _$CommunityPostUpdateRequestDtoCopyWithImpl<$Res,
        _$CommunityPostUpdateRequestDtoImpl>
    implements _$$CommunityPostUpdateRequestDtoImplCopyWith<$Res> {
  __$$CommunityPostUpdateRequestDtoImplCopyWithImpl(
      _$CommunityPostUpdateRequestDtoImpl _value,
      $Res Function(_$CommunityPostUpdateRequestDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = freezed,
    Object? content = freezed,
    Object? category = freezed,
    Object? images = freezed,
  }) {
    return _then(_$CommunityPostUpdateRequestDtoImpl(
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      content: freezed == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String?,
      category: freezed == category
          ? _value.category
          : category // ignore: cast_nullable_to_non_nullable
              as String?,
      images: freezed == images
          ? _value._images
          : images // ignore: cast_nullable_to_non_nullable
              as List<String>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CommunityPostUpdateRequestDtoImpl
    implements _CommunityPostUpdateRequestDto {
  const _$CommunityPostUpdateRequestDtoImpl(
      {this.title, this.content, this.category, final List<String>? images})
      : _images = images;

  factory _$CommunityPostUpdateRequestDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CommunityPostUpdateRequestDtoImplFromJson(json);

  @override
  final String? title;
  @override
  final String? content;
  @override
  final String? category;
  final List<String>? _images;
  @override
  List<String>? get images {
    final value = _images;
    if (value == null) return null;
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'CommunityPostUpdateRequestDto(title: $title, content: $content, category: $category, images: $images)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CommunityPostUpdateRequestDtoImpl &&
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
  _$$CommunityPostUpdateRequestDtoImplCopyWith<
          _$CommunityPostUpdateRequestDtoImpl>
      get copyWith => __$$CommunityPostUpdateRequestDtoImplCopyWithImpl<
          _$CommunityPostUpdateRequestDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CommunityPostUpdateRequestDtoImplToJson(
      this,
    );
  }
}

abstract class _CommunityPostUpdateRequestDto
    implements CommunityPostUpdateRequestDto {
  const factory _CommunityPostUpdateRequestDto(
      {final String? title,
      final String? content,
      final String? category,
      final List<String>? images}) = _$CommunityPostUpdateRequestDtoImpl;

  factory _CommunityPostUpdateRequestDto.fromJson(Map<String, dynamic> json) =
      _$CommunityPostUpdateRequestDtoImpl.fromJson;

  @override
  String? get title;
  @override
  String? get content;
  @override
  String? get category;
  @override
  List<String>? get images;
  @override
  @JsonKey(ignore: true)
  _$$CommunityPostUpdateRequestDtoImplCopyWith<
          _$CommunityPostUpdateRequestDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
