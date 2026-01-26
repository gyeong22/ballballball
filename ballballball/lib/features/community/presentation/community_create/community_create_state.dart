/// 콘텐츠 블록 (텍스트 또는 이미지)
sealed class ContentBlock {}

class TextBlock extends ContentBlock {
  final String text;
  TextBlock(this.text);
}

class ImageBlock extends ContentBlock {
  final String path;
  ImageBlock(this.path);
}

/// 게시글 작성 상태 (Form State 패턴)
class CommunityCreateState {
  final int? postId;
  final bool isEditMode;
  final String title;
  final String category;
  final List<ContentBlock> blocks;
  final int activeBlockIndex;
  final bool isSubmitting;
  final String? errorMessage;

  const CommunityCreateState({
    this.postId,
    this.isEditMode = false,
    this.title = '',
    this.category = 'free',
    this.blocks = const [],
    this.activeBlockIndex = 0,
    this.isSubmitting = false,
    this.errorMessage,
  });

  CommunityCreateState copyWith({
    int? postId,
    bool? isEditMode,
    String? title,
    String? category,
    List<ContentBlock>? blocks,
    int? activeBlockIndex,
    bool? isSubmitting,
    String? errorMessage,
  }) {
    return CommunityCreateState(
      postId: postId ?? this.postId,
      isEditMode: isEditMode ?? this.isEditMode,
      title: title ?? this.title,
      category: category ?? this.category,
      blocks: blocks ?? this.blocks,
      activeBlockIndex: activeBlockIndex ?? this.activeBlockIndex,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      errorMessage: errorMessage,
    );
  }

  /// 텍스트 블록들의 내용을 합친 문자열
  String get content {
    return blocks
        .whereType<TextBlock>()
        .map((b) => b.text)
        .join('\n');
  }

  /// 이미지 블록들의 경로 목록
  List<String> get images {
    return blocks
        .whereType<ImageBlock>()
        .map((b) => b.path)
        .toList();
  }

  /// 제출 가능 여부
  bool get canSubmit {
    return title.trim().isNotEmpty &&
        content.trim().isNotEmpty &&
        !isSubmitting;
  }
}
