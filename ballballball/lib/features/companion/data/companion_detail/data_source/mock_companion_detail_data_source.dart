
import '../dto/companion_detail_dto.dart';
import 'companion_detail_data_source.dart';

class MockCompanionDetailDataSource implements CompanionDetailDataSource {
  final Map<int, CompanionDetailDto> _companions = {};
  final String _currentUserId = '999';  // Mock 사용자 ID
  bool _initialized = false;

  Future<void> _initializeIfNeeded() async {
    if (_initialized) return;

    _companions.addAll({
      1: CompanionDetailDto(
        companionId: 1,
        hostUserId: '123',
        category: 'MOVE',
        title: '야구장 같이 가요',
        content: '오늘 경기 직관하실 분 구합니다!\n같이 즐겁게 응원해요 🎉',
        maxParticipants: 4,
        currentParticipants: 2,
        status: 'OPEN',
        createdAt: '2026-01-22T10:30:00',
        isParticipating: false,  // ✅ 초기값
      ),
      2: CompanionDetailDto(
        companionId: 2,
        hostUserId: '789',
        category: 'WATCH',
        title: '잠실에서 같이 보실분',
        content: '치킨 먹으면서 같이 응원해요 🍗',
        maxParticipants: 6,
        currentParticipants: 4,
        status: 'OPEN',
        createdAt: '2026-01-23T09:15:00',
        isParticipating: false,  // ✅ 초기값
      ),
      3: CompanionDetailDto(
        companionId: 3,
        hostUserId: '456',
        category: 'MOVE',
        title: '지하철로 같이 가요',
        content: '2호선 구로디지털단지역에서 만나요',
        maxParticipants: 3,
        currentParticipants: 3,
        status: 'CLOSED',
        createdAt: '2026-01-21T16:00:00',
        isParticipating: false,  // ✅ 초기값
      ),
    });

    _initialized = true;
  }

  @override
  Future<CompanionDetailDto> fetchCompanionDetail(int companionId) async {
    await _initializeIfNeeded();
    await Future.delayed(const Duration(milliseconds: 500));

    final companion = _companions[companionId];

    if (companion == null) {
      throw Exception('Companion not found');
    }

    return companion;
  }

  @override
  Future<void> postJoinRequest(int companionId, String message) async {
    await _initializeIfNeeded();
    await Future.delayed(const Duration(milliseconds: 800));

    final companion = _companions[companionId];

    if (companion == null) {
      throw Exception('Companion not found');
    }

    // 이미 참가 중인지 확인
    if (companion.isParticipating) {
      throw Exception('Already joined');
    }

    // 인원 초과 확인
    if (companion.currentParticipants >= companion.maxParticipants) {
      throw Exception('Companion is full');
    }

    // 참가 처리
    _companions[companionId] = companion.copyWith(
      currentParticipants: companion.currentParticipants + 1,
      isParticipating: true,  // ✅ 참가 상태로 변경
      status: companion.currentParticipants + 1 >= companion.maxParticipants
          ? 'CLOSED'
          : 'OPEN',
    );
  }

  @override
  Future<void> deleteCancelJoin(int companionId) async {
    await _initializeIfNeeded();
    await Future.delayed(const Duration(milliseconds: 600));

    final companion = _companions[companionId];

    if (companion == null) {
      throw Exception('Companion not found');
    }

    // 참가하지 않은 경우
    if (!companion.isParticipating) {
      throw Exception('Not joined yet');
    }

    // 취소 처리
    _companions[companionId] = companion.copyWith(
      currentParticipants: companion.currentParticipants - 1,
      isParticipating: false,  // ✅ 미참가 상태로 변경
      status: 'OPEN',
    );
  }
}