// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'application_detail_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ApplicationDetailResponseDtoImpl _$$ApplicationDetailResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ApplicationDetailResponseDtoImpl(
      success: json['success'] as bool,
      code: json['code'] as String?,
      message: json['message'] as String?,
      data: ApplicationDetailDto.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ApplicationDetailResponseDtoImplToJson(
        _$ApplicationDetailResponseDtoImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'code': instance.code,
      'message': instance.message,
      'data': instance.data,
    };

_$ApplicationDetailDtoImpl _$$ApplicationDetailDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ApplicationDetailDtoImpl(
      applicationId: (json['applicationId'] as num).toInt(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      message: json['message'] as String,
      companion: CompanionSimpleDto.fromJson(
          json['companion'] as Map<String, dynamic>),
      applicantUser: ApplicantUserDetailDto.fromJson(
          json['applicantUser'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ApplicationDetailDtoImplToJson(
        _$ApplicationDetailDtoImpl instance) =>
    <String, dynamic>{
      'applicationId': instance.applicationId,
      'createdAt': instance.createdAt.toIso8601String(),
      'message': instance.message,
      'companion': instance.companion,
      'applicantUser': instance.applicantUser,
    };

_$CompanionSimpleDtoImpl _$$CompanionSimpleDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CompanionSimpleDtoImpl(
      companionId: (json['companionId'] as num).toInt(),
      title: json['title'] as String,
    );

Map<String, dynamic> _$$CompanionSimpleDtoImplToJson(
        _$CompanionSimpleDtoImpl instance) =>
    <String, dynamic>{
      'companionId': instance.companionId,
      'title': instance.title,
    };

_$ApplicantUserDetailDtoImpl _$$ApplicantUserDetailDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ApplicantUserDetailDtoImpl(
      userId: (json['userId'] as num).toInt(),
      nickname: json['nickname'] as String?,
      age: json['ageRange'] as String?,
      gender: json['gender'] as String?,
      profileImage: json['profileImg'] as String?,
    );

Map<String, dynamic> _$$ApplicantUserDetailDtoImplToJson(
        _$ApplicantUserDetailDtoImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'nickname': instance.nickname,
      'ageRange': instance.age,
      'gender': instance.gender,
      'profileImg': instance.profileImage,
    };
