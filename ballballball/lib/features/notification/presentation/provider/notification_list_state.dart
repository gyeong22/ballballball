import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/notification_entity.dart';

part 'notification_list_state.freezed.dart';

/// 알림 목록 상태
@freezed
class NotificationListState with _$NotificationListState {
  /// 초기 상태
  const factory NotificationListState.initial() = _Initial;

  /// 로딩 중
  const factory NotificationListState.loading() = _Loading;

  /// 로드 완료
  const factory NotificationListState.loaded({
    required List<NotificationEntity> notifications,
    required bool hasMore,
    int? nextCursor,
  }) = _Loaded;

  /// 더 불러오는 중
  const factory NotificationListState.loadingMore({
    required List<NotificationEntity> notifications,
  }) = _LoadingMore;

  /// 에러 발생
  const factory NotificationListState.error(String message) = _Error;

  /// 비어있음
  const factory NotificationListState.empty() = _Empty;
}
