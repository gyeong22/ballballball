package com.mandarin.backend.companion.controller;


import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.companion.embedding.service.CompanionEmbService;
import com.mandarin.backend.companion.entity.CompanionApplication;
import com.mandarin.backend.companion.service.CompanionService;
import com.mandarin.backend.chat.service.ChatRoomService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/applications")
@RequiredArgsConstructor
public class ApplicationController {

    private final CompanionService companionService;
    private final CompanionEmbService companionEmbService;
    private final ChatRoomService chatRoomService;


    //참여 승인
    @PatchMapping("/{applicationId}/approve")
    public ResponseEntity<?> approveApplication(@PathVariable Long applicationId){
        CompanionApplication application = companionService.approveApplication(applicationId);

        //TODO: 동행 프로필 임베딩 추가

        Long companionId = application.getCompanionId();

        int count = companionService.getParticipantCount(companionId) - 1;

        companionEmbService.updateProfileEmbOnJoin(
                companionId,
                applicationId,
                count,
                "v1"
        );

        // 승인된 사용자를 채팅방 멤버로 추가
        chatRoomService.createCompanionChatRoom(companionId, application.getApplicantId());

        return ResponseEntity.ok(ApiResponse.success(null));
    }
    // 참여 거절
    @PatchMapping("/{applicationId}/reject")
    public ResponseEntity<?> rejectApplication(@PathVariable Long applicationId) {

        CompanionApplication application =
                companionService.rejectApplication(applicationId);

        Long companionId = application.getCompanionId();


        return ResponseEntity.ok(ApiResponse.success(null));
    }



    // 동행 신청 상세 조회
    @GetMapping("/{applicationId}")
    public ResponseEntity<?> getApplication(@PathVariable Long applicationId){
        return ResponseEntity.ok(ApiResponse.success(companionService.getApplication(applicationId)));
    }
}
