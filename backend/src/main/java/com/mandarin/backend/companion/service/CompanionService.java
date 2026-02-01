package com.mandarin.backend.companion.service;

import com.mandarin.backend.companion.dto.*;
import com.mandarin.backend.companion.entity.CompanionApplication;

import java.util.List;


public interface CompanionService {

    // TODO: 파라미터명 통일하고 순서 맞추기

    //동행 게시글 작성
    //동행 게시글 작성
    Long save(CompanionCreateRequest req, Long userId);

    //동행 게시글 전체 조회
    List<CompanionViewResponse> getCompanionList(Long userId);
    //내가 만든 동행 조회
    List<CompanionViewResponse> getCompanionListByHost(Long hostUserId);

    List<CompanionViewResponse> getCompanionListByType(Long userId, String type);
    //동행 카테고리별 조회
    List<CompanionViewResponse> getCompanionListByCategory(String category, Long userId);
    //동행 상세 조회
    CompanionViewResponse getCompanion(Long companionId, Long userId);

    //동행 게시글 수정
    void updateCompanion(Long companionId, CompanionUpdateRequest request);

    // 동행 최대 참여 인원 변경 - 어차피 같은 수정화면에서 업데이트를 진행할 거면 따로 메소드가 나올 필요가 없어보임
    // public CompanionViewResponse updateMaxParticipants(int max);


    // 동행 삭제
    void deleteCompanion(Long hostUserId, Long companionId);

    // 동행 신청 (동행 id, 신청자 id)
    Long applyCompanion(Long companionId, Long applicationId, ApplicationCreateRequest req);

    // 동행 종료 (방장 id, 동행 id)
    void endCompanion(Long hostUserId, Long companionId);

    // 동행 나가기 (Long companionId, Long userId)
    void exitCompanion(Long companionId, Long userId);

    // 동행 참여 처리
    CompanionApplication approveApplication(Long applicationId);

    CompanionApplication rejectApplication(Long applicationId);

    // 동행 참여자 수 조회 (APPROVED)
    int getParticipantCount(Long companionId);

    // 동행 참여자 조회
    List<ParticipantInfoResponse> getParticipants(Long companionId);

    // 동행 가입 신청 목록
    List<ParticipantInfoResponse> getApplicants(Long companionId);


    // 동행 신청 상세 조회
    ApplicationDetailResponse getApplication(Long applicationId);

    void participate(Long companionId, Long participantId);



}
