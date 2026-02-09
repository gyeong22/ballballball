import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/auth/auth_provider.dart';
import '../../../chat/data/repository/chat_repository_provider.dart';
import '../../domain/entity/dutchpay_detail_entity.dart';
import '../../domain/services/dutchpay_entity_factory.dart';
import '../dutchpay_list/dutchpay_list_provider.dart';
import 'dutchpay_detail_state.dart';

part 'dutchpay_detail_provider.g.dart';

@riverpod
class DutchpayDetailNotifier extends _$DutchpayDetailNotifier {
  @override
  DutchpayDetailState build() {
    final authState = ref.watch(authNotifierProvider).valueOrNull;
    return DutchpayDetailState(currentUserId: authState?.userId);
  }

  /// 금액입력 화면에서 넘어올 때
  void initFromAmountInput({
    required List<({int userId, String nickname, String? profileImageUrl, int amount})> members,
  }) {
    final detail = DutchpayEntityFactory.createFromAmountInput(
      members: members,
      currentUserId: state.currentUserId ?? 0,
    );

    final nicknameCache = DutchpayEntityFactory.createNicknameCache(members);
    final profileImageCache = DutchpayEntityFactory.createProfileImageCache(members);

    state = state.copyWith(
      detail: detail,
      nicknameCache: nicknameCache,
      profileImageCache: profileImageCache,
    );
  }

  /// 상세 조회
  Future<void> loadDetail(int dutchpayId, {int? companionId}) async {
    try {
      final detail = await ref
          .read(dutchpayRepositoryProvider)
          .fetchDutchpayDetail(dutchpayId: dutchpayId);

      // companionId로 채팅방 조회하여 닉네임/프로필 캐시 업데이트
      final effectiveCompanionId = companionId ?? detail.companionId;
      final caches = await _buildUserCache(effectiveCompanionId);

      state = state.copyWith(
        detail: detail,
        nicknameCache: caches.nicknameCache,
        profileImageCache: caches.profileImageCache,
      );
    } catch (e) {
      state = state.copyWith(errorMessage: e.toString());
    }
  }

  /// companionId로 채팅방을 조회하여 닉네임 및 프로필 이미지 캐시 생성
  Future<({Map<int, String> nicknameCache, Map<int, String> profileImageCache})> _buildUserCache(
    int companionId,
  ) async {
    final nicknameCache = Map<int, String>.from(state.nicknameCache);
    final profileImageCache = Map<int, String>.from(state.profileImageCache);

    try {
      final chatRepository = ref.read(chatRepositoryProvider);
      final room = await chatRepository.getChatRoomByCompanionId(companionId);
      for (final participant in room.participants) {
        final participantId = int.tryParse(participant.id);
        if (participantId != null) {
          nicknameCache[participantId] = participant.nickname;
          if (participant.profileImg.isNotEmpty) {
            profileImageCache[participantId] = participant.profileImg;
          }
        }
      }
    } catch (_) {
      // 채팅방 조회 실패 시 무시
    }

    return (nicknameCache: nicknameCache, profileImageCache: profileImageCache);
  }

  /// 닉네임 캐시 업데이트 (외부에서 호출용)
  void updateNicknameCache(Map<int, String> nicknames) {
    final updatedCache = Map<int, String>.from(state.nicknameCache)..addAll(nicknames);
    state = state.copyWith(nicknameCache: updatedCache);
  }

  /// 프로필 이미지 캐시 업데이트 (외부에서 호출용)
  void updateProfileImageCache(Map<int, String> profileImages) {
    final updatedCache = Map<int, String>.from(state.profileImageCache)..addAll(profileImages);
    state = state.copyWith(profileImageCache: updatedCache);
  }

  /// 결제 완료 후 로컬 상태 업데이트 (mock - 미정산→정산완료)
  void markMyPaymentDone() {
    final detail = state.detail;
    if (detail == null) return;

    final currentUserId = state.currentUserId;
    final myUserId = detail.me.userId != 0 ? detail.me.userId : (currentUserId ?? 0);
    if (myUserId == 0) return;

    final updatedDetail = DutchpayEntityFactory.updatePaymentStatus(
      detail: detail,
      userId: myUserId,
    );

    state = state.copyWith(detail: updatedDetail);
  }

  /// 탭 변경
  void changeTab(int index) {
    state = state.copyWith(selectedTabIndex: index);
  }

  /// 정산 취소
  Future<bool> cancelDutchpay({required String cancelReason}) async {
    final detail = state.detail;
    if (detail == null) return false;

    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final result = await ref.read(dutchpayRepositoryProvider).cancelDutchpay(
            dutchpayId: detail.dutchpayId,
            cancelReason: cancelReason,
          );

      final updatedDetail = DutchpayDetailEntity(
        dutchpayId: detail.dutchpayId,
        companionId: detail.companionId,
        createdBy: detail.createdBy,
        title: detail.title,
        totalAmount: detail.totalAmount,
        status: result.status,
        expiresAt: detail.expiresAt,
        createdAt: detail.createdAt,
        progress: detail.progress,
        splits: detail.splits,
        payments: detail.payments,
        me: detail.me,
      );

      state = state.copyWith(
        detail: updatedDetail,
        isLoading: false,
        refundSummary: result.refundSummary,
      );

      return !result.hasFailedRefunds;
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
      return false;
    }
  }

  /// 환불 재시도
  Future<bool> retryRefund({required String cancelReason}) async {
    final detail = state.detail;
    if (detail == null) return false;

    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final result = await ref.read(dutchpayRepositoryProvider).retryRefund(
            dutchpayId: detail.dutchpayId,
            cancelReason: cancelReason,
          );

      state = state.copyWith(
        isLoading: false,
        refundSummary: result,
      );

      return result.isAllRefunded;
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
      return false;
    }
  }

  /// 환불 요약 초기화
  void clearRefundSummary() {
    state = state.copyWith(refundSummary: null);
  }

  /// 결제 알림 전송
  Future<bool> sendNotification({String? message}) async {
    final detail = state.detail;
    if (detail == null) return false;

    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      await ref.read(dutchpayRepositoryProvider).sendNotification(
            dutchpayId: detail.dutchpayId,
            message: message,
          );

      state = state.copyWith(isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.toString());
      return false;
    }
  }
}
