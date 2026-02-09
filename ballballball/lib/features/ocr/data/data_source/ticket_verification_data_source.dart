import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/dio_provider.dart';
import '../dto/ocr_result_dto.dart';
import '../dto/ticket_verification_dto.dart';

/// 티켓 검증 데이터 소스
abstract class TicketVerificationDataSource {
  /// 검증 시작
  Future<TicketVerificationCreateDto> startVerification(String imageUrl);

  /// OCR 결과 제출
  Future<TicketVerificationResultDto> submitOcrResult(
    String verificationId,
    OcrResultDto ocrResult,
  );

  /// 검증 결과 조회
  Future<TicketVerificationResultDto> getVerification(String verificationId);
}

/// 티켓 검증 데이터 소스 구현체
class TicketVerificationDataSourceImpl implements TicketVerificationDataSource {
  final Dio _dio;

  TicketVerificationDataSourceImpl(this._dio);

  @override
  Future<TicketVerificationCreateDto> startVerification(String imageUrl) async {
    try {
      final response = await _dio.post(
        '/api/v1/tickets/verifications',
        queryParameters: {'imageUrl': imageUrl},
      );

      final data = _extractData(response.data);
      return TicketVerificationCreateDto.fromJson(data);
    } catch (e) {
      debugPrint('검증 시작 오류: $e');
      rethrow;
    }
  }

  @override
  Future<TicketVerificationResultDto> submitOcrResult(
    String verificationId,
    OcrResultDto ocrResult,
  ) async {
    try {
      final response = await _dio.post(
        '/api/v1/tickets/verifications/$verificationId/result',
        data: ocrResult.toJson(),
      );

      final data = _extractData(response.data);
      return TicketVerificationResultDto.fromJson(data);
    } catch (e) {
      debugPrint('OCR 결과 제출 오류: $e');
      rethrow;
    }
  }

  @override
  Future<TicketVerificationResultDto> getVerification(String verificationId) async {
    try {
      final response = await _dio.get(
        '/api/v1/tickets/verifications/$verificationId',
      );

      final data = _extractData(response.data);
      return TicketVerificationResultDto.fromJson(data);
    } catch (e) {
      debugPrint('검증 결과 조회 오류: $e');
      rethrow;
    }
  }

  Map<String, dynamic> _extractData(dynamic responseData) {
    if (responseData is Map<String, dynamic>) {
      final data = responseData['data'];
      if (data is Map<String, dynamic>) return data;
      return responseData;
    }
    throw StateError('Unexpected response format');
  }
}

/// 티켓 검증 데이터 소스 Provider
final ticketVerificationDataSourceProvider = Provider<TicketVerificationDataSource>((ref) {
  final dio = ref.watch(dioProvider);
  return TicketVerificationDataSourceImpl(dio);
});
