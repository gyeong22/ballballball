import 'package:json_annotation/json_annotation.dart';

part 'ticket_verification_dto.g.dart';

/// 티켓 검증 생성 응답
@JsonSerializable()
class TicketVerificationCreateDto {
  final String verificationId;
  final String status;

  const TicketVerificationCreateDto({
    required this.verificationId,
    required this.status,
  });

  factory TicketVerificationCreateDto.fromJson(Map<String, dynamic> json) =>
      _$TicketVerificationCreateDtoFromJson(json);
  Map<String, dynamic> toJson() => _$TicketVerificationCreateDtoToJson(this);
}

/// 티켓 검증 결과 응답
@JsonSerializable()
class TicketVerificationResultDto {
  final String verificationId;
  final String status;
  final String? reasonCode;
  final Map<String, dynamic>? scoresJson;

  const TicketVerificationResultDto({
    required this.verificationId,
    required this.status,
    this.reasonCode,
    this.scoresJson,
  });

  factory TicketVerificationResultDto.fromJson(Map<String, dynamic> json) =>
      _$TicketVerificationResultDtoFromJson(json);
  Map<String, dynamic> toJson() => _$TicketVerificationResultDtoToJson(this);

  /// 검증 승인 여부
  bool get isApproved => status == 'APPROVED';

  /// 검증 거절 여부
  bool get isRejected => status == 'REJECTED';

  /// 리뷰 필요 여부
  bool get needsReview => status == 'REVIEW';

  /// 처리 중 여부
  bool get isProcessing => status == 'PROCESSING';
}
