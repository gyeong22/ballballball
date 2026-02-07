package com.mandarin.backend.companion.controller;

import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.companion.dto.ApplicationCreateRequest;
import com.mandarin.backend.companion.dto.CompanionCreateRequest;
import com.mandarin.backend.companion.dto.CompanionTagRequest;
import com.mandarin.backend.companion.dto.CompanionUpdateRequest;
import com.mandarin.backend.companion.embedding.service.CompanionEmbService;
import com.mandarin.backend.companion.service.CompanionService;
import com.mandarin.backend.chat.service.ChatRoomService;
import com.mandarin.backend.dutchpay.dto.request.DutchpayCreateRequest;
import com.mandarin.backend.dutchpay.dto.response.DutchpayCreateResponse;
import com.mandarin.backend.dutchpay.service.DutchpayService;
import com.mandarin.backend.recommendation.service.UserEmbeddingService;
import com.mandarin.backend.security.principal.UserPrincipal;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.Objects;

@Slf4j
@RestController
@RequiredArgsConstructor
@RequestMapping("/api/v1/companions")
public class CompanionController {
    // TODO(민경): swagger 작업
    private final CompanionService companionService;
    private final CompanionEmbService companionEmbService;
    private final UserEmbeddingService userEmbeddingService;
    private final DutchpayService dutchpayService;
    private final ChatRoomService chatRoomService;

    @PostMapping
    public ResponseEntity<?> createCompanion(@AuthenticationPrincipal UserPrincipal principal, @RequestBody CompanionCreateRequest request){
        Long userId = principal.getUserId();
        // 생성 직후 상세 페이지로 바로 이동해서 id 넘겨줌
        Long companionId = companionService.save(request, userId);

        // 동행 생성 후 동행 참여자에 방장도 넣어줘야 함
        companionService.participate(companionId, userId);

        String[] tags = tagToString(request.getTags());

        // 동행 컨텐츠 임베딩 저장
        companionEmbService.createContentEmb(companionId,
                companionEmbService.contentTemplate(request.getTitle(), request.getContent(), tags));

        // 동행 프로필 임베딩 저장 (호스트 유저 벡터로 초기화)
        companionEmbService.createProfileEmb(companionId, userId, 1, "v1");

        // 동행 생성 시 채팅방 자동 생성 (호스트 자동 참여)
        chatRoomService.createCompanionChatRoom(companionId, userId);

        return ResponseEntity.status(HttpStatus.CREATED).body(ApiResponse.success(Map.of("companionId", companionId)));
    }

    @PatchMapping("/{companionId}")
    public ResponseEntity<?> updateCompanion(@PathVariable Long companionId, @RequestBody CompanionUpdateRequest request){
        companionService.updateCompanion(companionId, request);

        log.info("embedding update companionId={}", companionId);

        String[] tags = tagToString(request.getTags());

        // TODO: 동행 컨텐츠 임베딩 수정
        companionEmbService.updateContentEmb(companionId,
                companionEmbService.contentTemplate(request.getTitle(), request.getContent(), tags));

        return ResponseEntity.ok(ApiResponse.success(null));
    }

    @GetMapping
    public ResponseEntity<?> getCompanions(@RequestParam(required = false) String category,@RequestParam(required = false) String search, @AuthenticationPrincipal UserPrincipal principal){
        Long userId = principal.getUserId();

        if(search != null){
            return ResponseEntity.ok(ApiResponse.success(Map.of("companions", companionService.getCompanionList(userId))));
        }

        if(category == null){
            return ResponseEntity.ok(ApiResponse.success(Map.of("companions", companionService.getCompanionList(userId))));
        }else{
            return ResponseEntity.ok(ApiResponse.success(Map.of("companions", companionService.getCompanionListByCategory(category, userId))));
        }
    }

    @DeleteMapping("/{companionId}")
    public ResponseEntity<?> deleteCompanion(@PathVariable Long companionId, @AuthenticationPrincipal UserPrincipal principal){
        Long userId = principal.getUserId();
        companionService.deleteCompanion(userId, companionId);
        return ResponseEntity.ok(ApiResponse.success(null));
    }

    @GetMapping("/my")
    public ResponseEntity<?> getCompanionsByType(@RequestParam String type, @AuthenticationPrincipal UserPrincipal principal){
        Long userId = principal.getUserId();
        return ResponseEntity.ok(ApiResponse.success(Map.of("companions", companionService.getCompanionListByType(userId ,type))));
    }


    @GetMapping("/{companionId}")
    public ResponseEntity<?> getCompanionDetail(@PathVariable Long companionId, @AuthenticationPrincipal UserPrincipal principal){
        Long userId = principal.getUserId();

        return ResponseEntity.ok(ApiResponse.success(Map.of("companion", companionService.getCompanion(companionId, userId))));
    }


    //동행신청
    @PostMapping("/{companionId}/applications")
    public ResponseEntity<?> applyCompanion(@PathVariable Long companionId, @AuthenticationPrincipal UserPrincipal principal, @RequestBody ApplicationCreateRequest req){
        Long userId = principal.getUserId();

        companionService.applyCompanion(companionId, userId, req);

        userEmbeddingService.updateByCompanionApply(userId, companionId);

        return ResponseEntity.ok(ApiResponse.success(null));
    }


    //동행 종료
    @PatchMapping("/{companionId}/end")
    public ResponseEntity<?> endCompanion(@PathVariable Long companionId, @AuthenticationPrincipal UserPrincipal principal){
        Long userId = principal.getUserId();
        companionService.endCompanion(userId, companionId);
        return ResponseEntity.ok(ApiResponse.success(null));
    }

    //동행 나가기
    @PatchMapping("/{companionId}/leave")
    public ResponseEntity<?> exitCompanion(@PathVariable Long companionId, @AuthenticationPrincipal UserPrincipal principal){
        Long userId = principal.getUserId();

        // 나가기 전 사람 수
        int count = companionService.getParticipantCount(companionId);

        companionService.exitCompanion(companionId, userId);

        // TODO: 동행 프로필 임베딩 수정

        companionEmbService.updateProfileEmbOnLeave(companionId, userId, count, "v1");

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

    @PostMapping("/{companionId}/dutchpays")
    public ResponseEntity<ApiResponse<DutchpayCreateResponse>> createDutchpay(
            @PathVariable Long companionId,
            @AuthenticationPrincipal UserPrincipal userPrincipal,
            @Valid @RequestBody DutchpayCreateRequest request
    ) {
        Long userId = userPrincipal.getUserId();

        DutchpayCreateResponse res = dutchpayService.create(companionId, userId, request);
        return ResponseEntity.status(201).body(ApiResponse.success(res));
    }

    private String[] tagToString(List<CompanionTagRequest> tags) {
        if (tags == null || tags.isEmpty()) {
            return new String[0];
        }

        return tags.stream()
                .filter(Objects::nonNull)
                .map(CompanionTagRequest::getTagName)
                .filter(Objects::nonNull)
                .toArray(String[]::new);
    }

}
