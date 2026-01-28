package com.mandarin.backend.companion.service;

import com.mandarin.backend.companion.dto.*;
import com.mandarin.backend.companion.entity.*;
import com.mandarin.backend.companion.repository.ApplicationRepository;
import com.mandarin.backend.companion.repository.CompanionRepository;
import com.mandarin.backend.companion.repository.CompanionTagRepository;
import com.mandarin.backend.companion.repository.ParticipantRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;
import java.util.stream.Collectors;

@Slf4j
@Service
@RequiredArgsConstructor
public class CompanionServiceImpl implements CompanionService {

    private final CompanionRepository companionRepository;
    private final ParticipantRepository participantRepository;
    private final ApplicationRepository applicationRepository;
    private final CompanionTagRepository companionTagRepository;


    @Override
    public Long save(CompanionCreateRequest req, Long userId) {
        Companion companion = Companion.create(req, userId);
        companionRepository.save(companion);
        return companion.getCompanionId();
    }

    @Transactional
    @Override
    public void updateCompanion(Long companionId, CompanionUpdateRequest request) {
        Companion companion = companionRepository.findById(companionId)
                .orElseThrow(() -> new IllegalArgumentException("동행이 존재하지 않습니다."));
        companion.updateFrom(request);
    }

    @Override
    public void deleteCompanion(Long hostUserId, Long companionId) {
        if (!companionRepository.existsById(companionId)) {
            throw new IllegalArgumentException("동행이 존재하지 않습니다.");
        }
        companionRepository.deleteById(companionId);
    }

    @Override
    public List<CompanionViewResponse> getCompanionList(Long userId) {
        log.info("네?");
        List<CompanionViewResponse> baseViews =
                companionRepository.findCompanionBaseViews();
        log.info("in~!~!~!");
        log.info("response : {}", baseViews);
        return buildCompanionViewResponses(baseViews, 1L);
    }

    @Override
    public List<CompanionViewResponse> getCompanionListByHost(Long hostUserId) {
        List<CompanionViewResponse> baseViews =
                companionRepository.findCompanionViewByHosted(hostUserId);
        return buildCompanionViewResponses(baseViews, null);
    }

    @Override
    public List<CompanionViewResponse> getCompanionListByType(Long userId, String type) {
        List<CompanionViewResponse> baseViews;

        if ("hosted".equals(type)) {  //내가 만든 동행
            baseViews = companionRepository.findCompanionViewByHosted(userId);
            return buildCompanionViewResponses(baseViews, null);
        } else { //내가 참여한 동행
            baseViews = companionRepository.findCompanionViewByParticipated(userId);
            return buildCompanionViewResponses(baseViews, userId);
        }
    }

    @Override
    public List<CompanionViewResponse> getCompanionListByCategory(String category) {
        List<CompanionViewResponse> baseViews =
                companionRepository.findCompanionViewByCategory(CompanionCategory.valueOf(category));
        return buildCompanionViewResponses(baseViews, null);
    }

    @Override
    public CompanionViewResponse getCompanion(Long companionId) {
        CompanionViewResponse baseView =
                companionRepository.findCompanionViewById(companionId)
                        .orElseThrow(() ->
                                new IllegalArgumentException("동행이 존재하지 않습니다.")
                        );

        return buildCompanionViewResponses(
                List.of(baseView),
                null
        ).get(0);
    }


    @Override
    public Long applyCompanion(Long companionId, Long applicationId, ApplicationCreateRequest req) {
        if (!companionRepository.existsById(companionId)) {
            throw new IllegalArgumentException("동행이 존재하지 않습니다.");
        }

        // 이미 신청했다면?


        CompanionApplication application =
                CompanionApplication.create(req, companionId, applicationId);

        applicationRepository.save(application);

        return application.getApplicationId();
    }



    @Transactional
    @Override
    public void exitCompanion(Long companionId, Long userId) {
        if (!companionRepository.existsById(companionId)) {
            throw new IllegalArgumentException("동행이 존재하지 않습니다.");
        }

        // 현재 로그인한 유저가 동행을 신청한 유저가 맞는지 확인 로직 - 예정

        CompanionParticipant participant =
                participantRepository.findByCompanionIdAndParticipantId(companionId, userId)
                        .orElseThrow(() -> new IllegalArgumentException("동행 참여자가 아닙니다."));

        if (participant.getStatus() == ParticipantStatus.LEFT) {
            throw new IllegalStateException("이미 동행을 나갔습니다.");
        }

        participant.updateStatus("LEFT");  //나감 처리
    }

    @Transactional
    @Override
    public void approveApplication(Long applicationId) {
        CompanionApplication application = applicationRepository.findById(applicationId)
                .orElseThrow(() -> new IllegalArgumentException("동행 신청 내역이 존재하지 않습니다."));

        //동행 참여 승인 REQUESTED -> APPROVED
        application.updateStatus(ApplicationStatus.APPROVED);

        // 동행 참여자 생성
        CompanionParticipant participant =
                CompanionParticipant.create(application.getCompanionId(), application.getApplicationId());

        participantRepository.save(participant);
    }

    @Transactional
    @Override
    public void endCompanion(Long hostUserId, Long companionId) {
        Companion companion = companionRepository.findById(companionId)
                .orElseThrow(() -> new IllegalArgumentException("동행이 존재하지 않습니다."));

        // 현재 로그인한 유저가 방장인지 확인 로직

        companion.updateStatus("CLOSE"); // 동행 종료 처리
    }


    @Override
    public int getParticipantCount(Long companionId) {
        if (!companionRepository.existsById(companionId)) {
            throw new IllegalArgumentException("동행이 존재하지 않습니다.");
        }
        return participantRepository.countByCompanionIdAndStatus(
                companionId,
                ParticipantStatus.ACTIVE
        );
    }

    @Override
    public List<ParticipantInfoResponse> getParticipants(Long companionId) {
        if (!companionRepository.existsById(companionId)) {
            throw new IllegalArgumentException("동행이 존재하지 않습니다.");
        }

        return participantRepository
                .findAllByCompanionIdAndStatus(companionId, ParticipantStatus.ACTIVE)
                .stream()
                .map(this::toInfoResponse)
                .toList();
    }

    @Override
    public List<ParticipantInfoResponse> getApplicants(Long companionId) {
        if (!companionRepository.existsById(companionId)) {
            throw new IllegalArgumentException("동행이 존재하지 않습니다.");
        }

        return applicationRepository
                .findAllByCompanionIdAndStatus(companionId, ApplicationStatus.REQUESTED)
                .stream()
                .map(this::toInfoResponse)
                .toList();
    }

    @Override
    public ApplicationDetailResponse getAppliation(Long applicationId) {
        return null;
    }


    private List<CompanionViewResponse> buildCompanionViewResponses(
            List<CompanionViewResponse> baseViews,
            Long userId
    ) {
        if (baseViews.isEmpty()) {
            return baseViews;
        }

        List<Long> companionIds = baseViews.stream()
                .map(CompanionViewResponse::getCompanionId)
                .toList();

        Map<Long, List<CompanionTagResponse>> tagMap =
                companionTagRepository.findTagsByCompanionIds(companionIds)
                        .stream()
                        .collect(Collectors.groupingBy(
                                CompanionTagResponse::getCompanionId
                        ));

        Map<Long, Integer> countMap =
                participantRepository.countParticipants(companionIds)
                        .stream()
                        .collect(Collectors.toMap(
                                row -> (Long) row[0],
                                row -> ((Long) row[1]).intValue()
                        ));

        Set<Long> participatedSet = userId == null
                ? Set.of()
                : new HashSet<>(
                participantRepository.findParticipatedCompanionIds(
                        userId, companionIds
                )
        );

        baseViews.forEach(v -> {
            Long id = v.getCompanionId();
            v.setTags(tagMap.getOrDefault(id, List.of()));
            v.setCurrentParticipants(countMap.getOrDefault(id, 0));
            v.setParticipate(participatedSet.contains(id));
        });

        return baseViews;
    }


    private ParticipantInfoResponse toInfoResponse(CompanionParticipant participant) {
        return ParticipantInfoResponse.builder()
                .userId(participant.getParticipantId())
                .profileImageUrl(null)
                .nickname("야구 광인")
                .build();
    }

    private ParticipantInfoResponse toInfoResponse(CompanionApplication application) {
        return ParticipantInfoResponse.builder()
                .userId(application.getApplicationId())
                .profileImageUrl(null)
                .nickname("야구 광인")
                .build();
    }
}
