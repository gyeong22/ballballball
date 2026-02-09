/// 밸런스 게임 엔티티
class BalanceGameEntity {
  final int postId;
  final String question;
  final String optionA;
  final String optionB;
  final int countA;
  final int countB;
  final String? myChoice;
  final DateTime? expiredAt;

  const BalanceGameEntity({
    required this.postId,
    required this.question,
    required this.optionA,
    required this.optionB,
    required this.countA,
    required this.countB,
    this.myChoice,
    this.expiredAt,
  });

  /// 총 투표 수
  int get totalCount => countA + countB;

  /// A 선택 비율 (0~100)
  double get percentA => totalCount > 0 ? (countA / totalCount) * 100 : 50;

  /// B 선택 비율 (0~100)
  double get percentB => totalCount > 0 ? (countB / totalCount) * 100 : 50;

  /// 이미 투표했는지 여부
  bool get hasVoted => myChoice != null;

  /// 만료 여부
  bool get isExpired => expiredAt != null && expiredAt!.isBefore(DateTime.now());

  /// 선택지 업데이트
  BalanceGameEntity copyWith({
    int? postId,
    String? question,
    String? optionA,
    String? optionB,
    int? countA,
    int? countB,
    String? myChoice,
    DateTime? expiredAt,
  }) {
    return BalanceGameEntity(
      postId: postId ?? this.postId,
      question: question ?? this.question,
      optionA: optionA ?? this.optionA,
      optionB: optionB ?? this.optionB,
      countA: countA ?? this.countA,
      countB: countB ?? this.countB,
      myChoice: myChoice ?? this.myChoice,
      expiredAt: expiredAt ?? this.expiredAt,
    );
  }
}

/// 밸런스 게임 댓글 엔티티
class BalanceGameCommentEntity {
  final int id;
  final int postId;
  final int userId;
  final String nickname;
  final String content;
  final String? profileImageKey;
  final DateTime createdAt;
  final int likeCount;
  final bool isLiked;
  final bool edited;
  final String? choice;

  const BalanceGameCommentEntity({
    required this.id,
    required this.postId,
    required this.userId,
    required this.nickname,
    required this.content,
    this.profileImageKey,
    required this.createdAt,
    this.likeCount = 0,
    this.isLiked = false,
    this.edited = false,
    this.choice,
  });

  BalanceGameCommentEntity copyWith({
    int? id,
    int? postId,
    int? userId,
    String? nickname,
    String? content,
    String? profileImageKey,
    DateTime? createdAt,
    int? likeCount,
    bool? isLiked,
    bool? edited,
    String? choice,
  }) {
    return BalanceGameCommentEntity(
      id: id ?? this.id,
      postId: postId ?? this.postId,
      userId: userId ?? this.userId,
      nickname: nickname ?? this.nickname,
      content: content ?? this.content,
      profileImageKey: profileImageKey ?? this.profileImageKey,
      createdAt: createdAt ?? this.createdAt,
      likeCount: likeCount ?? this.likeCount,
      isLiked: isLiked ?? this.isLiked,
      edited: edited ?? this.edited,
      choice: choice ?? this.choice,
    );
  }
}
