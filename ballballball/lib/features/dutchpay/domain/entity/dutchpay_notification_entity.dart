/// 더치페이 알림 전송 결과 Entity
class DutchpayNotificationEntity {
  final int chatMessageId;
  final int companionId;
  final String content;
  final String sentAt;

  const DutchpayNotificationEntity({
    required this.chatMessageId,
    required this.companionId,
    required this.content,
    required this.sentAt,
  });
}
