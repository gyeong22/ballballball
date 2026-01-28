
import '../../companion_list/tag_dto.dart';
import '../../companion_list/user_summary_dto.dart';
import '../dto/companion_detail_dto.dart';
import 'companion_detail_data_source.dart';

class MockCompanionDetailDataSource implements CompanionDetailDataSource {
  Map<int, CompanionDetailDto>? _companions;
  bool _initialized = false;

  Future<void> _initializeIfNeeded() async {
    if (_initialized) return;

    final now = DateTime.now();

    // 리스트 mock data source와 동일한 ID/데이터 구조 사용
    _companions = {
      // 같이가요 (MOVE)
      1: CompanionDetailDto(
        companionId: 1,
        title: '잠실야구장 같이 가요',
        content: '5/15 두산 vs KIA 경기 같이 보러 가실 분! 응원 재밌게 해요~',
        tags: const [
          TagDto(tagId: 1, tagName: '종료후15분'),
          TagDto(tagId: 2, tagName: '20대여자'),
          TagDto(tagId: 3, tagName: '안전귀가'),
        ],
        currentParticipants: 2,
        maxParticipants: 4,
        isParticipate: false,
        status: 'OPEN',
        createdAt: now.subtract(const Duration(hours: 3)),
        user: const UserSummaryDto(
          userId: 123,
          profileImg: 'https://picsum.photos/200',
          username: '야구러버',
          ageGroup: '20대',
          gender: '여자',
        ),
      ),
      2: CompanionDetailDto(
        companionId: 2,
        title: '고척돔 가는 버스 같이 타요',
        content: '강남에서 출발합니다',
        tags: const [
          TagDto(tagId: 8, tagName: '이동'),
          TagDto(tagId: 9, tagName: '40대'),
        ],
        currentParticipants: 6,
        maxParticipants: 8,
        isParticipate: false,
        status: 'OPEN',
        createdAt: now.subtract(const Duration(days: 1, hours: 5)),
        user: const UserSummaryDto(
          userId: 999,
          profileImg: 'https://picsum.photos/203',
          username: '버스매니아',
          ageGroup: '40대',
          gender: '여자',
        ),
      ),
      // 같이봐요 (WATCH)
      3: CompanionDetailDto(
        companionId: 3,
        title: '오늘 직관하실 분',
        content: '18:30 경기 시작입니다. 3루쪽에서 응원해요!',
        tags: const [
          TagDto(tagId: 4, tagName: '직관'),
          TagDto(tagId: 5, tagName: '30대남자'),
        ],
        currentParticipants: 1,
        maxParticipants: 3,
        isParticipate: false,
        status: 'OPEN',
        createdAt: now.subtract(const Duration(minutes: 45)),
        user: const UserSummaryDto(
          userId: 456,
          profileImg: 'https://picsum.photos/201',
          username: '직관왕',
          ageGroup: '30대',
          gender: '남자',
        ),
      ),
      4: CompanionDetailDto(
        companionId: 4,
        title: '야구 중계 같이 봐요',
        content: '집에서 치맥하면서 같이 응원해요!',
        tags: const [
          TagDto(tagId: 10, tagName: '홈관'),
          TagDto(tagId: 11, tagName: '치맥'),
        ],
        currentParticipants: 3,
        maxParticipants: 5,
        isParticipate: false,
        status: 'OPEN',
        createdAt: now.subtract(const Duration(days: 2)),
        user: const UserSummaryDto(
          userId: 111,
          profileImg: 'https://picsum.photos/204',
          username: '치맥러버',
          ageGroup: '20대',
          gender: '남자',
        ),
      ),
      // 같이사요 (BUY)
      5: CompanionDetailDto(
        companionId: 5,
        title: '야구 용품 같이 사요',
        content: '스포츠 용품점 같이 가실 분 찾아요',
        tags: const [
          TagDto(tagId: 6, tagName: '쇼핑'),
          TagDto(tagId: 7, tagName: '20대'),
        ],
        currentParticipants: 2,
        maxParticipants: 2,
        isParticipate: false,
        status: 'FULL',
        createdAt: now.subtract(const Duration(days: 5)),
        user: const UserSummaryDto(
          userId: 789,
          profileImg: 'https://picsum.photos/202',
          username: '쇼핑마스터',
          ageGroup: '20대',
          gender: '남자',
        ),
      ),
      6: CompanionDetailDto(
        companionId: 6,
        title: '유니폼 공동구매 하실 분',
        content: '두산 어웨이 유니폼 공구합니다. 5명 모이면 할인!',
        tags: const [
          TagDto(tagId: 12, tagName: '공구'),
          TagDto(tagId: 13, tagName: '유니폼'),
        ],
        currentParticipants: 3,
        maxParticipants: 5,
        isParticipate: false,
        status: 'OPEN',
        createdAt: now.subtract(const Duration(hours: 12)),
        user: const UserSummaryDto(
          userId: 222,
          profileImg: 'https://picsum.photos/205',
          username: '공구마스터',
          ageGroup: '30대',
          gender: '여자',
        ),
      ),
    };

    _initialized = true;
  }

  @override
  Future<CompanionDetailDto> fetchCompanionDetail(int companionId) async {
    await _initializeIfNeeded();
    await Future.delayed(const Duration(milliseconds: 500));

    final companion = _companions![companionId];

    if (companion == null) {
      throw Exception('Companion not found');
    }

    return companion;
  }

  @override
  Future<void> postJoinRequest(int companionId, String message) async {
    await _initializeIfNeeded();
    await Future.delayed(const Duration(milliseconds: 800));

    final companion = _companions![companionId];

    if (companion == null) {
      throw Exception('Companion not found');
    }

    // 이미 참가 중인지 확인
    if (companion.isParticipate) {
      throw Exception('Already joined');
    }

    // FULL 또는 CLOSED 상태 확인
    if (companion.status == 'FULL' || companion.status == 'CLOSED') {
      throw Exception('Companion is full or closed');
    }

    // 참가 처리
    _companions![companionId] = companion.copyWith(
      currentParticipants: companion.currentParticipants + 1,
      isParticipate: true,
    );
  }

  @override
  Future<void> deleteCancelJoin(int companionId) async {
    await _initializeIfNeeded();
    await Future.delayed(const Duration(milliseconds: 600));

    final companion = _companions![companionId];

    if (companion == null) {
      throw Exception('Companion not found');
    }

    // 참가하지 않은 경우
    if (!companion.isParticipate) {
      throw Exception('Not joined yet');
    }

    // 취소 처리
    _companions![companionId] = companion.copyWith(
      currentParticipants: companion.currentParticipants - 1,
      isParticipate: false,
      status: 'OPEN',
    );
  }
}
