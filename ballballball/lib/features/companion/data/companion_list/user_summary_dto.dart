import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_summary_dto.freezed.dart';
part 'user_summary_dto.g.dart';

@freezed
class UserSummaryDto with _$UserSummaryDto {
  const factory UserSummaryDto({
    required int userId,
    String? profileImg,
    required String username,
    required String ageGroup,
    required String gender,
  }) = _UserSummaryDto;

  factory UserSummaryDto.fromJson(Map<String, dynamic> json) =>
      _$UserSummaryDtoFromJson(json);
}
