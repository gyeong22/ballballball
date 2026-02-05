// lib/features/companion/data/companion_list/data_source/mock_companion_data_source.dart

import '../companion_list_dto.dart';
import '../companion_response_dto.dart';
import '../dto/companion_recommendation_dto.dart';
import '../tag_dto.dart';
import '../user_summary_dto.dart';
import 'companion_data_source.dart';

/// Mock DataSource (테스트/개발용)
class MockCompanionDataSource implements CompanionDataSource {
  // 메모리 내 데이터 저장
  final List<CompanionDto> _companions = [];
  // 카테고리 매핑 (companionId -> category)
  final Map<int, String> _categoryMap = {};
  bool _initialized = false;
  int _nextId = 1;

  /// 초기화 (한 번만 실행)
  Future<void> _initializeIfNeeded() async {
    if (_initialized) return;

    // 초기 Mock 데이터 생성
    _companions.addAll(_generateMockData());
    _initialized = true;
  }

  /// 카테고리 매핑 추가
  void _addCategoryMapping(int id, String category) {
    _categoryMap[id] = category;
  }

  /// Mock 데이터 생성
  List<CompanionDto> _generateMockData() {
    final data = <CompanionDto>[];

    // 같이가요 (MOVE) 카테고리
    var id = _nextId++;
    data.add(CompanionDto(
      companionId: id,
      title: '잠실야구장 같이 가요',
      content: '5/15 두산 vs KIA 경기 같이 보러 가실 분! 응원 재밌게 해요~',
      tags: [
        const TagDto(tagId: 1, tagName: '종료후15분'),
        const TagDto(tagId: 2, tagName: '20대여자'),
        const TagDto(tagId: 3, tagName: '안전귀가'),
      ],
      currentParticipants: 2,
      maxParticipants: 4,
      isParticipate: false,
      status: 'OPEN',
      user: const UserSummaryDto(
        userId: 123,
        profileImg: 'https://picsum.photos/200',
        nickname: '야구러버',
        ageRange: '20대',
        gender: '여자',
      ),
    ));
    _categoryMap[id] = 'MOVE';

    id = _nextId++;
    data.add(CompanionDto(
      companionId: id,
      title: '고척돔 가는 버스 같이 타요',
      content: '강남에서 출발합니다',
      tags: [
        const TagDto(tagId: 8, tagName: '이동'),
        const TagDto(tagId: 9, tagName: '40대'),
      ],
      currentParticipants: 6,
      maxParticipants: 8,
      isParticipate: false,
      status: 'OPEN',
      user: const UserSummaryDto(
        userId: 999,
        profileImg: 'https://picsum.photos/203',
        nickname: '버스매니아',
        ageRange: '40대',
        gender: '여자',
      ),
    ));
    _categoryMap[id] = 'MOVE';

    // 같이봐요 (WATCH) 카테고리
    id = _nextId++;
    data.add(CompanionDto(
      companionId: id,
      title: '오늘 직관하실 분',
      content: '18:30 경기 시작입니다. 3루쪽에서 응원해요!',
      tags: [
        const TagDto(tagId: 4, tagName: '직관'),
        const TagDto(tagId: 5, tagName: '30대남자'),
      ],
      currentParticipants: 1,
      maxParticipants: 3,
      isParticipate: false,
      status: 'OPEN',
      user: const UserSummaryDto(
        userId: 456,
        profileImg: 'https://picsum.photos/201',
        nickname: '직관왕',
        ageRange: '30대',
        gender: '남자',
      ),
    ));
    _categoryMap[id] = 'WATCH';

    id = _nextId++;
    data.add(CompanionDto(
      companionId: id,
      title: '야구 중계 같이 봐요',
      content: '집에서 치맥하면서 같이 응원해요!',
      tags: [
        const TagDto(tagId: 10, tagName: '홈관'),
        const TagDto(tagId: 11, tagName: '치맥'),
      ],
      currentParticipants: 3,
      maxParticipants: 5,
      isParticipate: false,
      status: 'OPEN',
      user: const UserSummaryDto(
        userId: 111,
        profileImg: 'https://picsum.photos/204',
        nickname: '치맥러버',
        ageRange: '20대',
        gender: '남자',
      ),
    ));
    _categoryMap[id] = 'WATCH';

    // 같이사요 (BUY) 카테고리
    id = _nextId++;
    data.add(CompanionDto(
      companionId: id,
      title: '야구 용품 같이 사요',
      content: '스포츠 용품점 같이 가실 분 찾아요',
      tags: [
        const TagDto(tagId: 6, tagName: '쇼핑'),
        const TagDto(tagId: 7, tagName: '20대'),
      ],
      currentParticipants: 2,
      maxParticipants: 2,
      isParticipate: false,
      status: 'FULL',
      user: const UserSummaryDto(
        userId: 789,
        profileImg: 'https://picsum.photos/202',
        nickname: '쇼핑마스터',
        ageRange: '20대',
        gender: '남자',
      ),
    ));
    _categoryMap[id] = 'BUY';

    id = _nextId++;
    data.add(CompanionDto(
      companionId: id,
      title: '유니폼 공동구매 하실 분',
      content: '두산 어웨이 유니폼 공구합니다. 5명 모이면 할인!',
      tags: [
        const TagDto(tagId: 12, tagName: '공구'),
        const TagDto(tagId: 13, tagName: '유니폼'),
      ],
      currentParticipants: 3,
      maxParticipants: 5,
      isParticipate: false,
      status: 'OPEN',
      user: const UserSummaryDto(
        userId: 222,
        profileImg: 'https://picsum.photos/205',
        nickname: '공구마스터',
        ageRange: '30대',
        gender: '여자',
      ),
    ));
    _categoryMap[id] = 'BUY';

    return data;
  }

  @override
  Future<CompanionResponseDto> fetchCompanions({
    required int page,
    int size = 20,
    String? category,
    String? search,
  }) async {
    await _initializeIfNeeded();

    // 테스트용 지연
    await Future.delayed(const Duration(milliseconds: 500));

    // 필터링
    var filtered = List<CompanionDto>.from(_companions);

    // 카테고리 필터링
    if (category != null && category.isNotEmpty) {
      filtered = filtered.where((c) =>
        _categoryMap[c.companionId] == category
      ).toList();
    }

    // 검색 필터링
    if (search != null && search.isNotEmpty) {
      filtered = filtered.where((c) =>
        c.title.contains(search) || c.content.contains(search)
      ).toList();
    }

    // 페이지네이션
    final start = page * size;
    final end = (start + size).clamp(0, filtered.length);

    if (start >= filtered.length) {
      return CompanionResponseDto(
        companions: [],
        page: page,
        totalPages: (filtered.length / size).ceil(),
      );
    }

    final pageData = filtered.sublist(start, end);

    return CompanionResponseDto(
      companions: pageData,
      page: page,
      totalPages: (filtered.length / size).ceil(),
    );
  }

  @override
  Future<CompanionDto> fetchCompanionById(int id) async {
    await _initializeIfNeeded();
    await Future.delayed(const Duration(milliseconds: 300));

    try {
      return _companions.firstWhere((c) => c.companionId == id);
    } catch (_) {
      throw Exception('Companion not found: $id');
    }
  }

  @override
  Future<int> postCompanion(Map<String, dynamic> data) async {
    await _initializeIfNeeded();
    await Future.delayed(const Duration(milliseconds: 800));

    final newId = _nextId++;
    final newCompanion = CompanionDto(
      companionId: newId,
      title: data['title'] as String,
      content: data['content'] as String,
      tags: [],
      currentParticipants: 1,
      maxParticipants: data['maxParticipants'] as int? ?? 4,
      isParticipate: false,
      status: 'OPEN',
      user: UserSummaryDto(
        userId: data['hostUserId'] as int? ?? 1,
        profileImg: 'https://picsum.photos/200',
        nickname: '새로운유저',
        ageRange: '20대',
        gender: '남자',
      ),
    );

    _companions.insert(0, newCompanion); // 최신 순
    _categoryMap[newId] = data['category'] as String? ?? 'MOVE';

    return newId;
  }

  @override
  Future<void> deleteCompanion(int id) async {
    await _initializeIfNeeded();
    await Future.delayed(const Duration(milliseconds: 300));

    _companions.removeWhere((c) => c.companionId == id);
  }

  @override
  Future<void> updateCompanion(int id, Map<String, dynamic> data) async {
    await _initializeIfNeeded();
    await Future.delayed(const Duration(milliseconds: 500));

    final index = _companions.indexWhere((c) => c.companionId == id);
    if (index == -1) {
      throw Exception('Companion not found: $id');
    }

    final existing = _companions[index];
    final updated = CompanionDto(
      companionId: id,
      title: data['title'] as String? ?? existing.title,
      content: data['content'] as String? ?? existing.content,
      tags: existing.tags,
      currentParticipants: existing.currentParticipants,
      maxParticipants: data['maxParticipants'] as int? ?? existing.maxParticipants,
      isParticipate: existing.isParticipate,
      status: existing.status,
      user: existing.user,
    );

    _companions[index] = updated;
    if (data['category'] != null) {
      _categoryMap[id] = data['category'] as String;
    }
  }

  @override
  Future<CompanionRecommendationDto> fetchRecommendations({
    required String sessionId,
    int size = 3,
  }) async {
    await _initializeIfNeeded();
    await Future.delayed(const Duration(milliseconds: 500));

    // Mock: OPEN 상태인 동행 중 랜덤하게 반환
    final openCompanions = _companions
        .where((c) => c.status == 'OPEN')
        .take(size)
        .toList();

    return CompanionRecommendationDto(
      requestId: DateTime.now().millisecondsSinceEpoch.toString(),
      sessionId: sessionId,
      algo: 'mock_v1',
      companions: openCompanions,
    );
  }

  @override
  Future<void> postRecommendationClick({
    required String requestId,
    required String sessionId,
    required int companionId,
  }) async {
    await Future.delayed(const Duration(milliseconds: 100));
    // Mock: 클릭 로그 기록 (실제로는 아무 동작 안 함)
  }
}