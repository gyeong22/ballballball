import 'package:freezed_annotation/freezed_annotation.dart';

part 'community_create_state.freezed.dart';

/// 콘텐츠 블록 (텍스트 또는 이미지)
@freezed
sealed class ContentBlock with _$ContentBlock {
  const factory ContentBlock.text(String text) = TextBlock;
  const factory ContentBlock.image(String path) = ImageBlock;
}

/// 게시글 작성 상태 (Form State 패턴)
@freezed
class CommunityCreateState with _$CommunityCreateState {
  const CommunityCreateState._();

  const factory CommunityCreateState({
    int? postId,
    @Default(false) bool isEditMode,
    @Default('') String title,
    @Default('free') String category,
    @Default([]) List<ContentBlock> blocks,
    @Default(0) int activeBlockIndex,
    @Default(false) bool isSubmitting,
    String? errorMessage,
  }) = _CommunityCreateState;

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
