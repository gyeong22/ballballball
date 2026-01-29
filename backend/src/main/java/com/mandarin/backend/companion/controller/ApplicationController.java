package com.mandarin.backend.companion.controller;


import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.companion.dto.ParticipantInfoResponse;
import com.mandarin.backend.companion.embedding.service.CompanionEmbService;
import com.mandarin.backend.companion.entity.CompanionApplication;
import com.mandarin.backend.companion.service.CompanionService;
import com.mandarin.backend.recommendation.repository.UserEmbeddingJdbcRepository;
import com.mandarin.backend.recommendation.service.UserEmbeddingService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/applications")
@RequiredArgsConstructor
public class ApplicationController {

    private final CompanionService companionService;
    private final CompanionEmbService companionEmbService;


    //참여 승인
    @PatchMapping("/{applicationId}/approve")
    public ResponseEntity<?> approveApplication(@PathVariable Long applicationId){
        CompanionApplication application = companionService.approveApplication(applicationId);

        //TODO: 동행 프로필 임베딩 추가

        Long companionId = application.getCompanionId();

        int count = companionService.getParticipantCount(companionId) - 1;

        companionEmbService.updateProfileEmb(
                companionId,
                applicationId,
                count,
                "v1"
        );

        return ResponseEntity.ok(ApiResponse.success(null));
    }

    // 동행 신청 상세 조회
    @GetMapping("/{applicationId}")
    public ResponseEntity<?> getApplication(@PathVariable Long applicationId){
        return ResponseEntity.ok(ApiResponse.success(companionService.getApplication(applicationId)));
    }
}
