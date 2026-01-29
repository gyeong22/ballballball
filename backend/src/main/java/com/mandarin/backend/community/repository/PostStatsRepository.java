package com.mandarin.backend.community.repository;

import com.mandarin.backend.community.entity.PostStats;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;

public interface PostStatsRepository extends JpaRepository<PostStats, Long> {

    @Modifying
    @Query("""
        update PostStats s
           set s.viewCount = s.viewCount + 1
         where s.postId = :postId
    """)
    void increaseViewCount(Long postId);

    @Modifying
    @Query("""
        update PostStats s
           set s.likeCount = s.likeCount + :delta
         where s.postId = :postId
    """)
    void changeLikeCount(Long postId, int delta);

    @Modifying
    @Query("""
        update PostStats s
           set s.commentCount = s.commentCount + :delta
         where s.postId = :postId
    """)
    void changeCommentCount(Long postId, int delta);
}
