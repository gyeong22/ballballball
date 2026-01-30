// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'companion_recommendation_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CompanionRecommendationDtoImpl _$$CompanionRecommendationDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CompanionRecommendationDtoImpl(
      requestId: json['request_id'] as String,
      sessionId: json['session_id'] as String,
      algo: json['algo'] as String,
      companions: (json['companions'] as List<dynamic>)
          .map((e) => CompanionDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$CompanionRecommendationDtoImplToJson(
        _$CompanionRecommendationDtoImpl instance) =>
    <String, dynamic>{
      'request_id': instance.requestId,
      'session_id': instance.sessionId,
      'algo': instance.algo,
      'companions': instance.companions,
    };
