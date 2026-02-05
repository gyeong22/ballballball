/// 알림 타입
enum NotificationType {
  chatMessage,
  companionApply,
  companionApproved,
  companionEnded,
  communityComment,
  communityReaction,
  balanceResult,
  unknown;

  /// API 문자열에서 변환
  static NotificationType fromString(String value) {
    return switch (value) {
      'CHAT_MESSAGE' => NotificationType.chatMessage,
      'COMPANION_APPLY' => NotificationType.companionApply,
      'COMPANION_APPROVED' => NotificationType.companionApproved,
      'COMPANION_ENDED' => NotificationType.companionEnded,
      'COMMUNITY_COMMENT' => NotificationType.communityComment,
      'COMMUNITY_REACTION' => NotificationType.communityReaction,
      'BALANCE_RESULT' => NotificationType.balanceResult,
      _ => NotificationType.unknown,
    };
  }

  /// 표시용 이름
  String get displayName {
    return switch (this) {
      NotificationType.chatMessage => '채팅',
      NotificationType.companionApply => '동행 신청',
      NotificationType.companionApproved => '동행 승인',
      NotificationType.companionEnded => '동행 종료',
      NotificationType.communityComment => '댓글',
      NotificationType.communityReaction => '반응',
      NotificationType.balanceResult => '밸런스 결과',
      NotificationType.unknown => '알림',
    };
  }

  /// 아이콘 이름 (Material Icons)
  String get iconName {
    return switch (this) {
      NotificationType.chatMessage => 'chat_bubble_outline',
      NotificationType.companionApply => 'person_add_outlined',
      NotificationType.companionApproved => 'check_circle_outline',
      NotificationType.companionEnded => 'event_busy_outlined',
      NotificationType.communityComment => 'comment_outlined',
      NotificationType.communityReaction => 'favorite_border',
      NotificationType.balanceResult => 'poll_outlined',
      NotificationType.unknown => 'notifications_outlined',
    };
  }
}
