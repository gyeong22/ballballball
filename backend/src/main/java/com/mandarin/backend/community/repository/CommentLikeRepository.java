package com.mandarin.backend.community.repository;

import com.mandarin.backend.community.entity.CommentLike;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.Collection;
import java.util.Optional;
import java.util.Set;

public interface CommentLikeRepository extends JpaRepository<CommentLike, Long> {
    Optional<CommentLike> findByCommentIdAndUserId(Long commentId, Long userId);
    boolean existsByCommentIdAndUserId(Long commentId, Long userId);
    long countByCommentId(Long commentId);

    @Query("""
        select cl.commentId
        from CommentLike cl
        where cl.userId = :userId
          and cl.commentId in :commentIds
    """)
    Set<Long> findLikedCommentIds(Long userId, Collection<Long> commentIds);
}
