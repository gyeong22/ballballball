package com.mandarin.backend.companion.controller;


import com.mandarin.backend.common.response.ApiResponse;
import com.mandarin.backend.companion.dto.CompanionCreateRequest;
import com.mandarin.backend.companion.dto.CompanionUpdateRequest;
import com.mandarin.backend.companion.service.CompanionService;
import lombok.RequiredArgsConstructor;
import org.apache.coyote.Response;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequiredArgsConstructor
@RequestMapping("/api/v1/companions")
public class CompanionController {


    private final CompanionService companionService;

    @PostMapping
    public ResponseEntity<?> createCompanion(@RequestBody CompanionCreateRequest request){
        // 생성 직후 상세 페이지로 바로 이동해서 id 넘겨줌
        Long companionId = companionService.save(request, 1L);

        return ResponseEntity.status(HttpStatus.CREATED).body(ApiResponse.success(Map.of("companionId", companionId)));
    }

    @PatchMapping("/{companionId}")
    public ResponseEntity<?> updateCompanion(@PathVariable Long companionId, @RequestBody CompanionUpdateRequest request){
        companionService.updateCompanion(companionId, request);
        return ResponseEntity.ok(ApiResponse.success(Map.of("companionId", companionId)));
    }

    @GetMapping
    public ResponseEntity<?> getCompanions(){
        return ResponseEntity.ok(ApiResponse.success(Map.of("companions", companionService.getCompanionList())));
    }

    @DeleteMapping("/{companionId}")
    public ResponseEntity<?> deleteCompanion(@PathVariable Long companionId){
        companionService.deleteCompanion(companionId);
        return ResponseEntity.ok(ApiResponse.success(null));
    }

    @GetMapping("/my")
    public ResponseEntity<?> getCompanionsByType(@RequestParam String type){
        return ResponseEntity.ok(ApiResponse.success(Map.of("companions", companionService.getCompanionListByType(1L,type))));
    }

    @GetMapping("/{companionId}")
    public ResponseEntity<?> getCompanionDetail(@PathVariable Long companionId){

        return ResponseEntity.ok(ApiResponse.success(Map.of("companion", companionService.getCompanion(companionId))));
    }



}
