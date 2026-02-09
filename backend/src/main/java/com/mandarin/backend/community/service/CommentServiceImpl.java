package com.mandarin.backend.community.service;

import com.mandarin.backend.common.s3.S3UrlResolver;
import com.mandarin.backend.community.dto.*;
import com.mandarin.backend.community.entity.*;
import com.mandarin.backend.community.repository.CommentLikeRepository;
import com.mandarin.backend.community.repository.CommentRepository;
import com.mandarin.backend.community.repository.PostRepository;
import com.mandarin.backend.community.repository.PostStatsRepository;
import com.mandarin.backend.companion.dto.UserSummaryResponse;
import com.mandarin.backend.notification.dto.NotificationEvent;
import com.mandarin.backend.notification.entity.NotificationType;
import com.mandarin.backend.notification.producer.NotificationProducer;
import com.mandarin.backend.user.entity.User;
import com.mandarin.backend.user.repository.UserRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;

@Service
public class CommentServiceImpl implements CommentService {

    private final CommentRepository commentRepository;
    private final PostRepository postRepository;
    private final PostStatsRepository postStatsRepository;
    private final UserRepository userRepository;
    private final CommentLikeRepository commentLikeRepository;
    private final S3UrlResolver s3UrlResolver;
    // 알람
    private final NotificationProducer notificationProducer;

    public CommentServiceImpl(
            CommentRepository commentRepository,
            PostRepository postRepository,
            PostStatsRepository postStatsRepository,
            UserRepository userRepository,
            CommentLikeRepository commentLikeRepository, S3UrlResolver s3UrlResolver, NotificationProducer notificationProducer
    ) {
        this.commentRepository = commentRepository;
        this.postRepository = postRepository;
        this.postStatsRepository = postStatsRepository;
        this.userRepository = userRepository;
        this.commentLikeRepository = commentLikeRepository;
        this.s3UrlResolver = s3UrlResolver;
        this.notificationProducer = notificationProducer;
    }

    @Override
    @Transactional
    public CommentResponse createComment(Long authorId, Long postId, CommentCreateRequest request) {
        Post post = postRepository.findByIdAndStatus(postId, PostStatus.ACTIVE)
                .orElseThrow(() -> new IllegalArgumentException("POST_NOT_FOUND"));

        Comment comment = Comment.of(authorId, post.getId(), request.getContent(), CommentStatus.ACTIVE);
        Comment saved = commentRepository.save(comment);
        postStatsRepository.changeCommentCount(postId, 1);

        // 게시글 작성자에게 댓글 알림
        if (!Objects.equals(post.getAuthorId(), authorId)) { // 본인 댓글 제외
            notificationProducer.send(new NotificationEvent(
                    post.getAuthorId(),// receiver
                    authorId, // sender
                    NotificationType.COMMUNITY_COMMENT,
                    post.getId(),                  // referenceId
                    "내 게시글에 댓글이 달렸습니다."
            ));
        }

        AuthorSummaryResponse author = loadAuthor(authorId);
        return CommentResponse.of(saved, author, false);
    }

    @Override
    @Transactional(readOnly = true)
    public CommentListResponse listComments(Long postId, Long cursor, int size, Long viewerId) {
        int limit = size > 0 ? size : 50;
        List<Comment> comments = (cursor == null)
                ? commentRepository.findActiveWithLimit(postId, CommentStatus.ACTIVE, limit)
                : commentRepository.findActiveWithCursor(postId, CommentStatus.ACTIVE, cursor, limit);

        List<Long> authorIds = new ArrayList<>();
        for (Comment c : comments) {
            authorIds.add(c.getAuthorId());
        }
        Map<Long, AuthorSummaryResponse> authors = loadAuthors(authorIds);
        List<Long> commentIds = new ArrayList<>();
        for (Comment comment : comments) {
            commentIds.add(comment.getId());
        }
        Set<Long> likedCommentIds = (viewerId == null || commentIds.isEmpty())
                ? Collections.emptySet()
                : commentLikeRepository.findLikedCommentIds(viewerId, commentIds);

        List<CommentResponse> items = new ArrayList<>();
        for (Comment comment : comments) {
            AuthorSummaryResponse author = authors.get(comment.getAuthorId());
            boolean likedByMe = likedCommentIds.contains(comment.getId());
            items.add(CommentResponse.of(comment, author, likedByMe));
        }

        Long nextCursor = comments.isEmpty() ? null : comments.get(comments.size() - 1).getId();
        boolean hasNext = comments.size() == limit;
        return new CommentListResponse(items, nextCursor, hasNext);
    }

    @Override
    @Transactional
    public CommentResponse updateComment(Long authorId, Long commentId, CommentUpdateRequest request) {
        Comment comment = commentRepository.findById(commentId)
                .orElseThrow(() -> new IllegalArgumentException("COMMENT_NOT_FOUND"));
        if (comment.getStatus() == CommentStatus.DELETED) {
            throw new IllegalArgumentException("COMMENT_DELETED");
        }
        if (!Objects.equals(comment.getAuthorId(), authorId)) {
            throw new IllegalArgumentException("FORBIDDEN");
        }
        comment.updateContent(request.getContent());

        AuthorSummaryResponse author = loadAuthor(authorId);
        boolean likedByMe = commentLikeRepository.existsByCommentIdAndUserId(commentId, authorId);
        return CommentResponse.of(comment, author, likedByMe);
    }

    @Override
    @Transactional
    public void deleteComment(Long authorId, Long commentId) {
        Comment comment = commentRepository.findById(commentId)
                .orElseThrow(() -> new IllegalArgumentException("COMMENT_NOT_FOUND"));
        if (!Objects.equals(comment.getAuthorId(), authorId)) {
            throw new IllegalArgumentException("FORBIDDEN");
        }
        if (comment.getStatus() != CommentStatus.DELETED) {
            comment.markDeleted();
            postStatsRepository.changeCommentCount(comment.getPostId(), -1);
        }
    }

    private AuthorSummaryResponse loadAuthor(Long userId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new IllegalArgumentException("USER_NOT_FOUND"));
        String profileImageUrl=s3UrlResolver.toUrl(user.getProfileImageKey());
        UserSummaryResponse summary = UserSummaryResponse.builder()
                .userId(user.getUserId())
                .profileImg(profileImageUrl)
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
            String profileImageUrl=s3UrlResolver.toUrl(user.getProfileImageKey());
            UserSummaryResponse summary = UserSummaryResponse.builder()
                    .userId(user.getUserId())
                    .profileImg(profileImageUrl)
                    .nickname(user.getNickname())
                    .ageRange(null)
                    .gender(null)
                    .build();
            result.put(user.getUserId(), AuthorSummaryResponse.from(summary));
        }
        return result;
    }
    @Override
    @Transactional
    public CommentLikeToggleResponse toggleLike(Long userId, Long commentId) {
        Comment comment = commentRepository.findById(commentId)
                .orElseThrow(() -> new IllegalArgumentException("COMMENT_NOT_FOUND"));
        if (comment.getStatus() == CommentStatus.DELETED) throw new IllegalArgumentException("COMMENT_DELETED");

        boolean liked;
        int delta;
        var existing = commentLikeRepository.findByCommentIdAndUserId(commentId, userId);
        if (existing.isPresent()) {
            commentLikeRepository.delete(existing.get());
            liked = false; delta = -1;
        } else {
            commentLikeRepository.save(CommentLike.of(commentId, userId));
            liked = true; delta = +1;
        }
        comment.changeLikeCount(delta);

        // 알람
        if (liked && !Objects.equals(comment.getAuthorId(), userId)) {
            notificationProducer.send(new NotificationEvent(
                    comment.getAuthorId(),
                    userId,
                    NotificationType.COMMUNITY_REACTION,
                    comment.getPostId(),
                    "내 댓글에 좋아요가 눌렸습니다."
            ));
        }

        long likeCount = commentLikeRepository.countByCommentId(commentId); // 최신값 반환
        return new CommentLikeToggleResponse(commentId, liked, likeCount);
    }

}
