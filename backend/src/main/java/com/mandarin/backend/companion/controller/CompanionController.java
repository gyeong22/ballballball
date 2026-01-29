package com.mandarin.backend.companion.controller;


import com.mandarin.backend.chat.service.ChatRoomService;
import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.companion.dto.ApplicationCreateRequest;
import com.mandarin.backend.companion.dto.CompanionCreateRequest;
import com.mandarin.backend.companion.dto.CompanionUpdateRequest;
import com.mandarin.backend.companion.embedding.entity.CompanionContentEmbedding;
import com.mandarin.backend.companion.embedding.service.CompanionEmbService;
import com.mandarin.backend.companion.service.CompanionService;
import com.mandarin.backend.security.principal.UserPrincipal;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@Slf4j
@RestController
@RequiredArgsConstructor
@RequestMapping("/api/v1/companions")
public class CompanionController {

    private final CompanionService companionService;
    private final CompanionEmbService companionEmbService;
    private final ChatRoomService chatRoomService;

    @PostMapping
    public ResponseEntity<?> createCompanion(@RequestBody CompanionCreateRequest request, @AuthenticationPrincipal UserPrincipal principal){
        // TODO(TEST): 임시 로그인 사용자
        Long userId = principal != null ? principal.getUserId() : 1L;


        // 생성 직후 상세 페이지로 바로 이동해서 id 넘겨줌
        Long companionId = companionService.save(request, userId);

        // 동행 생성 후 동행 참여자에 방장도 넣어줘야 함
        // TODO: userId 변경하기
        companionService.participate(companionId, userId);

        // TODO: 동행 컨텐츠 임베딩 저장
        companionEmbService.createContentEmb(companionId,
                companionEmbService.embeddingTemplate(request.getTitle(), request.getContent(), new String[]{"여자만", "초보 환영"}));

        // TODO: 동행 채팅방 자동 생성
        chatRoomService.createCompanionChatRoom(companionId, userId);

        return ResponseEntity.status(HttpStatus.CREATED).body(ApiResponse.success(Map.of("companionId", companionId)));
    }

    @PatchMapping("/{companionId}")
    public ResponseEntity<?> updateCompanion(@PathVariable Long companionId, @RequestBody CompanionUpdateRequest request){
        companionService.updateCompanion(companionId, request);

        log.info("embedding update companionId={}", companionId);

        // TODO: 동행 컨텐츠 임베딩 수정
        companionEmbService.updateContentEmb(companionId,
                companionEmbService.embeddingTemplate(request.getTitle(), request.getContent(), new String[]{"여자만", "초보 환영"}));

        return ResponseEntity.ok(ApiResponse.success(null));
    }


    @GetMapping
    public ResponseEntity<?> getCompanions(@RequestParam(required = false) String category, @AuthenticationPrincipal UserPrincipal principal){
        Long userId = principal != null ? principal.getUserId() : 1L;

        if(category == null){
            return ResponseEntity.ok(ApiResponse.success(Map.of("companions", companionService.getCompanionList(userId))));
        }else{
            return ResponseEntity.ok(ApiResponse.success(Map.of("companions", companionService.getCompanionListByCategory(category, userId))));
        }
    }

    @DeleteMapping("/{companionId}")
    public ResponseEntity<?> deleteCompanion(@PathVariable Long companionId, @AuthenticationPrincipal UserPrincipal principal){
        Long userId = principal != null ? principal.getUserId() : 1L;

        companionService.deleteCompanion(userId, companionId);
        return ResponseEntity.ok(ApiResponse.success(null));
    }

    @GetMapping("/my")
    public ResponseEntity<?> getCompanionsByType(@RequestParam String type, @AuthenticationPrincipal UserPrincipal principal){
        Long userId = principal != null ? principal.getUserId() : 1L;

        return ResponseEntity.ok(ApiResponse.success(Map.of("companions", companionService.getCompanionListByType(userId,type))));
    }


    @GetMapping("/{companionId}")
    public ResponseEntity<?> getCompanionDetail(@PathVariable Long companionId, @AuthenticationPrincipal UserPrincipal principal){
        Long userId = principal != null ? principal.getUserId() : 1L;

        return ResponseEntity.ok(ApiResponse.success(Map.of("companion", companionService.getCompanion(companionId, userId))));
    }


    //동행신청
    @PostMapping("/{companionId}/applications")
    public ResponseEntity<?> applyCompanion(@PathVariable Long companionId, @AuthenticationPrincipal UserPrincipal principal, @RequestBody ApplicationCreateRequest req){
        Long userId = principal != null ? principal.getUserId() : 1L;

        companionService.applyCompanion(companionId, userId, req);

        return ResponseEntity.ok(ApiResponse.success(null));
    }


    //동행 종료
    @PatchMapping("/{companionId}/end")
    public ResponseEntity<?> endCompanion(@PathVariable Long companionId, @AuthenticationPrincipal UserPrincipal principal){
        Long userId = principal != null ? principal.getUserId() : 1L;

        companionService.endCompanion(userId, companionId);
        return ResponseEntity.ok(ApiResponse.success(null));
    }

    //동행 나가기
    @PatchMapping("/{companionId}/leave")
    public ResponseEntity<?> exitCompanion(@PathVariable Long companionId, @AuthenticationPrincipal UserPrincipal principal){
        Long userId = principal != null ? principal.getUserId() : 1L;

        companionService.exitCompanion(companionId, userId);

        // TODO: 동행 프로필 임베딩 수정

        return ResponseEntity.ok(ApiResponse.success(null));
    }



    @GetMapping("/{companionId}/participants/count")
    public ResponseEntity<?> getParticipantCount(@PathVariable Long companionId){

        return ResponseEntity.ok(ApiResponse.success(Map.of("count", companionService.getParticipantCount(companionId))));
    }


    @GetMapping("/{companionId}/participants")
    public ResponseEntity<?> getParticipants(@PathVariable Long companionId){

        return ResponseEntity.ok(ApiResponse.success(Map.of("participants", companionService.getParticipants(companionId))));
    }

    @GetMapping("/{companionId}/applications")
    public ResponseEntity<?> getApplications(@PathVariable Long companionId){

        return ResponseEntity.ok(ApiResponse.success(Map.of("applications", companionService.getApplicants(companionId))));
    }





}
