// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'balance_game_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BalanceGameDtoImpl _$$BalanceGameDtoImplFromJson(Map<String, dynamic> json) =>
    _$BalanceGameDtoImpl(
      postId: (json['postId'] as num).toInt(),
      question: json['question'] as String,
      optionA: json['optionA'] as String,
      optionB: json['optionB'] as String,
      countA: (json['countA'] as num).toInt(),
      countB: (json['countB'] as num).toInt(),
      myChoice: json['myChoice'] as String?,
      expiredAt: json['expiredAt'] as String?,
    );

Map<String, dynamic> _$$BalanceGameDtoImplToJson(
        _$BalanceGameDtoImpl instance) =>
    <String, dynamic>{
      'postId': instance.postId,
      'question': instance.question,
      'optionA': instance.optionA,
      'optionB': instance.optionB,
      'countA': instance.countA,
      'countB': instance.countB,
      'myChoice': instance.myChoice,
      'expiredAt': instance.expiredAt,
    };

_$BalanceGameListResponseDtoImpl _$$BalanceGameListResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$BalanceGameListResponseDtoImpl(
      games: (json['games'] as List<dynamic>)
          .map((e) => BalanceGameDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$BalanceGameListResponseDtoImplToJson(
        _$BalanceGameListResponseDtoImpl instance) =>
    <String, dynamic>{
      'games': instance.games,
    };

_$BalanceVoteRequestDtoImpl _$$BalanceVoteRequestDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$BalanceVoteRequestDtoImpl(
      choice: json['choice'] as String,
    );

Map<String, dynamic> _$$BalanceVoteRequestDtoImplToJson(
        _$BalanceVoteRequestDtoImpl instance) =>
    <String, dynamic>{
      'choice': instance.choice,
    };

_$BalanceVoteResponseDtoImpl _$$BalanceVoteResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$BalanceVoteResponseDtoImpl(
      postId: (json['postId'] as num).toInt(),
      choice: json['choice'] as String,
      countA: (json['countA'] as num).toInt(),
      countB: (json['countB'] as num).toInt(),
    );

Map<String, dynamic> _$$BalanceVoteResponseDtoImplToJson(
        _$BalanceVoteResponseDtoImpl instance) =>
    <String, dynamic>{
      'postId': instance.postId,
      'choice': instance.choice,
      'countA': instance.countA,
      'countB': instance.countB,
    };
