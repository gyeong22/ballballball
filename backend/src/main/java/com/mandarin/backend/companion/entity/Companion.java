package com.mandarin.backend.companion.entity;

import io.hypersistence.utils.hibernate.type.array.FloatArrayType;
import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.Type;

import java.time.LocalDateTime;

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

    private String category;

    private String title;

    private String content;

    private int maxParticipants;

    private String status;

    private LocalDateTime createdAt;

    @Type(FloatArrayType.class)
    @Column(columnDefinition = "vector(1536)")
    private float[] companionAvgEmbedding;


}
