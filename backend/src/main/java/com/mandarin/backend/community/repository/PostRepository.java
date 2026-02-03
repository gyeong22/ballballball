package com.mandarin.backend.community.repository;

import com.mandarin.backend.community.entity.Post;
import com.mandarin.backend.community.entity.PostStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

public interface PostRepository extends JpaRepository<Post, Long> {

    Optional<Post> findByIdAndStatus(Long id, PostStatus status);

    @Query("""
        select p
        from Post p
        join fetch p.category
        where p.id = :postId
          and p.status = :status
    """)
    Optional<Post> findByIdAndStatusWithCategory(@Param("postId") Long postId,
                                                 @Param("status") PostStatus status);

    @Query(value = """
        select *
        from post p
        where p.status = :status
        order by p.id desc
        limit :size
    """, nativeQuery = true)
    List<Post> findActiveWithLimit(@Param("status") String status,
                                   @Param("size") int size);

    @Query(value = """
        select *
        from post p
        where p.status = :status
          and p.id < :cursor
        order by p.id desc
        limit :size
    """, nativeQuery = true)
    List<Post> findActiveWithCursor(@Param("status") String status,
                                    @Param("cursor") Long cursor,
                                    @Param("size") int size);

    @Query(value = """
        select *
        from post p
        where p.status = :status
          and p.board_id = :categoryId
        order by p.id desc
        limit :size
    """, nativeQuery = true)
    List<Post> findActiveWithCategoryLimit(@Param("status") String status,
                                           @Param("categoryId") Long categoryId,
                                           @Param("size") int size);

    @Query(value = """
        select *
        from post p
        where p.status = :status
          and p.board_id = :categoryId
          and p.id < :cursor
        order by p.id desc
        limit :size
    """, nativeQuery = true)
    List<Post> findActiveWithCategoryCursor(@Param("status") String status,
                                            @Param("categoryId") Long categoryId,
                                            @Param("cursor") Long cursor,
                                            @Param("size") int size);
}
