// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'application_detail_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ApplicationDetailResponseDto _$ApplicationDetailResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _ApplicationDetailResponseDto.fromJson(json);
}

/// @nodoc
mixin _$ApplicationDetailResponseDto {
  bool get success => throw _privateConstructorUsedError;
  String? get code => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  ApplicationDetailDto get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ApplicationDetailResponseDtoCopyWith<ApplicationDetailResponseDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApplicationDetailResponseDtoCopyWith<$Res> {
  factory $ApplicationDetailResponseDtoCopyWith(
          ApplicationDetailResponseDto value,
          $Res Function(ApplicationDetailResponseDto) then) =
      _$ApplicationDetailResponseDtoCopyWithImpl<$Res,
          ApplicationDetailResponseDto>;
  @useResult
  $Res call(
      {bool success, String? code, String? message, ApplicationDetailDto data});

  $ApplicationDetailDtoCopyWith<$Res> get data;
}

/// @nodoc
class _$ApplicationDetailResponseDtoCopyWithImpl<$Res,
        $Val extends ApplicationDetailResponseDto>
    implements $ApplicationDetailResponseDtoCopyWith<$Res> {
  _$ApplicationDetailResponseDtoCopyWithImpl(this._value, this._then);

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
              as ApplicationDetailDto,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ApplicationDetailDtoCopyWith<$Res> get data {
    return $ApplicationDetailDtoCopyWith<$Res>(_value.data, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ApplicationDetailResponseDtoImplCopyWith<$Res>
    implements $ApplicationDetailResponseDtoCopyWith<$Res> {
  factory _$$ApplicationDetailResponseDtoImplCopyWith(
          _$ApplicationDetailResponseDtoImpl value,
          $Res Function(_$ApplicationDetailResponseDtoImpl) then) =
      __$$ApplicationDetailResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool success, String? code, String? message, ApplicationDetailDto data});

  @override
  $ApplicationDetailDtoCopyWith<$Res> get data;
}

/// @nodoc
class __$$ApplicationDetailResponseDtoImplCopyWithImpl<$Res>
    extends _$ApplicationDetailResponseDtoCopyWithImpl<$Res,
        _$ApplicationDetailResponseDtoImpl>
    implements _$$ApplicationDetailResponseDtoImplCopyWith<$Res> {
  __$$ApplicationDetailResponseDtoImplCopyWithImpl(
      _$ApplicationDetailResponseDtoImpl _value,
      $Res Function(_$ApplicationDetailResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? success = null,
    Object? code = freezed,
    Object? message = freezed,
    Object? data = null,
  }) {
    return _then(_$ApplicationDetailResponseDtoImpl(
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
              as ApplicationDetailDto,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ApplicationDetailResponseDtoImpl
    implements _ApplicationDetailResponseDto {
  const _$ApplicationDetailResponseDtoImpl(
      {required this.success, this.code, this.message, required this.data});

  factory _$ApplicationDetailResponseDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$ApplicationDetailResponseDtoImplFromJson(json);

  @override
  final bool success;
  @override
  final String? code;
  @override
  final String? message;
  @override
  final ApplicationDetailDto data;

  @override
  String toString() {
    return 'ApplicationDetailResponseDto(success: $success, code: $code, message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplicationDetailResponseDtoImpl &&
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
  _$$ApplicationDetailResponseDtoImplCopyWith<
          _$ApplicationDetailResponseDtoImpl>
      get copyWith => __$$ApplicationDetailResponseDtoImplCopyWithImpl<
          _$ApplicationDetailResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApplicationDetailResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _ApplicationDetailResponseDto
    implements ApplicationDetailResponseDto {
  const factory _ApplicationDetailResponseDto(
          {required final bool success,
          final String? code,
          final String? message,
          required final ApplicationDetailDto data}) =
      _$ApplicationDetailResponseDtoImpl;

  factory _ApplicationDetailResponseDto.fromJson(Map<String, dynamic> json) =
      _$ApplicationDetailResponseDtoImpl.fromJson;

  @override
  bool get success;
  @override
  String? get code;
  @override
  String? get message;
  @override
  ApplicationDetailDto get data;
  @override
  @JsonKey(ignore: true)
  _$$ApplicationDetailResponseDtoImplCopyWith<
          _$ApplicationDetailResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

ApplicationDetailDto _$ApplicationDetailDtoFromJson(Map<String, dynamic> json) {
  return _ApplicationDetailDto.fromJson(json);
}

/// @nodoc
mixin _$ApplicationDetailDto {
  int get applicationId => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  CompanionSimpleDto get companion => throw _privateConstructorUsedError;
  ApplicantUserDetailDto get applicantUser =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ApplicationDetailDtoCopyWith<ApplicationDetailDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApplicationDetailDtoCopyWith<$Res> {
  factory $ApplicationDetailDtoCopyWith(ApplicationDetailDto value,
          $Res Function(ApplicationDetailDto) then) =
      _$ApplicationDetailDtoCopyWithImpl<$Res, ApplicationDetailDto>;
  @useResult
  $Res call(
      {int applicationId,
      DateTime createdAt,
      String message,
      CompanionSimpleDto companion,
      ApplicantUserDetailDto applicantUser});

  $CompanionSimpleDtoCopyWith<$Res> get companion;
  $ApplicantUserDetailDtoCopyWith<$Res> get applicantUser;
}

/// @nodoc
class _$ApplicationDetailDtoCopyWithImpl<$Res,
        $Val extends ApplicationDetailDto>
    implements $ApplicationDetailDtoCopyWith<$Res> {
  _$ApplicationDetailDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applicationId = null,
    Object? createdAt = null,
    Object? message = null,
    Object? companion = null,
    Object? applicantUser = null,
  }) {
    return _then(_value.copyWith(
      applicationId: null == applicationId
          ? _value.applicationId
          : applicationId // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      companion: null == companion
          ? _value.companion
          : companion // ignore: cast_nullable_to_non_nullable
              as CompanionSimpleDto,
      applicantUser: null == applicantUser
          ? _value.applicantUser
          : applicantUser // ignore: cast_nullable_to_non_nullable
              as ApplicantUserDetailDto,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $CompanionSimpleDtoCopyWith<$Res> get companion {
    return $CompanionSimpleDtoCopyWith<$Res>(_value.companion, (value) {
      return _then(_value.copyWith(companion: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $ApplicantUserDetailDtoCopyWith<$Res> get applicantUser {
    return $ApplicantUserDetailDtoCopyWith<$Res>(_value.applicantUser, (value) {
      return _then(_value.copyWith(applicantUser: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ApplicationDetailDtoImplCopyWith<$Res>
    implements $ApplicationDetailDtoCopyWith<$Res> {
  factory _$$ApplicationDetailDtoImplCopyWith(_$ApplicationDetailDtoImpl value,
          $Res Function(_$ApplicationDetailDtoImpl) then) =
      __$$ApplicationDetailDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int applicationId,
      DateTime createdAt,
      String message,
      CompanionSimpleDto companion,
      ApplicantUserDetailDto applicantUser});

  @override
  $CompanionSimpleDtoCopyWith<$Res> get companion;
  @override
  $ApplicantUserDetailDtoCopyWith<$Res> get applicantUser;
}

/// @nodoc
class __$$ApplicationDetailDtoImplCopyWithImpl<$Res>
    extends _$ApplicationDetailDtoCopyWithImpl<$Res, _$ApplicationDetailDtoImpl>
    implements _$$ApplicationDetailDtoImplCopyWith<$Res> {
  __$$ApplicationDetailDtoImplCopyWithImpl(_$ApplicationDetailDtoImpl _value,
      $Res Function(_$ApplicationDetailDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? applicationId = null,
    Object? createdAt = null,
    Object? message = null,
    Object? companion = null,
    Object? applicantUser = null,
  }) {
    return _then(_$ApplicationDetailDtoImpl(
      applicationId: null == applicationId
          ? _value.applicationId
          : applicationId // ignore: cast_nullable_to_non_nullable
              as int,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      companion: null == companion
          ? _value.companion
          : companion // ignore: cast_nullable_to_non_nullable
              as CompanionSimpleDto,
      applicantUser: null == applicantUser
          ? _value.applicantUser
          : applicantUser // ignore: cast_nullable_to_non_nullable
              as ApplicantUserDetailDto,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ApplicationDetailDtoImpl implements _ApplicationDetailDto {
  const _$ApplicationDetailDtoImpl(
      {required this.applicationId,
      required this.createdAt,
      required this.message,
      required this.companion,
      required this.applicantUser});

  factory _$ApplicationDetailDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApplicationDetailDtoImplFromJson(json);

  @override
  final int applicationId;
  @override
  final DateTime createdAt;
  @override
  final String message;
  @override
  final CompanionSimpleDto companion;
  @override
  final ApplicantUserDetailDto applicantUser;

  @override
  String toString() {
    return 'ApplicationDetailDto(applicationId: $applicationId, createdAt: $createdAt, message: $message, companion: $companion, applicantUser: $applicantUser)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplicationDetailDtoImpl &&
            (identical(other.applicationId, applicationId) ||
                other.applicationId == applicationId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.companion, companion) ||
                other.companion == companion) &&
            (identical(other.applicantUser, applicantUser) ||
                other.applicantUser == applicantUser));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, applicationId, createdAt, message, companion, applicantUser);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplicationDetailDtoImplCopyWith<_$ApplicationDetailDtoImpl>
      get copyWith =>
          __$$ApplicationDetailDtoImplCopyWithImpl<_$ApplicationDetailDtoImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApplicationDetailDtoImplToJson(
      this,
    );
  }
}

abstract class _ApplicationDetailDto implements ApplicationDetailDto {
  const factory _ApplicationDetailDto(
          {required final int applicationId,
          required final DateTime createdAt,
          required final String message,
          required final CompanionSimpleDto companion,
          required final ApplicantUserDetailDto applicantUser}) =
      _$ApplicationDetailDtoImpl;

  factory _ApplicationDetailDto.fromJson(Map<String, dynamic> json) =
      _$ApplicationDetailDtoImpl.fromJson;

  @override
  int get applicationId;
  @override
  DateTime get createdAt;
  @override
  String get message;
  @override
  CompanionSimpleDto get companion;
  @override
  ApplicantUserDetailDto get applicantUser;
  @override
  @JsonKey(ignore: true)
  _$$ApplicationDetailDtoImplCopyWith<_$ApplicationDetailDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CompanionSimpleDto _$CompanionSimpleDtoFromJson(Map<String, dynamic> json) {
  return _CompanionSimpleDto.fromJson(json);
}

/// @nodoc
mixin _$CompanionSimpleDto {
  int get companionId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CompanionSimpleDtoCopyWith<CompanionSimpleDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompanionSimpleDtoCopyWith<$Res> {
  factory $CompanionSimpleDtoCopyWith(
          CompanionSimpleDto value, $Res Function(CompanionSimpleDto) then) =
      _$CompanionSimpleDtoCopyWithImpl<$Res, CompanionSimpleDto>;
  @useResult
  $Res call({int companionId, String title});
}

/// @nodoc
class _$CompanionSimpleDtoCopyWithImpl<$Res, $Val extends CompanionSimpleDto>
    implements $CompanionSimpleDtoCopyWith<$Res> {
  _$CompanionSimpleDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? companionId = null,
    Object? title = null,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CompanionSimpleDtoImplCopyWith<$Res>
    implements $CompanionSimpleDtoCopyWith<$Res> {
  factory _$$CompanionSimpleDtoImplCopyWith(_$CompanionSimpleDtoImpl value,
          $Res Function(_$CompanionSimpleDtoImpl) then) =
      __$$CompanionSimpleDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int companionId, String title});
}

/// @nodoc
class __$$CompanionSimpleDtoImplCopyWithImpl<$Res>
    extends _$CompanionSimpleDtoCopyWithImpl<$Res, _$CompanionSimpleDtoImpl>
    implements _$$CompanionSimpleDtoImplCopyWith<$Res> {
  __$$CompanionSimpleDtoImplCopyWithImpl(_$CompanionSimpleDtoImpl _value,
      $Res Function(_$CompanionSimpleDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? companionId = null,
    Object? title = null,
  }) {
    return _then(_$CompanionSimpleDtoImpl(
      companionId: null == companionId
          ? _value.companionId
          : companionId // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CompanionSimpleDtoImpl implements _CompanionSimpleDto {
  const _$CompanionSimpleDtoImpl(
      {required this.companionId, required this.title});

  factory _$CompanionSimpleDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CompanionSimpleDtoImplFromJson(json);

  @override
  final int companionId;
  @override
  final String title;

  @override
  String toString() {
    return 'CompanionSimpleDto(companionId: $companionId, title: $title)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CompanionSimpleDtoImpl &&
            (identical(other.companionId, companionId) ||
                other.companionId == companionId) &&
            (identical(other.title, title) || other.title == title));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, companionId, title);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CompanionSimpleDtoImplCopyWith<_$CompanionSimpleDtoImpl> get copyWith =>
      __$$CompanionSimpleDtoImplCopyWithImpl<_$CompanionSimpleDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CompanionSimpleDtoImplToJson(
      this,
    );
  }
}

abstract class _CompanionSimpleDto implements CompanionSimpleDto {
  const factory _CompanionSimpleDto(
      {required final int companionId,
      required final String title}) = _$CompanionSimpleDtoImpl;

  factory _CompanionSimpleDto.fromJson(Map<String, dynamic> json) =
      _$CompanionSimpleDtoImpl.fromJson;

  @override
  int get companionId;
  @override
  String get title;
  @override
  @JsonKey(ignore: true)
  _$$CompanionSimpleDtoImplCopyWith<_$CompanionSimpleDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ApplicantUserDetailDto _$ApplicantUserDetailDtoFromJson(
    Map<String, dynamic> json) {
  return _ApplicantUserDetailDto.fromJson(json);
}

/// @nodoc
mixin _$ApplicantUserDetailDto {
  int get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'username')
  String get nickname => throw _privateConstructorUsedError;
  @JsonKey(name: 'ageGroup')
  String get age => throw _privateConstructorUsedError;
  String? get gender => throw _privateConstructorUsedError;
  @JsonKey(name: 'profileImg')
  String? get profileImage => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ApplicantUserDetailDtoCopyWith<ApplicantUserDetailDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ApplicantUserDetailDtoCopyWith<$Res> {
  factory $ApplicantUserDetailDtoCopyWith(ApplicantUserDetailDto value,
          $Res Function(ApplicantUserDetailDto) then) =
      _$ApplicantUserDetailDtoCopyWithImpl<$Res, ApplicantUserDetailDto>;
  @useResult
  $Res call(
      {int userId,
      @JsonKey(name: 'username') String nickname,
      @JsonKey(name: 'ageGroup') String age,
      String? gender,
      @JsonKey(name: 'profileImg') String? profileImage});
}

/// @nodoc
class _$ApplicantUserDetailDtoCopyWithImpl<$Res,
        $Val extends ApplicantUserDetailDto>
    implements $ApplicantUserDetailDtoCopyWith<$Res> {
  _$ApplicantUserDetailDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? nickname = null,
    Object? age = null,
    Object? gender = freezed,
    Object? profileImage = freezed,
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
      age: null == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as String,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      profileImage: freezed == profileImage
          ? _value.profileImage
          : profileImage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ApplicantUserDetailDtoImplCopyWith<$Res>
    implements $ApplicantUserDetailDtoCopyWith<$Res> {
  factory _$$ApplicantUserDetailDtoImplCopyWith(
          _$ApplicantUserDetailDtoImpl value,
          $Res Function(_$ApplicantUserDetailDtoImpl) then) =
      __$$ApplicantUserDetailDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int userId,
      @JsonKey(name: 'username') String nickname,
      @JsonKey(name: 'ageGroup') String age,
      String? gender,
      @JsonKey(name: 'profileImg') String? profileImage});
}

/// @nodoc
class __$$ApplicantUserDetailDtoImplCopyWithImpl<$Res>
    extends _$ApplicantUserDetailDtoCopyWithImpl<$Res,
        _$ApplicantUserDetailDtoImpl>
    implements _$$ApplicantUserDetailDtoImplCopyWith<$Res> {
  __$$ApplicantUserDetailDtoImplCopyWithImpl(
      _$ApplicantUserDetailDtoImpl _value,
      $Res Function(_$ApplicantUserDetailDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = null,
    Object? nickname = null,
    Object? age = null,
    Object? gender = freezed,
    Object? profileImage = freezed,
  }) {
    return _then(_$ApplicantUserDetailDtoImpl(
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      nickname: null == nickname
          ? _value.nickname
          : nickname // ignore: cast_nullable_to_non_nullable
              as String,
      age: null == age
          ? _value.age
          : age // ignore: cast_nullable_to_non_nullable
              as String,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      profileImage: freezed == profileImage
          ? _value.profileImage
          : profileImage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ApplicantUserDetailDtoImpl implements _ApplicantUserDetailDto {
  const _$ApplicantUserDetailDtoImpl(
      {required this.userId,
      @JsonKey(name: 'username') required this.nickname,
      @JsonKey(name: 'ageGroup') required this.age,
      this.gender,
      @JsonKey(name: 'profileImg') this.profileImage});

  factory _$ApplicantUserDetailDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ApplicantUserDetailDtoImplFromJson(json);

  @override
  final int userId;
  @override
  @JsonKey(name: 'username')
  final String nickname;
  @override
  @JsonKey(name: 'ageGroup')
  final String age;
  @override
  final String? gender;
  @override
  @JsonKey(name: 'profileImg')
  final String? profileImage;

  @override
  String toString() {
    return 'ApplicantUserDetailDto(userId: $userId, nickname: $nickname, age: $age, gender: $gender, profileImage: $profileImage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ApplicantUserDetailDtoImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.nickname, nickname) ||
                other.nickname == nickname) &&
            (identical(other.age, age) || other.age == age) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.profileImage, profileImage) ||
                other.profileImage == profileImage));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, userId, nickname, age, gender, profileImage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ApplicantUserDetailDtoImplCopyWith<_$ApplicantUserDetailDtoImpl>
      get copyWith => __$$ApplicantUserDetailDtoImplCopyWithImpl<
          _$ApplicantUserDetailDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ApplicantUserDetailDtoImplToJson(
      this,
    );
  }
}

abstract class _ApplicantUserDetailDto implements ApplicantUserDetailDto {
  const factory _ApplicantUserDetailDto(
          {required final int userId,
          @JsonKey(name: 'username') required final String nickname,
          @JsonKey(name: 'ageGroup') required final String age,
          final String? gender,
          @JsonKey(name: 'profileImg') final String? profileImage}) =
      _$ApplicantUserDetailDtoImpl;

  factory _ApplicantUserDetailDto.fromJson(Map<String, dynamic> json) =
      _$ApplicantUserDetailDtoImpl.fromJson;

  @override
  int get userId;
  @override
  @JsonKey(name: 'username')
  String get nickname;
  @override
  @JsonKey(name: 'ageGroup')
  String get age;
  @override
  String? get gender;
  @override
  @JsonKey(name: 'profileImg')
  String? get profileImage;
  @override
  @JsonKey(ignore: true)
  _$$ApplicantUserDetailDtoImplCopyWith<_$ApplicantUserDetailDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
