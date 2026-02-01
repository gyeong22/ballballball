// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'companion_list_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CompanionDto _$CompanionDtoFromJson(Map<String, dynamic> json) {
  return _CompanionDto.fromJson(json);
}

/// @nodoc
mixin _$CompanionDto {
  int get companionId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get content => throw _privateConstructorUsedError;
  List<TagDto> get tags => throw _privateConstructorUsedError;
  int get currentParticipants => throw _privateConstructorUsedError;
  int get maxParticipants => throw _privateConstructorUsedError;
  @JsonKey(name: 'participate', defaultValue: false)
  bool get isParticipate => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  UserSummaryDto get user => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CompanionDtoCopyWith<CompanionDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompanionDtoCopyWith<$Res> {
  factory $CompanionDtoCopyWith(
          CompanionDto value, $Res Function(CompanionDto) then) =
      _$CompanionDtoCopyWithImpl<$Res, CompanionDto>;
  @useResult
  $Res call(
      {int companionId,
      String title,
      String content,
      List<TagDto> tags,
      int currentParticipants,
      int maxParticipants,
      @JsonKey(name: 'participate', defaultValue: false) bool isParticipate,
      String status,
      DateTime? createdAt,
      UserSummaryDto user});

  $UserSummaryDtoCopyWith<$Res> get user;
}

/// @nodoc
class _$CompanionDtoCopyWithImpl<$Res, $Val extends CompanionDto>
    implements $CompanionDtoCopyWith<$Res> {
  _$CompanionDtoCopyWithImpl(this._value, this._then);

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
    Object? createdAt = freezed,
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
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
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
abstract class _$$CompanionDtoImplCopyWith<$Res>
    implements $CompanionDtoCopyWith<$Res> {
  factory _$$CompanionDtoImplCopyWith(
          _$CompanionDtoImpl value, $Res Function(_$CompanionDtoImpl) then) =
      __$$CompanionDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int companionId,
      String title,
      String content,
      List<TagDto> tags,
      int currentParticipants,
      int maxParticipants,
      @JsonKey(name: 'participate', defaultValue: false) bool isParticipate,
      String status,
      DateTime? createdAt,
      UserSummaryDto user});

  @override
  $UserSummaryDtoCopyWith<$Res> get user;
}

/// @nodoc
class __$$CompanionDtoImplCopyWithImpl<$Res>
    extends _$CompanionDtoCopyWithImpl<$Res, _$CompanionDtoImpl>
    implements _$$CompanionDtoImplCopyWith<$Res> {
  __$$CompanionDtoImplCopyWithImpl(
      _$CompanionDtoImpl _value, $Res Function(_$CompanionDtoImpl) _then)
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
    Object? createdAt = freezed,
    Object? user = null,
  }) {
    return _then(_$CompanionDtoImpl(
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
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserSummaryDto,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CompanionDtoImpl implements _CompanionDto {
  const _$CompanionDtoImpl(
      {required this.companionId,
      required this.title,
      required this.content,
      required final List<TagDto> tags,
      required this.currentParticipants,
      required this.maxParticipants,
      @JsonKey(name: 'participate', defaultValue: false)
      required this.isParticipate,
      required this.status,
      this.createdAt,
      required this.user})
      : _tags = tags;

  factory _$CompanionDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CompanionDtoImplFromJson(json);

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
  @JsonKey(name: 'participate', defaultValue: false)
  final bool isParticipate;
  @override
  final String status;
  @override
  final DateTime? createdAt;
  @override
  final UserSummaryDto user;

  @override
  String toString() {
    return 'CompanionDto(companionId: $companionId, title: $title, content: $content, tags: $tags, currentParticipants: $currentParticipants, maxParticipants: $maxParticipants, isParticipate: $isParticipate, status: $status, createdAt: $createdAt, user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CompanionDtoImpl &&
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
  _$$CompanionDtoImplCopyWith<_$CompanionDtoImpl> get copyWith =>
      __$$CompanionDtoImplCopyWithImpl<_$CompanionDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CompanionDtoImplToJson(
      this,
    );
  }
}

abstract class _CompanionDto implements CompanionDto {
  const factory _CompanionDto(
      {required final int companionId,
      required final String title,
      required final String content,
      required final List<TagDto> tags,
      required final int currentParticipants,
      required final int maxParticipants,
      @JsonKey(name: 'participate', defaultValue: false)
      required final bool isParticipate,
      required final String status,
      final DateTime? createdAt,
      required final UserSummaryDto user}) = _$CompanionDtoImpl;

  factory _CompanionDto.fromJson(Map<String, dynamic> json) =
      _$CompanionDtoImpl.fromJson;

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
  @JsonKey(name: 'participate', defaultValue: false)
  bool get isParticipate;
  @override
  String get status;
  @override
  DateTime? get createdAt;
  @override
  UserSummaryDto get user;
  @override
  @JsonKey(ignore: true)
  _$$CompanionDtoImplCopyWith<_$CompanionDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
