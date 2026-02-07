import '../dto/request/cancel/dutchpay_cancel_request_dto.dart';
import '../dto/request/confirm/dutchpay_confirm_request_dto.dart';
import '../dto/request/create/dutchpay_create_request_dto.dart';
import '../dto/request/notification/dutchpay_notification_request_dto.dart';
import '../dto/response/cancel/dutchpay_cancel_response_dto.dart';
import '../dto/response/confirm/dutchpay_confirm_response_dto.dart';
import '../dto/response/create/dutchpay_create_response_dto.dart';
import '../dto/response/detail/dutchpay_detail_response_dto.dart';
import '../dto/response/notification/dutchpay_notification_response_dto.dart';
import '../dto/response/prepare/dutchpay_prepare_response_dto.dart';
import '../dto/response/summary/dutchpay_summary_response_dto.dart';
import 'dutchpay_data_source.dart';

/// 더치페이 Mock DataSource
///
/// API 연동 전 화면 개발/테스트용 목 데이터 제공.
class MockDutchpayDataSource implements DutchpayDataSource {
  int _nextDutchpayId = 102;
  int _orderSeq = 1;

  // 상태를 가지는 mock 저장소
  final List<DutchpaySummaryResponseDto> _dutchpayList = [
    const DutchpaySummaryResponseDto(
      dutchpayId: 101,
      title: '치킨 더치페이',
      totalAmount: 58000,
      status: 'PROCEEDING',
      expiresAt: '2026-02-01T14:00:00+09:00',
      createdAt: '2026-01-27T14:33:00+09:00',
      myAmount: 10000,
      myPaymentStatus: 'READY',
      paidCount: 2,
      totalCount: 3,
    ),
  ];

  // 상세 정보 저장소
  final Map<int, DutchpayDetailResponseDto> _detailMap = {};

  @override
  Future<DutchpayCreateResponseDto> createDutchpay({
    required int companionId,
    required DutchpayCreateRequestDto request,
  }) async {
    await _simulateDelay();

    final totalAmount = request.payments.fold<int>(
      0,
      (sum, p) => sum + p.amount,
    );
    final now = DateTime.now().toIso8601String();
    final id = _nextDutchpayId++;

    _dutchpayList.add(DutchpaySummaryResponseDto(
      dutchpayId: id,
      title: request.title,
      totalAmount: totalAmount,
      status: 'PROCEEDING',
      expiresAt: request.expiresAt,
      createdAt: now,
      myAmount: request.payments.first.amount,
      myPaymentStatus: 'READY',
      paidCount: 0,
      totalCount: request.payments.length,
    ));

    // 상세 정보도 저장
    final firstUserId = request.payments.first.userId;
    _detailMap[id] = DutchpayDetailResponseDto(
      dutchpayId: id,
      companionId: companionId,
      createdBy: firstUserId,
      title: request.title,
      totalAmount: totalAmount,
      status: 'PROCEEDING',
      expiresAt: request.expiresAt,
      createdAt: now,
      progress: DutchpayProgressDto(
        paidCount: 0,
        totalCount: request.payments.length,
        paidAmount: 0,
      ),
      splits: request.payments
          .map((p) => DutchpaySplitDto(userId: p.userId, amount: p.amount))
          .toList(),
      payments: request.payments
          .map((p) => DutchpayPaymentDto(userId: p.userId, status: 'READY'))
          .toList(),
      me: DutchpayMeDto(
        userId: firstUserId,
        amount: request.payments.first.amount,
        status: 'READY',
      ),
    );

    return DutchpayCreateResponseDto(
      dutchpayId: id,
      status: 'PROCEEDING',
      totalAmount: totalAmount,
      expiresAt: request.expiresAt,
      createdAt: now,
    );
  }

  @override
  Future<List<DutchpaySummaryResponseDto>> fetchDutchpayList() async {
    await _simulateDelay();
    return List.unmodifiable(_dutchpayList);
  }

  @override
  Future<DutchpayDetailResponseDto> fetchDutchpayDetail({
    required int dutchpayId,
  }) async {
    await _simulateDelay();

    // 저장된 상세 정보가 있으면 반환
    if (_detailMap.containsKey(dutchpayId)) {
      return _detailMap[dutchpayId]!;
    }

    // 기본 더치페이(ID: 101)의 하드코딩 데이터
    return const DutchpayDetailResponseDto(
      dutchpayId: 101,
      companionId: 55,
      createdBy: 3,
      title: '치킨 더치페이',
      totalAmount: 58000,
      status: 'PROCEEDING',
      expiresAt: '2026-02-01T14:00:00+09:00',
      createdAt: '2026-01-27T14:33:00+09:00',
      progress: DutchpayProgressDto(
        paidCount: 2,
        totalCount: 3,
        paidAmount: 25000,
      ),
      splits: [
        DutchpaySplitDto(userId: 3, amount: 10000),
        DutchpaySplitDto(userId: 7, amount: 15000),
        DutchpaySplitDto(userId: 9, amount: 33000),
      ],
      payments: [
        DutchpayPaymentDto(userId: 3, status: 'READY'),
        DutchpayPaymentDto(userId: 7, status: 'DONE'),
        DutchpayPaymentDto(userId: 9, status: 'DONE'),
      ],
      me: DutchpayMeDto(userId: 3, amount: 10000, status: 'READY'),
    );
  }

  @override
  Future<DutchpayPrepareResponseDto> preparePayment({
    required int dutchpayId,
  }) async {
    await _simulateDelay();

    // 저장된 상세 정보에서 내 금액 조회
    int amount;
    if (_detailMap.containsKey(dutchpayId)) {
      amount = _detailMap[dutchpayId]!.me.amount;
    } else if (dutchpayId == 101) {
      // 기본 더치페이(ID: 101)의 하드코딩 금액
      amount = 10000;
    } else {
      // 알 수 없는 ID - 상세 조회해서 가져오기
      final detail = await fetchDutchpayDetail(dutchpayId: dutchpayId);
      amount = detail.me.amount;
    }

    final orderId = 'DP-$dutchpayId-3-${_orderSeq++}';
    return DutchpayPrepareResponseDto(
      orderId: orderId,
      amount: amount,
    );
  }

  @override
  Future<DutchpayConfirmResponseDto> confirmPayment({
    required int dutchpayId,
    required DutchpayConfirmRequestDto request,
  }) async {
    await _simulateDelay();

    return DutchpayConfirmResponseDto(
      paymentStatus: 'DONE',
      dutchpayStatus: 'PROCEEDING',
      approvedAt: DateTime.now().toIso8601String(),
    );
  }

  @override
  Future<DutchpayCancelResponseDto> cancelDutchpay({
    required int dutchpayId,
    required DutchpayCancelRequestDto request,
  }) async {
    await _simulateDelay();

    // 목록에서 해당 더치페이 상태 업데이트
    final listIndex = _dutchpayList.indexWhere((d) => d.dutchpayId == dutchpayId);
    int targetCount = 0;
    if (listIndex != -1) {
      final old = _dutchpayList[listIndex];
      targetCount = old.paidCount; // 이미 결제한 인원 수
      _dutchpayList[listIndex] = DutchpaySummaryResponseDto(
        dutchpayId: old.dutchpayId,
        title: old.title,
        totalAmount: old.totalAmount,
        status: 'CANCELED',
        expiresAt: old.expiresAt,
        createdAt: old.createdAt,
        myAmount: old.myAmount,
        myPaymentStatus: old.myPaymentStatus,
        paidCount: old.paidCount,
        totalCount: old.totalCount,
      );
    }

    // 상세 정보도 업데이트
    if (_detailMap.containsKey(dutchpayId)) {
      final old = _detailMap[dutchpayId]!;
      targetCount = old.payments.where((p) => p.status == 'DONE').length;
      _detailMap[dutchpayId] = DutchpayDetailResponseDto(
        dutchpayId: old.dutchpayId,
        companionId: old.companionId,
        createdBy: old.createdBy,
        title: old.title,
        totalAmount: old.totalAmount,
        status: 'CANCELED',
        expiresAt: old.expiresAt,
        createdAt: old.createdAt,
        progress: old.progress,
        splits: old.splits,
        payments: old.payments,
        me: old.me,
      );
    }

    return DutchpayCancelResponseDto(
      dutchpayId: dutchpayId,
      status: 'CANCELED',
      refundSummary: DutchpayRefundSummaryDto(
        targetCount: targetCount,
        canceledCount: targetCount,
        failedCount: 0,
      ),
    );
  }

  @override
  Future<DutchpayRefundSummaryDto> retryRefund({
    required int dutchpayId,
    required DutchpayCancelRequestDto request,
  }) async {
    await _simulateDelay();

    return const DutchpayRefundSummaryDto(
      targetCount: 1,
      canceledCount: 1,
      failedCount: 0,
    );
  }

  @override
  Future<DutchpayNotificationResponseDto> sendNotification({
    required int dutchpayId,
    required DutchpayNotificationRequestDto request,
  }) async {
    await _simulateDelay();

    // Mock 응답 생성
    return DutchpayNotificationResponseDto(
      chatMessageId: 999,
      companionId: 55,
      content: request.message ?? '정산 해주세요',
      sendAt: DateTime.now().toIso8601String(),
    );
  }

  Future<void> _simulateDelay() =>
      Future.delayed(const Duration(milliseconds: 300));
}
