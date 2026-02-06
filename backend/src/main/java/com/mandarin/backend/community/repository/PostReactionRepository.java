package com.mandarin.backend.community.repository;



import com.mandarin.backend.community.entity.PostReaction;
import com.mandarin.backend.community.entity.ReactionType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;
import java.util.Optional;


public interface PostReactionRepository extends JpaRepository<PostReaction, Long> {

    Optional<PostReaction> findByPostIdAndUserId(Long postId, Long userId);

    List<PostReaction> findByPostIdInAndUserId(List<Long> postIds, Long userId);

    @Query("""
        select count(r)
        from PostReaction r
        where r.postId = :postId
          and r.reactionType = :type
    """)
    long countByPostIdAndReactionType(
            Long postId,
            ReactionType type
    );
}
