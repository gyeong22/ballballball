import '../entity/dutchpay_detail_entity.dart';

/// 더치페이 Entity 생성 및 변환 로직
///
/// Provider에 있던 Entity 생성/변환 로직을 분리하여
/// 비즈니스 로직을 명확하게 관리합니다.
class DutchpayEntityFactory {
  DutchpayEntityFactory._();

  /// 금액 입력 데이터로부터 DutchpayDetailEntity 생성
  ///
  /// 더치페이 생성 화면에서 사용자가 입력한 데이터를 기반으로
  /// 초기 상태의 DutchpayDetailEntity를 생성합니다.
  static DutchpayDetailEntity createFromAmountInput({
    required List<({int userId, String nickname, String? profileImageUrl, int amount})> members,
    required int currentUserId,
  }) {
    final totalAmount = members.fold<int>(0, (sum, m) => sum + m.amount);
    final now = DateTime.now().toIso8601String();
    final myMember = members.first;

    return DutchpayDetailEntity(
      dutchpayId: 101, // 임시 ID
      companionId: 0,
      createdBy: currentUserId,
      title: '더치페이',
      totalAmount: totalAmount,
      status: 'PROCEEDING',
      createdAt: now,
      progress: DutchpayProgressEntity(
        paidCount: 0,
        totalCount: members.length,
        paidAmount: 0,
      ),
      splits: members
          .map((m) => DutchpaySplitEntity(userId: m.userId, amount: m.amount))
          .toList(),
      payments: members
          .map((m) => DutchpayPaymentEntity(userId: m.userId, status: 'READY'))
          .toList(),
      me: DutchpayMeEntity(
        userId: myMember.userId,
        amount: myMember.amount,
        status: 'READY',
      ),
    );
  }

  /// 결제 완료 후 Entity 업데이트
  ///
  /// 특정 사용자의 결제가 완료되었을 때 Entity를 업데이트합니다.
  /// - 해당 사용자의 payment 상태를 DONE으로 변경
  /// - progress 정보 재계산 (paidCount, paidAmount)
  /// - 모든 결제가 완료되면 전체 status를 PAID로 변경
  static DutchpayDetailEntity updatePaymentStatus({
    required DutchpayDetailEntity detail,
    required int userId,
  }) {
    final now = DateTime.now().toIso8601String();

    // 결제 정보 업데이트
    final updatedPayments = detail.payments.map((p) {
      if (p.userId == userId) {
        return DutchpayPaymentEntity(
          userId: p.userId,
          status: 'DONE',
          paidAt: now,
        );
      }
      return p;
    }).toList();

    // 진행 상황 재계산
    final paidCount = updatedPayments.where((p) => p.status == 'DONE').length;
    final paidAmount = updatedPayments
        .where((p) => p.status == 'DONE')
        .fold<int>(0, (sum, p) {
      final split = detail.splits.firstWhere(
        (s) => s.userId == p.userId,
        orElse: () => const DutchpaySplitEntity(userId: 0, amount: 0),
      );
      return sum + split.amount;
    });

    // 전체 상태 결정 (모두 결제 완료 시 PAID)
    final newStatus = paidCount == detail.payments.length ? 'PAID' : detail.status;

    return DutchpayDetailEntity(
      dutchpayId: detail.dutchpayId,
      companionId: detail.companionId,
      createdBy: detail.createdBy,
      title: detail.title,
      totalAmount: detail.totalAmount,
      status: newStatus,
      expiresAt: detail.expiresAt,
      createdAt: detail.createdAt,
      progress: DutchpayProgressEntity(
        paidCount: paidCount,
        totalCount: detail.progress.totalCount,
        paidAmount: paidAmount,
      ),
      splits: detail.splits,
      payments: updatedPayments,
      me: DutchpayMeEntity(
        userId: userId,
        amount: detail.me.amount,
        status: 'DONE',
      ),
    );
  }

  /// 닉네임 캐시 생성
  ///
  /// 멤버 목록으로부터 userId -> nickname 매핑을 생성합니다.
  static Map<int, String> createNicknameCache(
    List<({int userId, String nickname, String? profileImageUrl, int amount})> members,
  ) {
    return {
      for (final m in members) m.userId: m.nickname,
    };
  }

  /// 프로필 이미지 캐시 생성
  ///
  /// 멤버 목록으로부터 userId -> profileImageUrl 매핑을 생성합니다.
  static Map<int, String> createProfileImageCache(
    List<({int userId, String nickname, String? profileImageUrl, int amount})> members,
  ) {
    return {
      for (final m in members)
        if (m.profileImageUrl != null && m.profileImageUrl!.isNotEmpty)
          m.userId: m.profileImageUrl!,
    };
  }
}
