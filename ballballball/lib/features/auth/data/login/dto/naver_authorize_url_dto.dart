import 'package:freezed_annotation/freezed_annotation.dart';

part 'naver_authorize_url_dto.freezed.dart';
part 'naver_authorize_url_dto.g.dart';

@freezed
class NaverAuthorizeUrlDto with _$NaverAuthorizeUrlDto {
  const factory NaverAuthorizeUrlDto({
    @Default('') String authorizeUrl,
  }) = _NaverAuthorizeUrlDto;

  factory NaverAuthorizeUrlDto.fromJson(Map<String, dynamic> json) =>
      _$NaverAuthorizeUrlDtoFromJson(json);
}
