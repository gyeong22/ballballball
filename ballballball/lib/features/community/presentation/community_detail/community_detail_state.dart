import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entity/community_comment_entity.dart';
import '../../domain/entity/community_post_entity.dart';

part 'community_detail_state.freezed.dart';

@freezed
class CommunityDetailState with _$CommunityDetailState {
  const factory CommunityDetailState({
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingCommentsMore,
    CommunityPostEntity? post,
    @Default([]) List<CommunityCommentEntity> comments,
    String? commentsNextCursor,
    @Default(false) bool commentsHasMore,
    String? errorMessage,
  }) = _CommunityDetailState;
}
