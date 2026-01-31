// lib/features/companion/domain/companion_list/companion_repository.dart

import 'companion_list_entity.dart';
import 'companion_category.dart';

/// 동행 Repository 인터페이스
///
/// Data Layer에서 구현하며, Presentation Layer에서 사용합니다.
abstract interface class CompanionRepository {
  /// 동행 목록 조회 (페이지네이션)
  ///
  /// [page] 페이지 번호 (0부터 시작)
  /// [size] 페이지 크기 (기본 20개)
  /// [category] 카테고리 필터 (null이면 전체)
  /// [search] 검색어 (null이면 검색 안 함)
  ///
  /// Returns: 동행 목록
  /// Throws: NetworkException, ServerException 등
  Future<List<CompanionEntity>> getCompanions({
    required int page,
    int size = 20,
    CompanionCategory? category,
    String? search,
  });

  /// 동행 상세 조회
  ///
  /// [id] 동행 ID
  ///
  /// Returns: 동행 상세 정보
  /// Throws: NotFoundException, NetworkException 등
  Future<CompanionEntity> getCompanionById(int id);

  /// 동행 생성
  ///
  /// [companion] 생성할 동행 정보
  /// [category] 동행 카테고리
  ///
  /// Returns: 생성된 동행 ID
  /// Throws: ValidationException, NetworkException 등
  Future<int> createCompanion(
    CompanionEntity companion, {
    required CompanionCategory category,
  });

  /// 동행 삭제
  ///
  /// [id] 삭제할 동행 ID
  ///
  /// Throws: NotFoundException, NetworkException 등
  Future<void> deleteCompanion(int id);

  /// 동행 수정
  ///
  /// [id] 수정할 동행 ID
  /// [companion] 수정할 동행 정보
  /// [category] 동행 카테고리
  ///
  /// Throws: NotFoundException, NetworkException 등
  Future<void> updateCompanion(
    int id,
    CompanionEntity companion, {
    required CompanionCategory category,
  });

  /// 추천 동행 조회
  ///
  /// [sessionId] 세션 ID
  /// [size] 추천 개수 (기본값: 3)
  ///
  /// Returns: (추천 동행 목록, requestId)
  /// Throws: NetworkException, ServerException 등
  Future<({List<CompanionEntity> companions, String requestId})> getRecommendations({
    required String sessionId,
    int size = 3,
  });

  /// 추천 동행 클릭 기록
  ///
  /// [requestId] 추천 요청 ID
  /// [sessionId] 세션 ID
  /// [companionId] 클릭한 동행 ID
  ///
  /// Throws: NetworkException, ServerException 등
  Future<void> recordRecommendationClick({
    required String requestId,
    required String sessionId,
    required int companionId,
  });
}