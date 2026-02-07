import 'package:freezed_annotation/freezed_annotation.dart';

part 'balance_game_dto.freezed.dart';
part 'balance_game_dto.g.dart';

/// 밸런스 게임 DTO
@freezed
class BalanceGameDto with _$BalanceGameDto {
  const factory BalanceGameDto({
    required int postId,
    required String question,
    required String optionA,
    required String optionB,
    required int countA,
    required int countB,
    String? myChoice,
    String? expiredAt,
  }) = _BalanceGameDto;

  factory BalanceGameDto.fromJson(Map<String, dynamic> json) =>
      _$BalanceGameDtoFromJson(json);
}

/// 밸런스 게임 목록 응답 DTO
@freezed
class BalanceGameListResponseDto with _$BalanceGameListResponseDto {
  const factory BalanceGameListResponseDto({
    required List<BalanceGameDto> games,
  }) = _BalanceGameListResponseDto;

  factory BalanceGameListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$BalanceGameListResponseDtoFromJson(json);
}

/// 투표 요청 DTO
@freezed
class BalanceVoteRequestDto with _$BalanceVoteRequestDto {
  const factory BalanceVoteRequestDto({
    required String choice,
  }) = _BalanceVoteRequestDto;

  factory BalanceVoteRequestDto.fromJson(Map<String, dynamic> json) =>
      _$BalanceVoteRequestDtoFromJson(json);
}

/// 투표 응답 DTO
@freezed
class BalanceVoteResponseDto with _$BalanceVoteResponseDto {
  const factory BalanceVoteResponseDto({
    required int postId,
    required String choice,
    required int countA,
    required int countB,
  }) = _BalanceVoteResponseDto;

  factory BalanceVoteResponseDto.fromJson(Map<String, dynamic> json) =>
      _$BalanceVoteResponseDtoFromJson(json);
}
