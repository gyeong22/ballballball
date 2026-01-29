package com.mandarin.backend.community.entity;

import com.mandarin.backend.common.entity.BaseEntity;
import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;

@Getter
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Entity
@Table(
        name = "post_reaction",
        uniqueConstraints = {
                @UniqueConstraint(
                        name = "ux_post_reaction_post_user",
                        columnNames = {"post_id", "user_id"}
                )
        }
)
public class PostReaction extends BaseEntity {

    // ERD: user_id NOT NULL
    @Column(name = "user_id", nullable = false)
    private Long userId;

    // ERD: post_id NOT NULL
    @Column(name = "post_id", nullable = false)
    private Long postId;

    // ERD: reaction_type VARCHAR(20) NOT NULL (하지만 우리는 off를 null로 두기로 했으니 nullable로 둠)
    @Enumerated(EnumType.STRING)
    @Column(name = "reaction_type", length = 20)
    private ReactionType reactionType; // null 가능

    public static PostReaction of(Long userId, Long postId, ReactionType initialType) {
        PostReaction r = new PostReaction();
        r.userId = userId;
        r.postId = postId;
        r.reactionType = initialType;
        return r;
    }

    public boolean isActive() {
        return reactionType != null;
    }

    /** 동일 타입이면 off(null), 다른 타입이면 변경 */
    public void toggle(ReactionType requested) {
        if (requested == null) return;
        if (this.reactionType == requested) {
            this.reactionType = null;
        } else {
            this.reactionType = requested;
        }
    }
}
