package com.mandarin.backend.community.repository;

import com.mandarin.backend.community.entity.PostStats;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;

public interface PostStatsRepository extends JpaRepository<PostStats, Long> {

    @Modifying(flushAutomatically = true, clearAutomatically = true)
    @Query("""
        update PostStats s
           set s.viewCount = s.viewCount + 1,
               s.updatedAt = CURRENT_TIMESTAMP
         where s.postId = :postId
    """)
    int increaseViewCount(Long postId);

    @Modifying(flushAutomatically = true, clearAutomatically = true)
    @Query("""
        update PostStats s
           set s.likeCount = s.likeCount + :delta,
               s.updatedAt = CURRENT_TIMESTAMP
         where s.postId = :postId
    """)
    int changeLikeCount(Long postId, int delta);

    @Modifying(flushAutomatically = true, clearAutomatically = true)
    @Query("""
        update PostStats s
           set s.commentCount = s.commentCount + :delta,
               s.updatedAt = CURRENT_TIMESTAMP
         where s.postId = :postId
    """)
    int changeCommentCount(Long postId, int delta);
}
