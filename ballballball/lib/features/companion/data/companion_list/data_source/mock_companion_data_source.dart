// lib/features/companion/data/companion_list/data_source/mock_companion_data_source.dart

import '../companion_list_dto.dart';
import '../companion_response_dto.dart';
import 'companion_data_source.dart';

/// Mock DataSource (테스트/개발용)
class MockCompanionDataSource implements CompanionDataSource {
  // 메모리 내 데이터 저장
  final List<CompanionDto> _companions = [];
  bool _initialized = false;
  int _nextId = 1;

  /// 초기화 (한 번만 실행)
  Future<void> _initializeIfNeeded() async {
    if (_initialized) return;

    // 초기 Mock 데이터 생성
    _companions.addAll(_generateMockData());
    _initialized = true;
  }

  /// Mock 데이터 생성
  List<CompanionDto> _generateMockData() {
    return [
      CompanionDto(
        companionId: _nextId++,
        hostUserId: 'user123',
        category: 'MOVE',
        title: '잠실야구장 같이 가요',
        content: '5/15 두산 vs KIA 경기 같이 보러 가실 분! 응원 재밌게 해요~',
        maxParticipants: 4,
        status: 'OPEN',
        createdAt: DateTime.now().subtract(Duration(hours: 2)).toIso8601String(),
      ),
      CompanionDto(
        companionId: _nextId++,
        hostUserId: 'user456',
        category: 'WATCH',
        title: '오늘 직관하실 분',
        content: '18:30 경기 시작입니다. 3루쪽에서 응원해요!',
        maxParticipants: 3,
        status: 'OPEN',
        createdAt: DateTime.now().subtract(Duration(hours: 5)).toIso8601String(),
      ),
      CompanionDto(
        companionId: _nextId++,
        hostUserId: 'user789',
        category: 'BUY',
        title: '야구 용품 같이 사요',
        content: '스포츠 용품점 같이 가실 분 찾아요',
        maxParticipants: 2,
        status: 'FULL',
        createdAt: DateTime.now().subtract(Duration(days: 1)).toIso8601String(),
      ),
      CompanionDto(
        companionId: _nextId++,
        hostUserId: 'user999',
        category: 'MOVE',
        title: '고척돔 가는 버스 같이 타요',
        content: '강남에서 출발합니다',
        maxParticipants: 6,
        status: 'CLOSED',
        createdAt: DateTime.now().subtract(Duration(days: 2)).toIso8601String(),
      ),
    ];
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

    if (category != null) {
      filtered = filtered.where((c) => c.category == category).toList();
    }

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
  Future<CompanionDto> postCompanion(Map<String, dynamic> data) async {
    await _initializeIfNeeded();
    await Future.delayed(const Duration(milliseconds: 800));

    final newCompanion = CompanionDto(
      companionId: _nextId++,
      hostUserId: data['hostUserId'] as String? ?? 'currentUser',
      category: data['category'] as String,
      title: data['title'] as String,
      content: data['content'] as String,
      maxParticipants: data['maxParticipants'] as int,
      status: 'OPEN',
      createdAt: DateTime.now().toIso8601String(),
    );

    _companions.insert(0, newCompanion); // 최신 순

    return newCompanion;
  }

  @override
  Future<void> deleteCompanion(int id) async {
    await _initializeIfNeeded();
    await Future.delayed(const Duration(milliseconds: 300));

    _companions.removeWhere((c) => c.companionId == id);
  }
}