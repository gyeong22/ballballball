package com.mandarin.backend.community.service;

import com.mandarin.backend.community.dto.*;
import com.mandarin.backend.community.entity.*;
import com.mandarin.backend.community.repository.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.Optional;

@Service
public class PostServiceImpl implements PostService {

    private static final int PREVIEW_LENGTH = 80;
    private static final String SORT_LATEST = "LATEST";
    private static final String MEDIA_TYPE_IMAGE = "IMAGE";

    private final PostRepository postRepository;
    private final CategoryRepository categoryRepository;
    private final PostStatsRepository postStatsRepository;
    private final PostMediaRepository postMediaRepository;
    private final PostReactionRepository postReactionRepository;

    public PostServiceImpl(
            PostRepository postRepository,
            CategoryRepository categoryRepository,
            PostStatsRepository postStatsRepository,
            PostMediaRepository postMediaRepository,
            PostReactionRepository postReactionRepository
    ) {
        this.postRepository = postRepository;
        this.categoryRepository = categoryRepository;
        this.postStatsRepository = postStatsRepository;
        this.postMediaRepository = postMediaRepository;
        this.postReactionRepository = postReactionRepository;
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
        return PostDetailResponse.of(saved, images, stats, null);
    }

    @Override
    @Transactional(readOnly = true)
    public PostListResponse listPosts(Long categoryId, Long cursor, int size, String sort) {
        if (sort != null && !SORT_LATEST.equalsIgnoreCase(sort)) {
            throw new IllegalArgumentException("UNSUPPORTED_SORT");
        }
        int limit = size > 0 ? size : 30;

        List<Post> posts;
        if (categoryId == null) {
            posts = (cursor == null)
                    ? postRepository.findActiveWithLimit(PostStatus.ACTIVE, limit)
                    : postRepository.findActiveWithCursor(PostStatus.ACTIVE, cursor, limit);
        } else {
            posts = (cursor == null)
                    ? postRepository.findActiveWithCategoryLimit(PostStatus.ACTIVE, categoryId, limit)
                    : postRepository.findActiveWithCategoryCursor(PostStatus.ACTIVE, categoryId, cursor, limit);
        }

        List<PostListItemResponse> items = new ArrayList<>();
        for (Post post : posts) {
            String preview = preview(post.getContent());
            PostStatsResponse stats = statsForRead(post);
            items.add(PostListItemResponse.of(post, preview, stats));
        }

        Long nextCursor = posts.isEmpty() ? null : posts.get(posts.size() - 1).getId();
        boolean hasNext = posts.size() == limit;
        return new PostListResponse(items, nextCursor, hasNext);
    }

    @Override
    @Transactional
    public PostDetailResponse getPostDetail(Long postId, Long viewerId) {
        Post post = postRepository.findByIdAndStatus(postId, PostStatus.ACTIVE)
                .orElseThrow(() -> new IllegalArgumentException("POST_NOT_FOUND"));

        postStatsRepository.increaseViewCount(postId);
        PostStats statsEntity = postStatsRepository.findById(postId)
                .orElseGet(() -> postStatsRepository.save(PostStats.of(post)));
        PostStatsResponse stats = PostStatsResponse.of(statsEntity);

        List<String> images = loadImages(postId);

        ReactionType myReaction = null;
        if (viewerId != null) {
            Optional<PostReaction> reaction = postReactionRepository.findByPostIdAndUserId(postId, viewerId);
            myReaction = reaction.map(PostReaction::getReactionType).orElse(null);
        }

        return PostDetailResponse.of(post, images, stats, myReaction);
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

        List<String> images = handleImagesUpdate(postId, request.getImages());
        PostStatsResponse stats = statsForRead(post);
        return PostDetailResponse.of(post, images, stats, null);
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
            PostMedia media = PostMedia.of(postId, MEDIA_TYPE_IMAGE, key);
            medias.add(media);
        }
        if (!medias.isEmpty()) {
            postMediaRepository.saveAll(medias);
        }
    }

    private List<String> loadImages(Long postId) {
        List<PostMedia> medias = postMediaRepository.findByPostId(postId);
        List<String> keys = new ArrayList<>();
        for (PostMedia media : medias) {
            keys.add(media.getMediaKey());
        }
        return keys;
    }

    private List<String> handleImagesUpdate(Long postId, List<String> images) {
        if (images == null) {
            return loadImages(postId);
        }
        postMediaRepository.deleteByPostId(postId);
        List<String> normalized = normalizeImages(images);
        saveImages(postId, normalized);
        return normalized;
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
        return postStatsRepository.findById(post.getId()).orElseGet(() -> postStatsRepository.save(PostStats.of(post)));
    }

    private PostStatsResponse statsForRead(Post post) {
        PostStats stats = post.getStats();
        if (stats != null) return PostStatsResponse.of(stats);
        return postStatsRepository.findById(post.getId())
                .map(PostStatsResponse::of)
                .orElseGet(PostStatsResponse::empty);
    }
}
