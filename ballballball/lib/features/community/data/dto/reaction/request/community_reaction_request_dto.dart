import 'package:freezed_annotation/freezed_annotation.dart';

part 'community_reaction_request_dto.freezed.dart';
part 'community_reaction_request_dto.g.dart';

@freezed
class CommunityReactionRequestDto with _$CommunityReactionRequestDto {
  const factory CommunityReactionRequestDto({
    required String type,
  }) = _CommunityReactionRequestDto;

  factory CommunityReactionRequestDto.fromJson(Map<String, dynamic> json) =>
      _$CommunityReactionRequestDtoFromJson(json);
}
