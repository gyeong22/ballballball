package com.mandarin.backend.community.service;

import com.mandarin.backend.common.ai.embedding.dto.EmbeddingResult;
import com.mandarin.backend.common.ai.embedding.service.EmbeddingService;
import com.mandarin.backend.community.dto.*;
import com.mandarin.backend.community.entity.*;
import com.mandarin.backend.community.repository.*;
import com.mandarin.backend.companion.dto.UserSummaryResponse;
import com.mandarin.backend.recommendation.repository.PostEmbeddingJdbcRepository;
import com.mandarin.backend.user.entity.User;
import com.mandarin.backend.user.repository.UserRepository;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.security.NoSuchAlgorithmException;
import java.util.*;

@Service
@Slf4j
public class PostServiceImpl implements PostService {

    private static final int PREVIEW_LENGTH = 80;
    private static final String SORT_LATEST = "LATEST";
    private static final String CDN_BASE_URL = "https://cdn.example.com";

    private final PostRepository postRepository;
    private final CategoryRepository categoryRepository;
    private final PostStatsRepository postStatsRepository;
    private final PostMediaRepository postMediaRepository;
    private final PostReactionRepository postReactionRepository;
    private final UserRepository userRepository;
    private final PostEmbeddingJdbcRepository postEmbeddingJdbcRepository;
    private final EmbeddingService embeddingService;

    public PostServiceImpl(
            PostRepository postRepository,
            CategoryRepository categoryRepository,
            PostStatsRepository postStatsRepository,
            PostMediaRepository postMediaRepository,
            PostReactionRepository postReactionRepository,
            UserRepository userRepository,
            PostEmbeddingJdbcRepository postEmbeddingJdbcRepository,
            EmbeddingService embeddingService
    ) {
        this.postRepository = postRepository;
        this.categoryRepository = categoryRepository;
        this.postStatsRepository = postStatsRepository;
        this.postMediaRepository = postMediaRepository;
        this.postReactionRepository = postReactionRepository;
        this.userRepository = userRepository;
        this.postEmbeddingJdbcRepository = postEmbeddingJdbcRepository;
        this.embeddingService = embeddingService;
    }

    @Override
    @Transactional
    public PostDetailResponse createPost(Long authorId, PostCreateRequest request) {
        Category category = categoryRepository.findById(request.getCategoryId())
                .orElseThrow(() -> new IllegalArgumentException("CATEGORY_NOT_FOUND"));

        Post post = Post.of(authorId, category, request.getTitle(), request.getContent(), PostStatus.ACTIVE);
        Post saved = postRepository.save(post);

        List<String> images = normalizeImages(request.getImages());
        saveImages(saved.getId(), images);

        PostStatsResponse stats = PostStatsResponse.of(ensureStats(saved));
        AuthorSummaryResponse author = loadAuthor(authorId);

        List<PostMediaResponse> media = toMediaResponses(
                postMediaRepository.findByPostIdOrderByIdAsc(saved.getId())
        );

        // TODO: embedding 저장
        // 1. embedding 생성
        String text = makeEmebeddingContent(request.getTitle(), request.getContent());
        try {
            EmbeddingResult embeddingResult = embeddingService.embed(text);
            // 2. embedding 저장
            postEmbeddingJdbcRepository.upsertEmbedding(post.getId(), embeddingResult.embedding(), embeddingResult.contentHash());
        } catch (NoSuchAlgorithmException e) {
            log.error("post embedding error: {}", e.getMessage());
        }

        return PostDetailResponse.of(saved, author, media, stats, null);
    }

    @Override
    @Transactional(readOnly = true)
    public PostListResponse listPosts(Long categoryId, Long cursor, int size, String sort) {
        if (sort != null && !SORT_LATEST.equalsIgnoreCase(sort)) {
            throw new IllegalArgumentException("UNSUPPORTED_SORT");
        }
        int limit = size > 0 ? size : 30;

        // ✅ 핵심: nativeQuery status는 String으로 넘긴다 (VARCHAR 컬럼 대응)
        final String activeStatus = PostStatus.ACTIVE.name();

        List<Post> posts;
        if (categoryId == null) {
            posts = (cursor == null)
                    ? postRepository.findActiveWithLimit(activeStatus, limit)
                    : postRepository.findActiveWithCursor(activeStatus, cursor, limit);
        } else {
            posts = (cursor == null)
                    ? postRepository.findActiveWithCategoryLimit(activeStatus, categoryId, limit)
                    : postRepository.findActiveWithCategoryCursor(activeStatus, categoryId, cursor, limit);
        }

        List<Long> authorIds = new ArrayList<>();
        List<Long> postIds = new ArrayList<>();
        for (Post post : posts) {
            authorIds.add(post.getAuthorId());
            postIds.add(post.getId());
        }

        Map<Long, AuthorSummaryResponse> authors = loadAuthors(authorIds);
        Map<Long, String> thumbnailMap = loadThumbnailMap(postIds);

        List<PostListItemResponse> items = new ArrayList<>();
        for (Post post : posts) {
            String preview = preview(post.getContent());
            PostStatsResponse stats = statsForRead(post);
            String thumbnailUrl = thumbnailMap.get(post.getId());
            AuthorSummaryResponse author = authors.get(post.getAuthorId());
            items.add(PostListItemResponse.of(post, preview, thumbnailUrl, author, stats));
        }

        Long nextCursor = posts.isEmpty() ? null : posts.get(posts.size() - 1).getId();
        boolean hasNext = posts.size() == limit;
        return new PostListResponse(items, nextCursor, hasNext);
    }

    @Override
    @Transactional
    public PostDetailResponse getPostDetail(Long postId, Long viewerId) {
        Post post = postRepository.findByIdAndStatusWithCategory(postId, PostStatus.ACTIVE)
                .orElseThrow(() -> new IllegalArgumentException("POST_NOT_FOUND"));

        postStatsRepository.increaseViewCount(postId);
        PostStats statsEntity = postStatsRepository.findById(postId)
                .orElseGet(() -> postStatsRepository.save(PostStats.of(post)));
        PostStatsResponse stats = PostStatsResponse.of(statsEntity);

        List<PostMediaResponse> media = toMediaResponses(
                postMediaRepository.findByPostIdOrderByIdAsc(postId)
        );

        ReactionType myReaction = null;
        if (viewerId != null) {
            Optional<PostReaction> reaction = postReactionRepository.findByPostIdAndUserId(postId, viewerId);
            myReaction = reaction.map(PostReaction::getReactionType).orElse(null);
        }

        AuthorSummaryResponse author = loadAuthor(post.getAuthorId());

        return PostDetailResponse.of(post, author, media, stats, myReaction);
    }

    @Override
    @Transactional
    public PostDetailResponse updatePost(Long authorId, Long postId, PostUpdateRequest request) {
        Post post = postRepository.findById(postId)
                .orElseThrow(() -> new IllegalArgumentException("POST_NOT_FOUND"));
        if (post.getStatus() == PostStatus.DELETED) {
            throw new IllegalArgumentException("POST_DELETED");
        }
        if (!Objects.equals(post.getAuthorId(), authorId)) {
            throw new IllegalArgumentException("FORBIDDEN");
        }

        Category category = null;
        if (request.getCategoryId() != null) {
            category = categoryRepository.findById(request.getCategoryId())
                    .orElseThrow(() -> new IllegalArgumentException("CATEGORY_NOT_FOUND"));
        }

        post.update(request.getTitle(), request.getContent(), category, null);

        handleImagesUpdate(postId, request.getImages());

        PostStatsResponse stats = statsForRead(post);
        AuthorSummaryResponse author = loadAuthor(post.getAuthorId());

        List<PostMediaResponse> media = toMediaResponses(
                postMediaRepository.findByPostIdOrderByIdAsc(postId)
        );
        // TODO: embedding 저장
        // 1. embedding 생성
        String text = makeEmebeddingContent(request.getTitle(), request.getContent());
        try {
            EmbeddingResult embeddingResult = embeddingService.embed(text);
            // 2. embedding 저장
            postEmbeddingJdbcRepository.upsertEmbedding(postId, embeddingResult.embedding(), embeddingResult.contentHash());
        } catch (NoSuchAlgorithmException e) {
            log.error("post embedding error: {}", e.getMessage());
        }

        return PostDetailResponse.of(post, author, media, stats, null);
    }

    private String makeEmebeddingContent(String title, String content) {
        StringBuilder sb = new StringBuilder();

        sb.append("[COMMUNITY_POST]\n")
                .append("제목: ").append(title).append('\n')
                .append("본문: ").append(content);

        return sb.toString().trim();

    }

    @Override
    @Transactional
    public void deletePost(Long authorId, Long postId) {
        Post post = postRepository.findById(postId)
                .orElseThrow(() -> new IllegalArgumentException("POST_NOT_FOUND"));
        if (!Objects.equals(post.getAuthorId(), authorId)) {
            throw new IllegalArgumentException("FORBIDDEN");
        }
        post.markDeleted();
    }

    private String preview(String content) {
        if (content == null) return "";
        if (content.length() <= PREVIEW_LENGTH) return content;
        return content.substring(0, PREVIEW_LENGTH);
    }

    private void saveImages(Long postId, List<String> images) {
        if (images == null || images.isEmpty()) return;
        List<PostMedia> medias = new ArrayList<>();
        for (String key : images) {
            if (key == null || key.isBlank()) continue;
            PostMedia media = PostMedia.of(postId, PostMediaType.IMAGE, key);
            medias.add(media);
        }
        if (!medias.isEmpty()) {
            postMediaRepository.saveAll(medias);
        }
    }

    private void handleImagesUpdate(Long postId, List<String> images) {
        if (images == null) return;
        postMediaRepository.deleteByPostId(postId);
        List<String> normalized = normalizeImages(images);
        saveImages(postId, normalized);
    }

    private List<String> normalizeImages(List<String> images) {
        if (images == null) return null;
        List<String> result = new ArrayList<>();
        for (String key : images) {
            if (key == null || key.isBlank()) continue;
            result.add(key);
        }
        return result;
    }

    private PostStats ensureStats(Post post) {
        PostStats stats = post.getStats();
        if (stats != null) return stats;
        return postStatsRepository.findById(post.getId())
                .orElseGet(() -> postStatsRepository.save(PostStats.of(post)));
    }

    private PostStatsResponse statsForRead(Post post) {
        PostStats stats = post.getStats();
        if (stats != null) return PostStatsResponse.of(stats);
        return postStatsRepository.findById(post.getId())
                .map(PostStatsResponse::of)
                .orElseGet(PostStatsResponse::empty);
    }

    private List<PostMediaResponse> toMediaResponses(List<PostMedia> medias) {
        List<PostMediaResponse> result = new ArrayList<>();
        for (PostMedia media : medias) {
            PostMediaType type = media.getMediaType();
            String url = toMediaUrl(media.getMediaKey());
            result.add(PostMediaResponse.of(media.getId(), type, url));
        }
        return result;
    }

    private String toMediaUrl(String mediaKey) {
        if (mediaKey == null || mediaKey.isBlank()) return null;
        if (CDN_BASE_URL.endsWith("/")) {
            return CDN_BASE_URL + mediaKey;
        }
        return CDN_BASE_URL + "/" + mediaKey;
    }

    private AuthorSummaryResponse loadAuthor(Long userId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new IllegalArgumentException("USER_NOT_FOUND"));
        UserSummaryResponse summary = UserSummaryResponse.builder()
                .userId(user.getUserId())
                .profileImg(user.getProfileImageKey())
                .nickname(user.getNickname())
                .ageRange(null)
                .gender(null)
                .build();
        return AuthorSummaryResponse.from(summary);
    }

    private Map<Long, AuthorSummaryResponse> loadAuthors(List<Long> userIds) {
        Map<Long, AuthorSummaryResponse> result = new HashMap<>();
        if (userIds == null || userIds.isEmpty()) return result;

        Set<Long> uniqueIds = new HashSet<>(userIds);
        List<User> users = userRepository.findAllById(uniqueIds);

        for (User user : users) {
            UserSummaryResponse summary = UserSummaryResponse.builder()
                    .userId(user.getUserId())
                    .profileImg(user.getProfileImageKey())
                    .nickname(user.getNickname())
                    .ageRange(null)
                    .gender(null)
                    .build();
            result.put(user.getUserId(), AuthorSummaryResponse.from(summary));
        }
        return result;
    }

    private Map<Long, String> loadThumbnailMap(List<Long> postIds) {
        Map<Long, String> thumbnailMap = new HashMap<>();
        if (postIds == null || postIds.isEmpty()) return thumbnailMap;

        List<PostMedia> medias = postMediaRepository.findByPostIdInOrderByPostIdAscIdAsc(postIds);

        Long currentPostId = null;
        for (PostMedia media : medias) {
            if (!media.getPostId().equals(currentPostId)) {
                currentPostId = media.getPostId();
                thumbnailMap.put(currentPostId, toMediaUrl(media.getMediaKey()));
            }
        }
        return thumbnailMap;
    }
}
