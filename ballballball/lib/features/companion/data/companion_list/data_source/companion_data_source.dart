import '../companion_list_dto.dart';
import '../companion_response_dto.dart';
import '../dto/companion_recommendation_dto.dart';

/// 동행 DataSource 인터페이스
abstract interface class CompanionDataSource {
  /// 동행 목록 조회 (페이지네이션)
  ///
  /// [page] 페이지 번호 (0부터 시작)
  /// [size] 페이지 크기
  /// [category] 카테고리 필터 ("MOVE", "WATCH", "BUY")
  /// [search] 검색어
  ///
  /// Returns: 동행 응답 DTO
  /// Throws: DioException 등
  Future<CompanionResponseDto> fetchCompanions({
    required int page,
    int size = 20,
    String? category,
    String? search,
  });

  /// 동행 상세 조회
  ///
  /// [id] 동행 ID
  ///
  /// Returns: 동행 DTO
  /// Throws: DioException 등
  Future<CompanionDto> fetchCompanionById(int id);

  /// 동행 생성
  ///
  /// [data] 생성할 동행 데이터
  ///
  /// Returns: 생성된 동행 ID
  /// Throws: DioException 등
  Future<int> postCompanion(Map<String, dynamic> data);

  /// 동행 삭제
  ///
  /// [id] 삭제할 동행 ID
  ///
  /// Throws: DioException 등
  Future<void> deleteCompanion(int id);

  /// 동행 수정
  ///
  /// [id] 수정할 동행 ID
  /// [data] 수정할 동행 데이터
  ///
  /// Throws: DioException 등
  Future<void> updateCompanion(int id, Map<String, dynamic> data);

  /// 추천 동행 조회
  ///
  /// [sessionId] 세션 ID
  /// [size] 추천 개수 (기본값: 3)
  ///
  /// Returns: 추천 동행 응답 DTO
  /// Throws: DioException 등
  Future<CompanionRecommendationDto> fetchRecommendations({
    required String sessionId,
    int size = 3,
  });

  /// 추천 동행 클릭 기록
  ///
  /// [requestId] 추천 요청 ID
  /// [sessionId] 세션 ID
  /// [companionId] 클릭한 동행 ID
  ///
  /// Throws: DioException 등
  Future<void> postRecommendationClick({
    required String requestId,
    required String sessionId,
    required int companionId,
  });
}