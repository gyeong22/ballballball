import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entity/application_detail_entity.dart';
import '../../domain/entity/join_request_entity.dart';

part 'join_requests_state.freezed.dart';

/// 가입 요청 목록 State
@freezed
class JoinRequestsState with _$JoinRequestsState {
  /// 초기 상태
  const factory JoinRequestsState.initial() = _Initial;

  /// 로딩 중
  const factory JoinRequestsState.loading() = _Loading;

  /// 로드 완료
  const factory JoinRequestsState.loaded({
    required List<JoinRequestEntity> requests,
    @Default(false) bool isProcessing,
    ApplicationDetailEntity? selectedDetail,
  }) = _Loaded;

  /// 에러
  const factory JoinRequestsState.error({
    required String message,
  }) = _Error;

  /// 빈 목록
  const factory JoinRequestsState.empty() = _Empty;
}
