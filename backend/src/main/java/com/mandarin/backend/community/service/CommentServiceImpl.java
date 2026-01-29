package com.mandarin.backend.community.service;

import com.mandarin.backend.community.dto.CommentCreateRequest;
import com.mandarin.backend.community.dto.CommentListResponse;
import com.mandarin.backend.community.dto.CommentResponse;
import com.mandarin.backend.community.dto.CommentUpdateRequest;
import com.mandarin.backend.community.entity.Comment;
import com.mandarin.backend.community.entity.CommentStatus;
import com.mandarin.backend.community.entity.Post;
import com.mandarin.backend.community.entity.PostStatus;
import com.mandarin.backend.community.repository.CommentRepository;
import com.mandarin.backend.community.repository.PostRepository;
import com.mandarin.backend.community.repository.PostStatsRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;
import java.util.Objects;

@Service
public class CommentServiceImpl implements CommentService {

    private final CommentRepository commentRepository;
    private final PostRepository postRepository;
    private final PostStatsRepository postStatsRepository;

    public CommentServiceImpl(
            CommentRepository commentRepository,
            PostRepository postRepository,
            PostStatsRepository postStatsRepository
    ) {
        this.commentRepository = commentRepository;
        this.postRepository = postRepository;
        this.postStatsRepository = postStatsRepository;
    }

    @Override
    @Transactional
    public CommentResponse createComment(Long authorId, Long postId, CommentCreateRequest request) {
        Post post = postRepository.findByIdAndStatus(postId, PostStatus.ACTIVE)
                .orElseThrow(() -> new IllegalArgumentException("POST_NOT_FOUND"));

        Comment comment = Comment.of(authorId, post.getId(), request.getContent(), CommentStatus.ACTIVE);
        Comment saved = commentRepository.save(comment);
        postStatsRepository.changeCommentCount(postId, 1);
        return CommentResponse.of(saved);
    }

    @Override
    @Transactional(readOnly = true)
    public CommentListResponse listComments(Long postId, Long cursor, int size) {
        int limit = size > 0 ? size : 50;
        List<Comment> comments = (cursor == null)
                ? commentRepository.findActiveWithLimit(postId, CommentStatus.ACTIVE, limit)
                : commentRepository.findActiveWithCursor(postId, CommentStatus.ACTIVE, cursor, limit);

        List<CommentResponse> items = new ArrayList<>();
        for (Comment comment : comments) {
            items.add(CommentResponse.of(comment));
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
        return CommentResponse.of(comment);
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
}
