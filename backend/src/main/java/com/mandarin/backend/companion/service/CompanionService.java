package com.mandarin.backend.companion.service;

import com.mandarin.backend.companion.dto.CompanionCreateRequest;
import com.mandarin.backend.companion.dto.CompanionUpdateRequest;
import com.mandarin.backend.companion.dto.CompanionViewResponse;
import com.mandarin.backend.companion.entity.Companion;
import org.springframework.stereotype.Service;

import java.util.List;


public interface CompanionService {


    //동행 게시글 작성
    //동행 게시글 작성
    public Long save(CompanionCreateRequest req, Long userId);

    //동행 게시글 전체 조회
    public List<CompanionViewResponse> getCompanionList();
    //내가 만든 동행 조회
    public List<CompanionViewResponse> getCompanionListByHost(Long hostUserId);

    public List<CompanionViewResponse> getCompanionListByType(Long userId, String type);
    //동행 카테고리별 조회
    public List<CompanionViewResponse> getCompanionListByCategory(String category);
    //동행 상세 조회
    public CompanionViewResponse getCompanion(Long companionId);

    //동행 게시글 삭제
    public void updateCompanion(Long companionId, CompanionUpdateRequest request);

    // 동행 최대 참여 인원 변경 - 어차피 같은 수정화면에서 업데이트를 진행할 거면 따로 메소드가 나올 필요가 없어보임
    // public CompanionViewResponse updateMaxParticipants(int max);


    // 동행 삭제
    public void deleteCompanion(Long companionId);
}
