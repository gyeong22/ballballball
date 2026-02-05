import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entity/ticket_entity.dart';

part 'ticket_state.freezed.dart';

/// 티켓 목록 상태
@freezed
class TicketListState with _$TicketListState {
  /// 초기 상태
  const factory TicketListState.initial() = TicketListStateInitial;

  /// 로딩 중
  const factory TicketListState.loading() = TicketListStateLoading;

  /// 로드 완료
  const factory TicketListState.loaded({
    required List<TicketEntity> tickets,
  }) = TicketListStateLoaded;

  /// 에러
  const factory TicketListState.error({
    required String message,
  }) = TicketListStateError;

  /// 빈 상태
  const factory TicketListState.empty() = TicketListStateEmpty;
}

/// 티켓 상세 상태
@freezed
class TicketDetailState with _$TicketDetailState {
  /// 초기 상태
  const factory TicketDetailState.initial() = TicketDetailStateInitial;

  /// 로딩 중
  const factory TicketDetailState.loading() = TicketDetailStateLoading;

  /// 로드 완료
  const factory TicketDetailState.loaded({
    required TicketEntity ticket,
  }) = TicketDetailStateLoaded;

  /// 에러
  const factory TicketDetailState.error({
    required String message,
  }) = TicketDetailStateError;
}
