import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entity/community_post_entity.dart';

part 'community_list_state.freezed.dart';

enum PostSort { latest, hot }

@freezed
class CommunityListState with _$CommunityListState {
  const factory CommunityListState({
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingMore,
    @Default(false) bool isInitialized,
    @Default([]) List<CommunityPostEntity> posts,
    String? nextCursor,
    @Default(true) bool hasMore,
    String? errorMessage,
    @Default(PostSort.latest) PostSort sort,
  }) = _CommunityListState;
}
