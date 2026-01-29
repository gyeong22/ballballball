package com.mandarin.backend.companion.entity;

import com.mandarin.backend.companion.dto.CompanionCreateRequest;
import com.mandarin.backend.companion.dto.CompanionUpdateRequest;
import io.hypersistence.utils.hibernate.type.array.FloatArrayType;
import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.Type;

import java.time.LocalDateTime;
import java.time.OffsetDateTime;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "companions")
@AllArgsConstructor
@NoArgsConstructor(access = AccessLevel.PROTECTED)
@Getter
public class Companion {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long companionId;

    private Long hostUserId;

    @Enumerated(EnumType.STRING)
    private CompanionCategory category;

    private String title;

    private String content;

    private int maxParticipants;

    @Enumerated(EnumType.STRING)
    private CompanionStatus status;

    private OffsetDateTime createdAt;

    @OneToMany(
            mappedBy = "companion",
            cascade = CascadeType.ALL,
            orphanRemoval = true
    )
    private List<CompanionTag> tags = new ArrayList<>();


    public static Companion create(CompanionCreateRequest request, Long hostUserId){
        return new Companion(
                null,
                hostUserId,
                request.getCategory(),
                request.getTitle(),
                request.getContent(),
                request.getMaxParticipants(),
                CompanionStatus.valueOf(request.getStatus()),
                OffsetDateTime.now(),
                new ArrayList<>()
        );
    }


    public void updateFrom(CompanionUpdateRequest dto){
        this.title = dto.getTitle();
        this.content = dto.getContent();
        this.category = dto.getCategory();
        this.maxParticipants = dto.getMaxParticipants();
        this.status = dto.getStatus();
    }

    public void updateStatus(String status){
        this.status = CompanionStatus.valueOf(status);
    }

    public void addTag(CompanionTag tag) {
        this.tags.add(tag);
    }
}
