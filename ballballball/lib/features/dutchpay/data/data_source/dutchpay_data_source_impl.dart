import 'package:dio/dio.dart';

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

class DutchpayDataSourceImpl implements DutchpayDataSource {
  final Dio _dio;

  const DutchpayDataSourceImpl(this._dio);

  @override
  Future<DutchpayCreateResponseDto> createDutchpay({
    required int companionId,
    required DutchpayCreateRequestDto request,
  }) async {
    // payments 배열의 중첩 객체를 올바른 JSON으로 변환
    final requestData = {
      'title': request.title,
      'expiresAt': request.expiresAt,
      'payments': request.payments.map((p) => p.toJson()).toList(),
    };
    final response = await _dio.post(
      '/api/v1/companions/$companionId/dutchpays',
      data: requestData,
    );
    final data = _extractData(response.data);
    return DutchpayCreateResponseDto.fromJson(data);
  }

  @override
  Future<List<DutchpaySummaryResponseDto>> fetchDutchpayList() async {
    final response = await _dio.get('/api/v1/dutchpays');
    final data = _extractData(response.data);
    final list = data['dutchpays'] as List<dynamic>? ?? data as List<dynamic>;
    return list
        .map((e) => DutchpaySummaryResponseDto.fromJson(
              _normalizeSummary(e as Map<String, dynamic>),
            ))
        .toList();
  }

  @override
  Future<DutchpayDetailResponseDto> fetchDutchpayDetail({
    required int dutchpayId,
  }) async {
    final response = await _dio.get('/api/v1/dutchpays/$dutchpayId');
    final data = _extractData(response.data);
    return DutchpayDetailResponseDto.fromJson(
      _normalizeDetail(data),
    );
  }

  @override
  Future<DutchpayPrepareResponseDto> preparePayment({
    required int dutchpayId,
  }) async {
    final response = await _dio.post(
      '/api/v1/dutchpays/$dutchpayId/payments/prepare',
    );
    final data = _extractData(response.data);
    return DutchpayPrepareResponseDto.fromJson(data);
  }

  @override
  Future<DutchpayConfirmResponseDto> confirmPayment({
    required int dutchpayId,
    required DutchpayConfirmRequestDto request,
  }) async {
    final response = await _dio.post(
      '/api/v1/dutchpays/$dutchpayId/payments/confirm',
      data: request.toJson(),
    );
    final data = _extractData(response.data);
    return DutchpayConfirmResponseDto.fromJson(data);
  }

  @override
  Future<DutchpayCancelResponseDto> cancelDutchpay({
    required int dutchpayId,
    required DutchpayCancelRequestDto request,
  }) async {
    final response = await _dio.post(
      '/api/v1/dutchpays/$dutchpayId/cancel',
      data: request.toJson(),
    );
    final data = _extractData(response.data);
    return DutchpayCancelResponseDto.fromJson(data);
  }

  @override
  Future<DutchpayRefundSummaryDto> retryRefund({
    required int dutchpayId,
    required DutchpayCancelRequestDto request,
  }) async {
    final response = await _dio.post(
      '/api/v1/dutchpays/$dutchpayId/refunds/retry',
      data: request.toJson(),
    );
    final data = _extractData(response.data);
    return DutchpayRefundSummaryDto.fromJson(data);
  }

  @override
  Future<DutchpayNotificationResponseDto> sendNotification({
    required int dutchpayId,
    required DutchpayNotificationRequestDto request,
  }) async {
    final response = await _dio.post(
      '/api/v1/dutchpays/$dutchpayId/notification',
      data: request.toJson(),
    );
    final data = _extractData(response.data);
    return DutchpayNotificationResponseDto.fromJson(data);
  }

  /// API 응답에서 data 필드 추출
  /// 응답 형식: { success, code, message, data }
  Map<String, dynamic> _extractData(dynamic responseData) {
    if (responseData is Map<String, dynamic>) {
      if (responseData.containsKey('data') && responseData['data'] != null) {
        final data = responseData['data'];
        if (data is Map<String, dynamic>) return data;
        if (data is List) return {'dutchpays': data};
      }
      return responseData;
    }
    throw StateError('Unexpected response format.');
  }

  Map<String, dynamic> _normalizeSummary(Map<String, dynamic> json) {
    final normalized = Map<String, dynamic>.from(json);
    normalized['dutchpayId'] = _toInt(json['dutchpayId']);
    normalized['totalAmount'] = _toInt(json['totalAmount']);
    normalized['myAmount'] = _toInt(json['myAmount']);
    normalized['paidCount'] = _toInt(json['paidCount']);
    normalized['totalCount'] = _toInt(json['totalCount']);
    normalized['status'] = json['status'] ?? 'PROCEEDING';
    normalized['myPaymentStatus'] = json['myPaymentStatus'] ?? 'READY';
    normalized['title'] = json['title'] ?? '';
    normalized['createdAt'] = json['createdAt'] ?? '';
    return normalized;
  }

  Map<String, dynamic> _normalizeDetail(Map<String, dynamic> json) {
    final normalized = Map<String, dynamic>.from(json);
    normalized['dutchpayId'] = _toInt(json['dutchpayId']);
    normalized['companionId'] = _toInt(json['companionId']);
    normalized['createdBy'] = _toInt(json['createdBy']);
    normalized['totalAmount'] = _toInt(json['totalAmount']);
    normalized['status'] = json['status'] ?? 'PROCEEDING';
    normalized['title'] = json['title'] ?? '';
    normalized['createdAt'] = json['createdAt'] ?? '';

    final progress = json['progress'] as Map<String, dynamic>? ?? {};
    normalized['progress'] = {
      'paidCount': _toInt(progress['paidCount']),
      'totalCount': _toInt(progress['totalCount']),
      'paidAmount': _toInt(progress['paidAmount']),
    };

    final splits = (json['splits'] as List<dynamic>? ?? [])
        .map((e) => e as Map<String, dynamic>)
        .map((e) => {
              'userId': _toInt(e['userId']),
              'amount': _toInt(e['amount']),
            })
        .toList();
    normalized['splits'] = splits;

    final payments = (json['payments'] as List<dynamic>? ?? [])
        .map((e) => e as Map<String, dynamic>)
        .map((e) => {
              'userId': _toInt(e['userId']),
              'status': e['status'] ?? 'READY',
              'approvedAt': e['approvedAt'],
            })
        .toList();
    normalized['payments'] = payments;

    final me = json['me'] as Map<String, dynamic>? ?? {};
    normalized['me'] = {
      'userId': _toInt(me['userId']),
      'amount': _toInt(me['amount']),
      'status': me['status'] ?? 'READY',
    };

    return normalized;
  }

  int _toInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value.toString()) ?? 0;
  }
}
