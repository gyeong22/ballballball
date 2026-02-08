import 'package:riverpod/riverpod.dart';

import '../../domain/entity/community_post_create_entity.dart';
import '../../domain/entity/community_post_entity.dart';
import '../../domain/entity/community_post_update_entity.dart';
import '../community_list/community_list_provider.dart';
import 'community_create_state.dart';

final communityCreateNotifierProvider =
NotifierProvider<CommunityCreateNotifier, CommunityCreateState>(
  CommunityCreateNotifier.new,
);

class CommunityCreateNotifier extends Notifier<CommunityCreateState> {
  static const int _maxImages = 5;

  @override
  CommunityCreateState build() {
    return CommunityCreateState(
      blocks: [TextBlock('')],
    );
  }

  void initializeFromPost(CommunityPostEntity post) {
    final blocks = <ContentBlock>[TextBlock(post.content)];
    for (final image in post.images) {
      // 기존 이미지 URL을 S3 key로 변환
      final key = _extractKeyFromUrl(image);
      print('[DEBUG] initializeFromPost - original: $image, key: $key');
      blocks.add(ImageBlock(key));
      blocks.add(TextBlock(''));
    }

    state = state.copyWith(
      postId: post.id,
      isEditMode: true,
      title: post.title,
      categoryId: post.categoryId,
      blocks: blocks.isNotEmpty ? blocks : [TextBlock('')],
      activeBlockIndex: 0,
      errorMessage: null,
    );
  }

  /// 전체 URL에서 S3 key를 추출 (수정 시 기존 이미지 유지용)
  String _extractKeyFromUrl(String url) {
    // 이미 key 형태인 경우 (http로 시작하지 않음)
    if (!url.startsWith('http')) {
      return url;
    }

    try {
      final uri = Uri.parse(url);
      // path에서 맨 앞 '/' 제거
      var path = uri.path;
      if (path.startsWith('/')) {
        path = path.substring(1);
      }
      // path가 비어있지 않으면 반환
      if (path.isNotEmpty) {
        return path;
      }
    } catch (_) {
      // URI 파싱 실패
    }

    // URL에서 key 추출 시도 (post/로 시작하는 부분)
    final regex = RegExp(r'(post/[^?]+)');
    final match = regex.firstMatch(url);
    if (match != null) {
      return match.group(1)!;
    }

    // 추출 실패 시 원본 반환
    return url;
  }

  void updateTitle(String value) {
    state = state.copyWith(title: value, errorMessage: null);
  }

  void updateBlockText(int blockIndex, String text) {
    final newBlocks = List<ContentBlock>.from(state.blocks);
    if (blockIndex >= 0 && blockIndex < newBlocks.length) {
      final block = newBlocks[blockIndex];
      if (block is TextBlock) {
        newBlocks[blockIndex] = TextBlock(text);
        state = state.copyWith(blocks: newBlocks, errorMessage: null);
      }
    }
  }

  void setActiveBlock(int index) {
    state = state.copyWith(activeBlockIndex: index);
  }

  void appendImage(String imagePath) {
    if (state.images.length >= _maxImages) {
      state = state.copyWith(errorMessage: '사진은 최대 5장까지 등록할 수 있어요.');
      return;
    }
    final newBlocks = List<ContentBlock>.from(state.blocks);
    newBlocks.add(ImageBlock(imagePath));
    state = state.copyWith(blocks: newBlocks);
  }

  void insertImageAfterBlock(int blockIndex, String imagePath, {int cursorPosition = -1}) {
    if (state.images.length >= _maxImages) {
      state = state.copyWith(errorMessage: '사진은 최대 5장까지 등록할 수 있어요.');
      return;
    }

    final newBlocks = List<ContentBlock>.from(state.blocks);

    if (blockIndex < 0 || blockIndex >= newBlocks.length) {
      newBlocks.add(ImageBlock(imagePath));
      newBlocks.add(TextBlock(''));
      state = state.copyWith(
        blocks: newBlocks,
        activeBlockIndex: newBlocks.length - 1,
      );
      return;
    }

    final currentBlock = newBlocks[blockIndex];

    if (currentBlock is TextBlock) {
      final text = currentBlock.text;
      final pos = (cursorPosition >= 0 && cursorPosition <= text.length)
          ? cursorPosition
          : text.length;

      final textBefore = text.substring(0, pos);
      final textAfter = text.substring(pos);

      newBlocks[blockIndex] = TextBlock(textBefore);
      newBlocks.insert(blockIndex + 1, ImageBlock(imagePath));
      newBlocks.insert(blockIndex + 2, TextBlock(textAfter));

      state = state.copyWith(
        blocks: newBlocks,
        activeBlockIndex: blockIndex + 2,
      );
    } else {
      newBlocks.insert(blockIndex + 1, ImageBlock(imagePath));
      newBlocks.insert(blockIndex + 2, TextBlock(''));

      state = state.copyWith(
        blocks: newBlocks,
        activeBlockIndex: blockIndex + 2,
      );
    }
  }

  void removeBlock(int blockIndex) {
    if (state.blocks.length <= 1) return;

    final newBlocks = List<ContentBlock>.from(state.blocks);
    if (blockIndex >= 0 && blockIndex < newBlocks.length) {
      final block = newBlocks[blockIndex];
      if (block is ImageBlock) {
        newBlocks.removeAt(blockIndex);

        if (blockIndex > 0 &&
            blockIndex < newBlocks.length &&
            newBlocks[blockIndex - 1] is TextBlock &&
            newBlocks[blockIndex] is TextBlock) {
          final prevText = (newBlocks[blockIndex - 1] as TextBlock).text;
          final nextText = (newBlocks[blockIndex] as TextBlock).text;
          newBlocks[blockIndex - 1] = TextBlock(prevText + nextText);
          newBlocks.removeAt(blockIndex);
        }

        state = state.copyWith(
          blocks: newBlocks,
          activeBlockIndex: (blockIndex - 1).clamp(0, newBlocks.length - 1),
        );
      }
    }
  }

  void updateCategory(int categoryId) {
    state = state.copyWith(categoryId: categoryId);
  }

  void reset() {
    state = CommunityCreateState(
      blocks: [TextBlock('')],
    );
  }

  Future<bool> submit() async {
    if (state.isSubmitting) {
      return false;
    }

    final title = state.title.trim();
    final content = state.content.trim();

    if (title.isEmpty) {
      state = state.copyWith(errorMessage: '제목을 입력해주세요.');
      return false;
    }
    if (content.isEmpty) {
      state = state.copyWith(errorMessage: '내용을 입력해주세요.');
      return false;
    }

    state = state.copyWith(isSubmitting: true, errorMessage: null);

    try {
      if (state.isEditMode && state.postId != null) {
        final payload = CommunityPostUpdateEntity(
          categoryId: state.categoryId,
          title: title,
          content: content,
          images: state.images,
        );
        await ref
            .read(communityUseCaseProvider)
            .updatePost(state.postId!, payload);
      } else {
        final payload = CommunityPostCreateEntity(
          categoryId: state.categoryId,
          title: title,
          content: content,
          images: state.images,
        );
        await ref.read(communityUseCaseProvider).createPost(payload);
      }
      state = state.copyWith(isSubmitting: false);
      await ref
          .read(communityListNotifierProvider.notifier)
          .loadPosts(refresh: true);
      return true;
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: e.toString(),
      );
      return false;
    }
  }
}
