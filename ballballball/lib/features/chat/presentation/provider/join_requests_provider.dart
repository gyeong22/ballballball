import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/application/repository/application_repository_provider.dart';
import '../../domain/entity/application_detail_entity.dart';
import '../../domain/entity/join_request_entity.dart';
import '../state/join_requests_state.dart';

part 'join_requests_provider.g.dart';

/// 가입 요청 목록 Notifier
@riverpod
class JoinRequestsNotifier extends _$JoinRequestsNotifier {
  @override
  JoinRequestsState build(int companionId) {
    _loadRequests();
    return const JoinRequestsState.initial();
  }

  /// 가입 요청 목록 로드
  Future<void> _loadRequests() async {
    state = const JoinRequestsState.loading();

    try {
      final repository = ref.read(applicationRepositoryProvider);
      final requests = await repository.getApplicationList(companionId);

      if (requests.isEmpty) {
        state = const JoinRequestsState.empty();
      } else {
        state = JoinRequestsState.loaded(requests: requests);
      }
    } catch (e) {
      state = JoinRequestsState.error(message: e.toString());
    }
  }

  /// 가입요청 상세 조회
  Future<ApplicationDetailEntity?> getApplicationDetail(
      int applicationId) async {
    final loadedData = _getLoadedData();
    if (loadedData == null) return null;

    final (requests, _, _) = loadedData;

    state = JoinRequestsState.loaded(
      requests: requests,
      isProcessing: true,
    );

    try {
      final repository = ref.read(applicationRepositoryProvider);
      final detail = await repository.getApplicationDetail(applicationId);

      state = JoinRequestsState.loaded(
        requests: requests,
        isProcessing: false,
        selectedDetail: detail,
      );

      return detail;
    } catch (e) {
      state = JoinRequestsState.loaded(
        requests: requests,
        isProcessing: false,
      );
      return null;
    }
  }

  /// 선택된 상세정보 초기화
  void clearSelectedDetail() {
    final loadedData = _getLoadedData();
    if (loadedData == null) return;

    final (requests, _, _) = loadedData;
    state = JoinRequestsState.loaded(requests: requests);
  }

  /// 가입 요청 승인
  Future<bool> approveRequest(int applicationId) async {
    final loadedData = _getLoadedData();
    if (loadedData == null) return false;

    final (requests, _, _) = loadedData;

    state = JoinRequestsState.loaded(
      requests: requests,
      isProcessing: true,
    );

    try {
      final repository = ref.read(applicationRepositoryProvider);
      await repository.approveApplication(applicationId);

      // 승인된 요청 제거
      final updatedRequests =
          requests.where((r) => r.applicationId != applicationId).toList();

      if (updatedRequests.isEmpty) {
        state = const JoinRequestsState.empty();
      } else {
        state = JoinRequestsState.loaded(requests: updatedRequests);
      }

      return true;
    } catch (e) {
      state = JoinRequestsState.loaded(requests: requests);
      return false;
    }
  }

  /// 가입 요청 거절
  Future<bool> rejectRequest(int applicationId) async {
    final loadedData = _getLoadedData();
    if (loadedData == null) return false;

    final (requests, _, _) = loadedData;

    state = JoinRequestsState.loaded(
      requests: requests,
      isProcessing: true,
    );

    try {
      final repository = ref.read(applicationRepositoryProvider);
      await repository.rejectApplication(applicationId);

      // 거절된 요청 제거
      final updatedRequests =
          requests.where((r) => r.applicationId != applicationId).toList();

      if (updatedRequests.isEmpty) {
        state = const JoinRequestsState.empty();
      } else {
        state = JoinRequestsState.loaded(requests: updatedRequests);
      }

      return true;
    } catch (e) {
      state = JoinRequestsState.loaded(requests: requests);
      return false;
    }
  }

  /// 새로고침
  Future<void> refresh() async {
    await _loadRequests();
  }

  /// loaded 상태의 데이터 추출
  (List<JoinRequestEntity>, bool, ApplicationDetailEntity?)? _getLoadedData() {
    return state.maybeWhen(
      loaded: (requests, isProcessing, selectedDetail) =>
          (requests, isProcessing, selectedDetail),
      orElse: () => null,
    );
  }
}
