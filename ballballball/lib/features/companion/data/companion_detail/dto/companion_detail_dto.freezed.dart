// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'companion_detail_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CompanionDetailDto _$CompanionDetailDtoFromJson(Map<String, dynamic> json) {
  return _CompanionDetailDto.fromJson(json);
}

/// @nodoc
mixin _$CompanionDetailDto {
  int get companionId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  List<TagDto> get tags => throw _privateConstructorUsedError;
  int get currentParticipants => throw _privateConstructorUsedError;
  int get maxParticipants => throw _privateConstructorUsedError;
  bool get isParticipate => throw _privateConstructorUsedError;
  String get status =>
      throw _privateConstructorUsedError; // "OPEN", "CLOSED", "FULL"
  DateTime get createdAt => throw _privateConstructorUsedError; // 작성 일시
  UserSummaryDto get user => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CompanionDetailDtoCopyWith<CompanionDetailDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompanionDetailDtoCopyWith<$Res> {
  factory $CompanionDetailDtoCopyWith(
          CompanionDetailDto value, $Res Function(CompanionDetailDto) then) =
      _$CompanionDetailDtoCopyWithImpl<$Res, CompanionDetailDto>;
  @useResult
  $Res call(
      {int companionId,
      String title,
      String content,
      List<TagDto> tags,
      int currentParticipants,
      int maxParticipants,
      bool isParticipate,
      String status,
      DateTime createdAt,
      UserSummaryDto user});

  $UserSummaryDtoCopyWith<$Res> get user;
}

/// @nodoc
class _$CompanionDetailDtoCopyWithImpl<$Res, $Val extends CompanionDetailDto>
    implements $CompanionDetailDtoCopyWith<$Res> {
  _$CompanionDetailDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? companionId = null,
    Object? title = null,
    Object? content = null,
    Object? tags = null,
    Object? currentParticipants = null,
    Object? maxParticipants = null,
    Object? isParticipate = null,
    Object? status = null,
    Object? createdAt = null,
    Object? user = null,
  }) {
    return _then(_value.copyWith(
      companionId: null == companionId
          ? _value.companionId
          : companionId // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      tags: null == tags
          ? _value.tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<TagDto>,
      currentParticipants: null == currentParticipants
          ? _value.currentParticipants
          : currentParticipants // ignore: cast_nullable_to_non_nullable
              as int,
      maxParticipants: null == maxParticipants
          ? _value.maxParticipants
          : maxParticipants // ignore: cast_nullable_to_non_nullable
              as int,
      isParticipate: null == isParticipate
          ? _value.isParticipate
          : isParticipate // ignore: cast_nullable_to_non_nullable
              as bool,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserSummaryDto,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $UserSummaryDtoCopyWith<$Res> get user {
    return $UserSummaryDtoCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CompanionDetailDtoImplCopyWith<$Res>
    implements $CompanionDetailDtoCopyWith<$Res> {
  factory _$$CompanionDetailDtoImplCopyWith(_$CompanionDetailDtoImpl value,
          $Res Function(_$CompanionDetailDtoImpl) then) =
      __$$CompanionDetailDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int companionId,
      String title,
      String content,
      List<TagDto> tags,
      int currentParticipants,
      int maxParticipants,
      bool isParticipate,
      String status,
      DateTime createdAt,
      UserSummaryDto user});

  @override
  $UserSummaryDtoCopyWith<$Res> get user;
}

/// @nodoc
class __$$CompanionDetailDtoImplCopyWithImpl<$Res>
    extends _$CompanionDetailDtoCopyWithImpl<$Res, _$CompanionDetailDtoImpl>
    implements _$$CompanionDetailDtoImplCopyWith<$Res> {
  __$$CompanionDetailDtoImplCopyWithImpl(_$CompanionDetailDtoImpl _value,
      $Res Function(_$CompanionDetailDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? companionId = null,
    Object? title = null,
    Object? content = null,
    Object? tags = null,
    Object? currentParticipants = null,
    Object? maxParticipants = null,
    Object? isParticipate = null,
    Object? status = null,
    Object? createdAt = null,
    Object? user = null,
  }) {
    return _then(_$CompanionDetailDtoImpl(
      companionId: null == companionId
          ? _value.companionId
          : companionId // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      content: null == content
          ? _value.content
          : content // ignore: cast_nullable_to_non_nullable
              as String,
      tags: null == tags
          ? _value._tags
          : tags // ignore: cast_nullable_to_non_nullable
              as List<TagDto>,
      currentParticipants: null == currentParticipants
          ? _value.currentParticipants
          : currentParticipants // ignore: cast_nullable_to_non_nullable
              as int,
      maxParticipants: null == maxParticipants
          ? _value.maxParticipants
          : maxParticipants // ignore: cast_nullable_to_non_nullable
              as int,
      isParticipate: null == isParticipate
          ? _value.isParticipate
          : isParticipate // ignore: cast_nullable_to_non_nullable
              as bool,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserSummaryDto,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CompanionDetailDtoImpl implements _CompanionDetailDto {
  const _$CompanionDetailDtoImpl(
      {required this.companionId,
      required this.title,
      required this.content,
      required final List<TagDto> tags,
      required this.currentParticipants,
      required this.maxParticipants,
      required this.isParticipate,
      required this.status,
      required this.createdAt,
      required this.user})
      : _tags = tags;

  factory _$CompanionDetailDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CompanionDetailDtoImplFromJson(json);

  @override
  final int companionId;
  @override
  final String title;
  @override
  final String content;
  final List<TagDto> _tags;
  @override
  List<TagDto> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  final int currentParticipants;
  @override
  final int maxParticipants;
  @override
  final bool isParticipate;
  @override
  final String status;
// "OPEN", "CLOSED", "FULL"
  @override
  final DateTime createdAt;
// 작성 일시
  @override
  final UserSummaryDto user;

  @override
  String toString() {
    return 'CompanionDetailDto(companionId: $companionId, title: $title, content: $content, tags: $tags, currentParticipants: $currentParticipants, maxParticipants: $maxParticipants, isParticipate: $isParticipate, status: $status, createdAt: $createdAt, user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CompanionDetailDtoImpl &&
            (identical(other.companionId, companionId) ||
                other.companionId == companionId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.content, content) || other.content == content) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.currentParticipants, currentParticipants) ||
                other.currentParticipants == currentParticipants) &&
            (identical(other.maxParticipants, maxParticipants) ||
                other.maxParticipants == maxParticipants) &&
            (identical(other.isParticipate, isParticipate) ||
                other.isParticipate == isParticipate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.user, user) || other.user == user));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      companionId,
      title,
      content,
      const DeepCollectionEquality().hash(_tags),
      currentParticipants,
      maxParticipants,
      isParticipate,
      status,
      createdAt,
      user);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CompanionDetailDtoImplCopyWith<_$CompanionDetailDtoImpl> get copyWith =>
      __$$CompanionDetailDtoImplCopyWithImpl<_$CompanionDetailDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CompanionDetailDtoImplToJson(
      this,
    );
  }
}

abstract class _CompanionDetailDto implements CompanionDetailDto {
  const factory _CompanionDetailDto(
      {required final int companionId,
      required final String title,
      required final String content,
      required final List<TagDto> tags,
      required final int currentParticipants,
      required final int maxParticipants,
      required final bool isParticipate,
      required final String status,
      required final DateTime createdAt,
      required final UserSummaryDto user}) = _$CompanionDetailDtoImpl;

  factory _CompanionDetailDto.fromJson(Map<String, dynamic> json) =
      _$CompanionDetailDtoImpl.fromJson;

  @override
  int get companionId;
  @override
  String get title;
  @override
  String get content;
  @override
  List<TagDto> get tags;
  @override
  int get currentParticipants;
  @override
  int get maxParticipants;
  @override
  bool get isParticipate;
  @override
  String get status;
  @override // "OPEN", "CLOSED", "FULL"
  DateTime get createdAt;
  @override // 작성 일시
  UserSummaryDto get user;
  @override
  @JsonKey(ignore: true)
  _$$CompanionDetailDtoImplCopyWith<_$CompanionDetailDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
