package com.mandarin.backend.community.repository;

import com.mandarin.backend.community.entity.Post;
import com.mandarin.backend.community.entity.PostStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;
import java.util.Optional;

public interface PostRepository extends JpaRepository<Post, Long> {

    Optional<Post> findByIdAndStatus(Long id, PostStatus status);

    @Query(value = """
        select *
        from post p
        where p.status = :status
        order by p.id desc
        limit :size
    """, nativeQuery = true)
    List<Post> findActiveWithLimit(PostStatus status, int size);

    @Query(value = """
        select *
        from post p
        where p.status = :status
          and p.id < :cursor
        order by p.id desc
        limit :size
    """, nativeQuery = true)
    List<Post> findActiveWithCursor(PostStatus status, Long cursor, int size);

    @Query(value = """
        select *
        from post p
        where p.status = :status
          and p.board_id = :categoryId
        order by p.id desc
        limit :size
    """, nativeQuery = true)
    List<Post> findActiveWithCategoryLimit(PostStatus status, Long categoryId, int size);

    @Query(value = """
        select *
        from post p
        where p.status = :status
          and p.board_id = :categoryId
          and p.id < :cursor
        order by p.id desc
        limit :size
    """, nativeQuery = true)
    List<Post> findActiveWithCategoryCursor(PostStatus status, Long categoryId, Long cursor, int size);
}
