import 'package:freezed_annotation/freezed_annotation.dart';

part 'kakao_authorize_url_dto.freezed.dart';
part 'kakao_authorize_url_dto.g.dart';

@freezed
class KakaoAuthorizeUrlDto with _$KakaoAuthorizeUrlDto {
  const factory KakaoAuthorizeUrlDto({
    @Default('') String authorizeUrl,
  }) = _KakaoAuthorizeUrlDto;

  factory KakaoAuthorizeUrlDto.fromJson(Map<String, dynamic> json) =>
      _$KakaoAuthorizeUrlDtoFromJson(json);
}
