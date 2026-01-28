package com.mandarin.backend.companion.controller;


import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.companion.service.CompanionService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/applications")
@RequiredArgsConstructor
public class ApplicationController {

    private final CompanionService companionService;

    //참여 승인
    @PatchMapping("/{applicationId}/approve")
    public ResponseEntity<?> approveApplication(@PathVariable Long applicationId){
        companionService.approveApplication(applicationId);
        return ResponseEntity.ok(ApiResponse.success(null));
    }

//    // 동행 신청 상세 조회
//    @GetMapping("/{applicationId}")
//    public ResponseEntity<?> getApplication(@PathVariable Long applicationId){
//        companionService.getApplication(applicationId);
//        return ResponseEntity.ok(ApiResponse.success(null));
//    }
}
