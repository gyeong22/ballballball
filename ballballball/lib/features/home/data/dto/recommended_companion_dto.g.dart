// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recommended_companion_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RecommendedCompanionItemDtoImpl _$$RecommendedCompanionItemDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$RecommendedCompanionItemDtoImpl(
      companionId: (json['companionId'] as num).toInt(),
      title: json['title'] as String,
      content: json['content'] as String,
      tags: (json['tags'] as List<dynamic>)
          .map((e) => TagDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      currentParticipants: (json['currentParticipants'] as num).toInt(),
      maxParticipants: (json['maxParticipants'] as num).toInt(),
      isParticipate: json['participate'] as bool? ?? false,
      status: json['status'] as String,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      user: UserSummaryDto.fromJson(json['user'] as Map<String, dynamic>),
      matchingRate: (json['matching_rate'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$RecommendedCompanionItemDtoImplToJson(
        _$RecommendedCompanionItemDtoImpl instance) =>
    <String, dynamic>{
      'companionId': instance.companionId,
      'title': instance.title,
      'content': instance.content,
      'tags': instance.tags,
      'currentParticipants': instance.currentParticipants,
      'maxParticipants': instance.maxParticipants,
      'participate': instance.isParticipate,
      'status': instance.status,
      'createdAt': instance.createdAt?.toIso8601String(),
      'user': instance.user,
      'matching_rate': instance.matchingRate,
    };

_$RecommendedCompanionResponseDtoImpl
    _$$RecommendedCompanionResponseDtoImplFromJson(Map<String, dynamic> json) =>
        _$RecommendedCompanionResponseDtoImpl(
          requestId: json['request_id'] as String,
          sessionId: json['session_id'] as String,
          algo: json['algo'] as String,
          companions: (json['companions'] as List<dynamic>)
              .map((e) => RecommendedCompanionItemDto.fromJson(
                  e as Map<String, dynamic>))
              .toList(),
        );

Map<String, dynamic> _$$RecommendedCompanionResponseDtoImplToJson(
        _$RecommendedCompanionResponseDtoImpl instance) =>
    <String, dynamic>{
      'request_id': instance.requestId,
      'session_id': instance.sessionId,
      'algo': instance.algo,
      'companions': instance.companions,
    };
