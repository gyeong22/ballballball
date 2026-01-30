package com.mandarin.backend.community.repository;

import com.mandarin.backend.community.entity.Comment;
import com.mandarin.backend.community.entity.CommentStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;
import java.util.Optional;

public interface CommentRepository extends JpaRepository<Comment, Long> {

    Optional<Comment> findByIdAndStatus(Long id, CommentStatus status);

    @Query("""
        select c
        from Comment c
        where c.postId = :postId
          and c.status = :status
        order by c.id asc
    """)
    List<Comment> findActiveByPostId(
            Long postId,
            CommentStatus status
    );

    @Query("""
    select c
    from Comment c
    where c.postId = :postId
      and c.status = :status
    order by c.id asc
    """)
    List<Comment> findActiveWithLimit(Long postId, CommentStatus status, int size);

    // JPQL로 변경 (nativeQuery 제거, 테이블명 대신 엔티티명 사용)
    @Query("""
    select c
    from Comment c
    where c.postId = :postId
      and c.status = :status
      and c.id > :cursor
    order by c.id asc
""")
    List<Comment> findActiveWithCursor(Long postId, CommentStatus status, Long cursor, int size);
}
