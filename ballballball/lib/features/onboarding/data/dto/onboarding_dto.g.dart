// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'onboarding_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OnboardingOptionDtoImpl _$$OnboardingOptionDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$OnboardingOptionDtoImpl(
      optionId: (json['optionId'] as num).toInt(),
      label: json['label'] as String,
      valueCode: json['valueCode'] as String,
    );

Map<String, dynamic> _$$OnboardingOptionDtoImplToJson(
        _$OnboardingOptionDtoImpl instance) =>
    <String, dynamic>{
      'optionId': instance.optionId,
      'label': instance.label,
      'valueCode': instance.valueCode,
    };

_$OnboardingQuestionDtoImpl _$$OnboardingQuestionDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$OnboardingQuestionDtoImpl(
      questionId: (json['questionId'] as num).toInt(),
      code: json['code'] as String,
      title: json['title'] as String,
      answerType: json['answerType'] as String,
      maxSelect: (json['maxSelect'] as num).toInt(),
      options: (json['options'] as List<dynamic>)
          .map((e) => OnboardingOptionDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$OnboardingQuestionDtoImplToJson(
        _$OnboardingQuestionDtoImpl instance) =>
    <String, dynamic>{
      'questionId': instance.questionId,
      'code': instance.code,
      'title': instance.title,
      'answerType': instance.answerType,
      'maxSelect': instance.maxSelect,
      'options': instance.options,
    };

_$OnboardingQuestionsResponseDtoImpl
    _$$OnboardingQuestionsResponseDtoImplFromJson(Map<String, dynamic> json) =>
        _$OnboardingQuestionsResponseDtoImpl(
          questions: (json['questions'] as List<dynamic>)
              .map((e) =>
                  OnboardingQuestionDto.fromJson(e as Map<String, dynamic>))
              .toList(),
        );

Map<String, dynamic> _$$OnboardingQuestionsResponseDtoImplToJson(
        _$OnboardingQuestionsResponseDtoImpl instance) =>
    <String, dynamic>{
      'questions': instance.questions,
    };

_$OnboardingAnswerSubmitDtoImpl _$$OnboardingAnswerSubmitDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$OnboardingAnswerSubmitDtoImpl(
      questionId: (json['questionId'] as num).toInt(),
      optionIds: (json['optionIds'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$$OnboardingAnswerSubmitDtoImplToJson(
        _$OnboardingAnswerSubmitDtoImpl instance) =>
    <String, dynamic>{
      'questionId': instance.questionId,
      'optionIds': instance.optionIds,
    };

_$TokenDtoImpl _$$TokenDtoImplFromJson(Map<String, dynamic> json) =>
    _$TokenDtoImpl(
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
      userId: (json['userId'] as num).toInt(),
      role: json['role'] as String,
    );

Map<String, dynamic> _$$TokenDtoImplToJson(_$TokenDtoImpl instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
      'userId': instance.userId,
      'role': instance.role,
    };

_$OnboardingSubmitResponseDtoImpl _$$OnboardingSubmitResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$OnboardingSubmitResponseDtoImpl(
      companionSurveyCompleted: json['companionSurveyCompleted'] as bool,
      token: json['token'] == null
          ? null
          : TokenDto.fromJson(json['token'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$OnboardingSubmitResponseDtoImplToJson(
        _$OnboardingSubmitResponseDtoImpl instance) =>
    <String, dynamic>{
      'companionSurveyCompleted': instance.companionSurveyCompleted,
      'token': instance.token,
    };
