import 'package:freezed_annotation/freezed_annotation.dart';

part 'news_dto.freezed.dart';
part 'news_dto.g.dart';

/// 뉴스 아이템 DTO (API 응답 구조)
@freezed
class NewsItemDto with _$NewsItemDto {
  const factory NewsItemDto({
    required int newsId,
    required String title,
    required String url,
    String? imageUrl,
    DateTime? publishedAt,
  }) = _NewsItemDto;

  factory NewsItemDto.fromJson(Map<String, dynamic> json) =>
      _$NewsItemDtoFromJson(json);
}

/// 뉴스 목록 응답 DTO
@freezed
class NewsListResponseDto with _$NewsListResponseDto {
  const factory NewsListResponseDto({
    required List<NewsItemDto> items,
  }) = _NewsListResponseDto;

  factory NewsListResponseDto.fromJson(Map<String, dynamic> json) =>
      _$NewsListResponseDtoFromJson(json);
}
