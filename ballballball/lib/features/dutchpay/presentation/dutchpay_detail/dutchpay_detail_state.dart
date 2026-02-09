import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entity/dutchpay_cancel_entity.dart';
import '../../domain/entity/dutchpay_detail_entity.dart';
import '../../domain/entity/dutchpay_status.dart';

part 'dutchpay_detail_state.freezed.dart';

@freezed
class DutchpayDetailState with _$DutchpayDetailState {
  const DutchpayDetailState._();

  const factory DutchpayDetailState({
    @Default(false) bool isLoading,
    DutchpayDetailEntity? detail,
    @Default(0) int selectedTabIndex,
    String? errorMessage,
    DutchpayRefundSummaryEntity? refundSummary,
    int? currentUserId,
    @Default({}) Map<int, String> nicknameCache,
    @Default({}) Map<int, String> profileImageCache,
  }) = _DutchpayDetailState;

  /// 환불 실패 건 존재 여부
  bool get hasFailedRefunds =>
      refundSummary?.failedCount != null && refundSummary!.failedCount > 0;

  /// 현재 탭에 표시할 결제 목록
  List<DutchpayPaymentEntity> get currentPayments {
    if (detail == null) return [];
    return selectedTabIndex == 0
        ? detail!.unsettledPayments
        : detail!.settledPayments;
  }

  /// 미정산 인원 수
  int get unsettledCount => detail?.unsettledPayments.length ?? 0;

  /// 정산완료 인원 수
  int get settledCount => detail?.settledPayments.length ?? 0;

  /// 현재 탭의 총 금액
  int get currentTabTotal {
    if (detail == null) return 0;
    return currentPayments.fold(0, (sum, p) {
      final split = detail!.splits.firstWhere(
        (s) => s.userId == p.userId,
        orElse: () => const DutchpaySplitEntity(userId: 0, amount: 0),
      );
      return sum + split.amount;
    });
  }

  /// 취소 가능 여부 (생성자만 진행중인 더치페이 취소 가능)
  bool get canCancel {
    if (detail == null || currentUserId == null) return false;
    return detail!.dutchpayStatus == DutchpayStatus.proceeding &&
        detail!.createdBy == currentUserId;
  }

  /// 정산 완료 여부
  bool get isSettled => detail?.dutchpayStatus == DutchpayStatus.paid;

  /// 정산 완료 일시
  String? get settledDate {
    if (detail == null || !isSettled) return null;
    return detail!.settledPayments.isNotEmpty
        ? detail!.settledPayments.last.paidAt ?? detail!.createdAt
        : detail!.createdAt;
  }

  /// 사용자 닉네임 조회
  String getNickname(int userId) {
    if (currentUserId != null && userId == currentUserId) return '나';
    return nicknameCache[userId] ?? '멤버 $userId';
  }

  /// 사용자 프로필 이미지 조회
  String? getProfileImageUrl(int userId) {
    return profileImageCache[userId];
  }

  /// 해당 유저가 현재 사용자인지
  bool isCurrentUser(int userId) => currentUserId != null && userId == currentUserId;
}
