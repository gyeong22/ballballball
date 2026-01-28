// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'application_list_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ApplicationListResponseDto _$ApplicationListResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _ApplicationListResponseDto.fromJson(json);
}

/// @nodoc
mixin _$ApplicationListResponseDto {
  bool get success => throw _privateConstructorUsedError;
  String? get code => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  ApplicationListDataDto get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ApplicationListResponseDtoCopyWith<ApplicationListResponseDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApplicationListResponseDtoCopyWith<$Res> {
  factory $ApplicationListResponseDtoCopyWith(ApplicationListResponseDto value,
          $Res Function(ApplicationListResponseDto) then) =
      _$ApplicationListResponseDtoCopyWithImpl<$Res,
          ApplicationListResponseDto>;
  @useResult
  $Res call(
      {bool success,
      String? code,
      String? message,
      ApplicationListDataDto data});

  $ApplicationListDataDtoCopyWith<$Res> get data;
}

/// @nodoc
class _$ApplicationListResponseDtoCopyWithImpl<$Res,
        $Val extends ApplicationListResponseDto>
    implements $ApplicationListResponseDtoCopyWith<$Res> {
  _$ApplicationListResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? code = freezed,
    Object? message = freezed,
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as ApplicationListDataDto,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ApplicationListDataDtoCopyWith<$Res> get data {
    return $ApplicationListDataDtoCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ApplicationListResponseDtoImplCopyWith<$Res>
    implements $ApplicationListResponseDtoCopyWith<$Res> {
  factory _$$ApplicationListResponseDtoImplCopyWith(
          _$ApplicationListResponseDtoImpl value,
          $Res Function(_$ApplicationListResponseDtoImpl) then) =
      __$$ApplicationListResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool success,
      String? code,
      String? message,
      ApplicationListDataDto data});

  @override
  $ApplicationListDataDtoCopyWith<$Res> get data;
}

/// @nodoc
class __$$ApplicationListResponseDtoImplCopyWithImpl<$Res>
    extends _$ApplicationListResponseDtoCopyWithImpl<$Res,
        _$ApplicationListResponseDtoImpl>
    implements _$$ApplicationListResponseDtoImplCopyWith<$Res> {
  __$$ApplicationListResponseDtoImplCopyWithImpl(
      _$ApplicationListResponseDtoImpl _value,
      $Res Function(_$ApplicationListResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? code = freezed,
    Object? message = freezed,
    Object? data = null,
  }) {
    return _then(_$ApplicationListResponseDtoImpl(
      success: null == success
          ? _value.success
          : success // ignore: cast_nullable_to_non_nullable
              as bool,
      code: freezed == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as ApplicationListDataDto,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ApplicationListResponseDtoImpl implements _ApplicationListResponseDto {
  const _$ApplicationListResponseDtoImpl(
      {required this.success, this.code, this.message, required this.data});

  factory _$ApplicationListResponseDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ApplicationListResponseDtoImplFromJson(json);

  @override
  final bool success;
  @override
  final String? code;
  @override
  final String? message;
  @override
  final ApplicationListDataDto data;

  @override
  String toString() {
    return 'ApplicationListResponseDto(success: $success, code: $code, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplicationListResponseDtoImpl &&
            (identical(other.success, success) || other.success == success) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, success, code, message, data);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplicationListResponseDtoImplCopyWith<_$ApplicationListResponseDtoImpl>
      get copyWith => __$$ApplicationListResponseDtoImplCopyWithImpl<
          _$ApplicationListResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApplicationListResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _ApplicationListResponseDto
    implements ApplicationListResponseDto {
  const factory _ApplicationListResponseDto(
          {required final bool success,
          final String? code,
          final String? message,
          required final ApplicationListDataDto data}) =
      _$ApplicationListResponseDtoImpl;

  factory _ApplicationListResponseDto.fromJson(Map<String, dynamic> json) =
      _$ApplicationListResponseDtoImpl.fromJson;

  @override
  bool get success;
  @override
  String? get code;
  @override
  String? get message;
  @override
  ApplicationListDataDto get data;
  @override
  @JsonKey(ignore: true)
  _$$ApplicationListResponseDtoImplCopyWith<_$ApplicationListResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ApplicationListDataDto _$ApplicationListDataDtoFromJson(
    Map<String, dynamic> json) {
  return _ApplicationListDataDto.fromJson(json);
}

/// @nodoc
mixin _$ApplicationListDataDto {
  List<ApplicationListItemDto> get applications =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ApplicationListDataDtoCopyWith<ApplicationListDataDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApplicationListDataDtoCopyWith<$Res> {
  factory $ApplicationListDataDtoCopyWith(ApplicationListDataDto value,
          $Res Function(ApplicationListDataDto) then) =
      _$ApplicationListDataDtoCopyWithImpl<$Res, ApplicationListDataDto>;
  @useResult
  $Res call({List<ApplicationListItemDto> applications});
}

/// @nodoc
class _$ApplicationListDataDtoCopyWithImpl<$Res,
        $Val extends ApplicationListDataDto>
    implements $ApplicationListDataDtoCopyWith<$Res> {
  _$ApplicationListDataDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applications = null,
  }) {
    return _then(_value.copyWith(
      applications: null == applications
          ? _value.applications
          : applications // ignore: cast_nullable_to_non_nullable
              as List<ApplicationListItemDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ApplicationListDataDtoImplCopyWith<$Res>
    implements $ApplicationListDataDtoCopyWith<$Res> {
  factory _$$ApplicationListDataDtoImplCopyWith(
          _$ApplicationListDataDtoImpl value,
          $Res Function(_$ApplicationListDataDtoImpl) then) =
      __$$ApplicationListDataDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<ApplicationListItemDto> applications});
}

/// @nodoc
class __$$ApplicationListDataDtoImplCopyWithImpl<$Res>
    extends _$ApplicationListDataDtoCopyWithImpl<$Res,
        _$ApplicationListDataDtoImpl>
    implements _$$ApplicationListDataDtoImplCopyWith<$Res> {
  __$$ApplicationListDataDtoImplCopyWithImpl(
      _$ApplicationListDataDtoImpl _value,
      $Res Function(_$ApplicationListDataDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applications = null,
  }) {
    return _then(_$ApplicationListDataDtoImpl(
      applications: null == applications
          ? _value._applications
          : applications // ignore: cast_nullable_to_non_nullable
              as List<ApplicationListItemDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ApplicationListDataDtoImpl implements _ApplicationListDataDto {
  const _$ApplicationListDataDtoImpl(
      {required final List<ApplicationListItemDto> applications})
      : _applications = applications;

  factory _$ApplicationListDataDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApplicationListDataDtoImplFromJson(json);

  final List<ApplicationListItemDto> _applications;
  @override
  List<ApplicationListItemDto> get applications {
    if (_applications is EqualUnmodifiableListView) return _applications;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_applications);
  }

  @override
  String toString() {
    return 'ApplicationListDataDto(applications: $applications)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplicationListDataDtoImpl &&
            const DeepCollectionEquality()
                .equals(other._applications, _applications));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_applications));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplicationListDataDtoImplCopyWith<_$ApplicationListDataDtoImpl>
      get copyWith => __$$ApplicationListDataDtoImplCopyWithImpl<
          _$ApplicationListDataDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApplicationListDataDtoImplToJson(
      this,
    );
  }
}

abstract class _ApplicationListDataDto implements ApplicationListDataDto {
  const factory _ApplicationListDataDto(
          {required final List<ApplicationListItemDto> applications}) =
      _$ApplicationListDataDtoImpl;

  factory _ApplicationListDataDto.fromJson(Map<String, dynamic> json) =
      _$ApplicationListDataDtoImpl.fromJson;

  @override
  List<ApplicationListItemDto> get applications;
  @override
  @JsonKey(ignore: true)
  _$$ApplicationListDataDtoImplCopyWith<_$ApplicationListDataDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ApplicationListItemDto _$ApplicationListItemDtoFromJson(
    Map<String, dynamic> json) {
  return _ApplicationListItemDto.fromJson(json);
}

/// @nodoc
mixin _$ApplicationListItemDto {
  int get applicationId => throw _privateConstructorUsedError;
  ApplicantUserSimpleDto get applicantUser =>
      throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ApplicationListItemDtoCopyWith<ApplicationListItemDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApplicationListItemDtoCopyWith<$Res> {
  factory $ApplicationListItemDtoCopyWith(ApplicationListItemDto value,
          $Res Function(ApplicationListItemDto) then) =
      _$ApplicationListItemDtoCopyWithImpl<$Res, ApplicationListItemDto>;
  @useResult
  $Res call(
      {int applicationId,
      ApplicantUserSimpleDto applicantUser,
      DateTime createdAt});

  $ApplicantUserSimpleDtoCopyWith<$Res> get applicantUser;
}

/// @nodoc
class _$ApplicationListItemDtoCopyWithImpl<$Res,
        $Val extends ApplicationListItemDto>
    implements $ApplicationListItemDtoCopyWith<$Res> {
  _$ApplicationListItemDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applicationId = null,
    Object? applicantUser = null,
    Object? createdAt = null,
  }) {
    return _then(_value.copyWith(
      applicationId: null == applicationId
          ? _value.applicationId
          : applicationId // ignore: cast_nullable_to_non_nullable
              as int,
      applicantUser: null == applicantUser
          ? _value.applicantUser
          : applicantUser // ignore: cast_nullable_to_non_nullable
              as ApplicantUserSimpleDto,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ApplicantUserSimpleDtoCopyWith<$Res> get applicantUser {
    return $ApplicantUserSimpleDtoCopyWith<$Res>(_value.applicantUser, (value) {
      return _then(_value.copyWith(applicantUser: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ApplicationListItemDtoImplCopyWith<$Res>
    implements $ApplicationListItemDtoCopyWith<$Res> {
  factory _$$ApplicationListItemDtoImplCopyWith(
          _$ApplicationListItemDtoImpl value,
          $Res Function(_$ApplicationListItemDtoImpl) then) =
      __$$ApplicationListItemDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int applicationId,
      ApplicantUserSimpleDto applicantUser,
      DateTime createdAt});

  @override
  $ApplicantUserSimpleDtoCopyWith<$Res> get applicantUser;
}

/// @nodoc
class __$$ApplicationListItemDtoImplCopyWithImpl<$Res>
    extends _$ApplicationListItemDtoCopyWithImpl<$Res,
        _$ApplicationListItemDtoImpl>
    implements _$$ApplicationListItemDtoImplCopyWith<$Res> {
  __$$ApplicationListItemDtoImplCopyWithImpl(
      _$ApplicationListItemDtoImpl _value,
      $Res Function(_$ApplicationListItemDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applicationId = null,
    Object? applicantUser = null,
    Object? createdAt = null,
  }) {
    return _then(_$ApplicationListItemDtoImpl(
      applicationId: null == applicationId
          ? _value.applicationId
          : applicationId // ignore: cast_nullable_to_non_nullable
              as int,
      applicantUser: null == applicantUser
          ? _value.applicantUser
          : applicantUser // ignore: cast_nullable_to_non_nullable
              as ApplicantUserSimpleDto,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ApplicationListItemDtoImpl implements _ApplicationListItemDto {
  const _$ApplicationListItemDtoImpl(
      {required this.applicationId,
      required this.applicantUser,
      required this.createdAt});

  factory _$ApplicationListItemDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApplicationListItemDtoImplFromJson(json);

  @override
  final int applicationId;
  @override
  final ApplicantUserSimpleDto applicantUser;
  @override
  final DateTime createdAt;

  @override
  String toString() {
    return 'ApplicationListItemDto(applicationId: $applicationId, applicantUser: $applicantUser, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplicationListItemDtoImpl &&
            (identical(other.applicationId, applicationId) ||
                other.applicationId == applicationId) &&
            (identical(other.applicantUser, applicantUser) ||
                other.applicantUser == applicantUser) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, applicationId, applicantUser, createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplicationListItemDtoImplCopyWith<_$ApplicationListItemDtoImpl>
      get copyWith => __$$ApplicationListItemDtoImplCopyWithImpl<
          _$ApplicationListItemDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApplicationListItemDtoImplToJson(
      this,
    );
  }
}

abstract class _ApplicationListItemDto implements ApplicationListItemDto {
  const factory _ApplicationListItemDto(
      {required final int applicationId,
      required final ApplicantUserSimpleDto applicantUser,
      required final DateTime createdAt}) = _$ApplicationListItemDtoImpl;

  factory _ApplicationListItemDto.fromJson(Map<String, dynamic> json) =
      _$ApplicationListItemDtoImpl.fromJson;

  @override
  int get applicationId;
  @override
  ApplicantUserSimpleDto get applicantUser;
  @override
  DateTime get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$ApplicationListItemDtoImplCopyWith<_$ApplicationListItemDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ApplicantUserSimpleDto _$ApplicantUserSimpleDtoFromJson(
    Map<String, dynamic> json) {
  return _ApplicantUserSimpleDto.fromJson(json);
}

/// @nodoc
mixin _$ApplicantUserSimpleDto {
  int get userId => throw _privateConstructorUsedError;
  String get nickname => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ApplicantUserSimpleDtoCopyWith<ApplicantUserSimpleDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApplicantUserSimpleDtoCopyWith<$Res> {
  factory $ApplicantUserSimpleDtoCopyWith(ApplicantUserSimpleDto value,
          $Res Function(ApplicantUserSimpleDto) then) =
      _$ApplicantUserSimpleDtoCopyWithImpl<$Res, ApplicantUserSimpleDto>;
  @useResult
  $Res call({int userId, String nickname});
}

/// @nodoc
class _$ApplicantUserSimpleDtoCopyWithImpl<$Res,
        $Val extends ApplicantUserSimpleDto>
    implements $ApplicantUserSimpleDtoCopyWith<$Res> {
  _$ApplicantUserSimpleDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? nickname = null,
  }) {
    return _then(_value.copyWith(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      nickname: null == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ApplicantUserSimpleDtoImplCopyWith<$Res>
    implements $ApplicantUserSimpleDtoCopyWith<$Res> {
  factory _$$ApplicantUserSimpleDtoImplCopyWith(
          _$ApplicantUserSimpleDtoImpl value,
          $Res Function(_$ApplicantUserSimpleDtoImpl) then) =
      __$$ApplicantUserSimpleDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int userId, String nickname});
}

/// @nodoc
class __$$ApplicantUserSimpleDtoImplCopyWithImpl<$Res>
    extends _$ApplicantUserSimpleDtoCopyWithImpl<$Res,
        _$ApplicantUserSimpleDtoImpl>
    implements _$$ApplicantUserSimpleDtoImplCopyWith<$Res> {
  __$$ApplicantUserSimpleDtoImplCopyWithImpl(
      _$ApplicantUserSimpleDtoImpl _value,
      $Res Function(_$ApplicantUserSimpleDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? nickname = null,
  }) {
    return _then(_$ApplicantUserSimpleDtoImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      nickname: null == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ApplicantUserSimpleDtoImpl implements _ApplicantUserSimpleDto {
  const _$ApplicantUserSimpleDtoImpl(
      {required this.userId, required this.nickname});

  factory _$ApplicantUserSimpleDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApplicantUserSimpleDtoImplFromJson(json);

  @override
  final int userId;
  @override
  final String nickname;

  @override
  String toString() {
    return 'ApplicantUserSimpleDto(userId: $userId, nickname: $nickname)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplicantUserSimpleDtoImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, userId, nickname);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplicantUserSimpleDtoImplCopyWith<_$ApplicantUserSimpleDtoImpl>
      get copyWith => __$$ApplicantUserSimpleDtoImplCopyWithImpl<
          _$ApplicantUserSimpleDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApplicantUserSimpleDtoImplToJson(
      this,
    );
  }
}

abstract class _ApplicantUserSimpleDto implements ApplicantUserSimpleDto {
  const factory _ApplicantUserSimpleDto(
      {required final int userId,
      required final String nickname}) = _$ApplicantUserSimpleDtoImpl;

  factory _ApplicantUserSimpleDto.fromJson(Map<String, dynamic> json) =
      _$ApplicantUserSimpleDtoImpl.fromJson;

  @override
  int get userId;
  @override
  String get nickname;
  @override
  @JsonKey(ignore: true)
  _$$ApplicantUserSimpleDtoImplCopyWith<_$ApplicantUserSimpleDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
