package com.mandarin.backend.companion.service;

import com.mandarin.backend.common.s3.S3UrlResolver;
import com.mandarin.backend.companion.dto.*;
import com.mandarin.backend.companion.entity.*;
import com.mandarin.backend.companion.repository.ApplicationRepository;
import com.mandarin.backend.companion.repository.CompanionRepository;
import com.mandarin.backend.companion.repository.CompanionTagRepository;
import com.mandarin.backend.companion.repository.ParticipantRepository;
import com.mandarin.backend.notification.dto.NotificationEvent;
import com.mandarin.backend.notification.entity.NotificationType;
import com.mandarin.backend.notification.producer.NotificationProducer;
import com.mandarin.backend.outbox.service.EventOutboxService;
import com.mandarin.backend.user.entity.SocialLogin;
import com.mandarin.backend.user.entity.User;
import com.mandarin.backend.user.repository.SocialLoginRepository;
import com.mandarin.backend.user.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;
import java.util.function.Function;
import java.util.stream.Collectors;

@Slf4j
@Service
@RequiredArgsConstructor
public class CompanionServiceImpl implements CompanionService {

    private final CompanionRepository companionRepository;
    private final ParticipantRepository participantRepository;
    private final ApplicationRepository applicationRepository;
    private final CompanionTagRepository companionTagRepository;
    private final UserRepository userRepository;
    private final SocialLoginRepository socialLoginRepository;

    private final NotificationProducer notificationProducer;
    private final S3UrlResolver s3UrlResolver;

    private final EventOutboxService eventOutboxService;


    @Transactional
    @Override
    public Long save(CompanionCreateRequest req, Long userId) {
        log.info("userId : {}", userId);
        Companion companion = Companion.create(req, userId);

        List<CompanionTagRequest> tags = req.getTags();
        if (tags != null) {
            for (CompanionTagRequest tagReq : tags) {
                CompanionTag tag = new CompanionTag(
                        null,
                        tagReq.getTagName(),
                        companion
                );
                companion.addTag(tag);
            }
        }

        companionRepository.save(companion);

        return companion.getCompanionId();
    }

    @Transactional
    @Override
    public void updateCompanion(Long companionId, CompanionUpdateRequest request) {
        Companion companion = companionRepository.findById(companionId)
                .orElseThrow(() -> new IllegalArgumentException("동행이 존재하지 않습니다."));
        companion.updateFrom(request);

        List<CompanionTag> existingTags =
                companionTagRepository.findByCompanion_CompanionId(companionId);

        // 기존 태그 Map
        Map<Long, CompanionTag> existingTagMap =
                existingTags.stream()
                        .collect(Collectors.toMap(
                                CompanionTag::getTagId,
                                Function.identity()
                        ));

        // 요청 tagId Set
        Set<Long> requestTagIds = request.getTags().stream()
                .map(CompanionTagRequest::getTagId)
                .filter(Objects::nonNull)
                .collect(Collectors.toSet());

        // 삭제할 태그 처리
        existingTags.stream()
                .filter(tag -> !requestTagIds.contains(tag.getTagId()))
                .forEach(companionTagRepository::delete);

        // 수정 + 추가
        for (CompanionTagRequest tagReq : request.getTags()) {
            if (tagReq.getTagId() == null) {
                // 신규
                companionTagRepository.save(
                        new CompanionTag(null, tagReq.getTagName(), companion)
                );
            } else {
                // 수정
                CompanionTag tag = existingTagMap.get(tagReq.getTagId());
                if (tag == null) {
                    throw new IllegalArgumentException("태그가 존재하지 않습니다.");
                }
                tag.updateName(tagReq.getTagName());
            }
        }
    }

    @Transactional
    @Override
    public void deleteCompanion(Long hostUserId, Long companionId) {
        Companion companion = companionRepository.findById(companionId)
                .orElseThrow(() -> new IllegalArgumentException("동행이 존재하지 않습니다."));

        if (!Objects.equals(companion.getHostUserId(), hostUserId)) {
            throw new IllegalArgumentException("방장만 동행을 삭제할 수 있습니다.");
        }

        companionRepository.deleteById(companionId);
    }

    @Override
    public List<CompanionViewResponse> getCompanionList(Long userId) {
        List<CompanionViewResponse> baseViews =
                companionRepository.findCompanionBaseViews();
        return buildCompanionViewResponses(baseViews, userId);
    }

    @Override
    public List<CompanionViewResponse> getCompanionListByHost(Long hostUserId) {
        List<CompanionViewResponse> baseViews =
                companionRepository.findCompanionViewByHosted(hostUserId);
        return buildCompanionViewResponses(baseViews, hostUserId);
    }

    @Override
    public List<CompanionViewResponse> getCompanionListByType(Long userId, String type) {
        List<CompanionViewResponse> baseViews;
        log.info("type : {}, userId: {}", type, userId);
        if ("hosted".equals(type)) {  //내가 만든 동행
            baseViews = companionRepository.findCompanionViewByHosted(userId);
            return buildCompanionViewResponses(baseViews, userId);
        } else { //내가 참여한 동행
            baseViews = companionRepository.findCompanionViewByParticipated(userId);
            return buildCompanionViewResponses(baseViews, userId);
        }
    }

    @Override
    public List<CompanionViewResponse> getCompanionListByCategory(String category, Long userId) {
        List<CompanionViewResponse> baseViews =
                companionRepository.findCompanionViewByCategory(CompanionCategory.valueOf(category));
        return buildCompanionViewResponses(baseViews, userId);
    }

    @Override
    public CompanionViewResponse getCompanion(Long companionId, Long userId) {
        CompanionViewResponse baseView =
                companionRepository.findCompanionViewById(companionId)
                        .orElseThrow(() ->
                                new IllegalArgumentException("동행이 존재하지 않습니다.")
                        );

        return buildCompanionViewResponses(
                List.of(baseView),
                userId
        ).get(0);
    }


    @Transactional
    @Override
    public Long applyCompanion(Long companionId, Long applicantId, ApplicationCreateRequest req) {
        Companion companion = companionRepository.findById(companionId)
                .orElseThrow(() -> new IllegalArgumentException("동행이 존재하지 않습니다."));

        // 이미 신청한 경우 (REQUESTED 또는 APPROVED 상태)
        applicationRepository.findByCompanionIdAndApplicantId(companionId, applicantId)
                .ifPresent(existing -> {
                    if (existing.getStatus() == ApplicationStatus.REQUESTED) {
                        throw new IllegalStateException("이미 신청한 동행입니다.");
                    }
                    if (existing.getStatus() == ApplicationStatus.APPROVED) {
                        throw new IllegalStateException("이미 참여중인 동행입니다.");
                    }
                });

        CompanionApplication application =
                CompanionApplication.create(req, companionId, applicantId);

        applicationRepository.save(application);

        notificationProducer.send(new NotificationEvent(
              companion.getHostUserId()  , applicantId, NotificationType.COMPANION_APPLY, companionId, "동행 신청이 있습니다"
        ));

        return application.getCompanionApplicationId();
    }



    @Transactional
    @Override
    public void exitCompanion(Long companionId, Long userId) {
        if (!companionRepository.existsById(companionId)) {
            throw new IllegalArgumentException("동행이 존재하지 않습니다.");
        }

        // TODO: 현재 로그인한 유저가 동행을 신청한 유저가 맞는지 확인 로직 - 예정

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
    public CompanionApplication approveApplication(Long applicationId) {
        CompanionApplication application = applicationRepository.findById(applicationId)
                .orElseThrow(() -> new IllegalArgumentException("동행 신청 내역이 존재하지 않습니다."));

        //동행 참여 승인 REQUESTED -> APPROVED
        application.updateStatus(ApplicationStatus.APPROVED);

        // 이미 참여한 유저인지 확인
        participantRepository.findByCompanionIdAndParticipantId(
                application.getCompanionId(), application.getApplicantId()
        ).ifPresent(existing -> {
            if (existing.getStatus() == ParticipantStatus.ACTIVE) {
                throw new IllegalStateException("이미 참여중인 동행입니다.");
            }
        });

        // 동행 참여자 생성
        CompanionParticipant participant =
                CompanionParticipant.create(application.getCompanionId(), application.getApplicantId(), "MEMBER");

        participantRepository.save(participant);

        Companion companion = companionRepository.findById(application.getCompanionId())
                .orElseThrow(() -> new IllegalArgumentException("동행이 존재하지 않습니다."));

        notificationProducer.send(new NotificationEvent(
                 application.getApplicantId() , companion.getHostUserId(), NotificationType.COMPANION_APPROVED, application.getCompanionId(), "동행이 승인되어 있습니다"
        ));

        return application;
    }


    @Transactional
    @Override
    public CompanionApplication rejectApplication(Long applicationId) {

        CompanionApplication application = applicationRepository.findById(applicationId)
                .orElseThrow(() -> new IllegalArgumentException("신청이 존재하지 않습니다."));

        // 상태 전이 검증
        if (application.getStatus() != ApplicationStatus.REQUESTED) {
            throw new IllegalStateException("대기 상태의 신청만 거절할 수 있습니다.");
        }

        application.reject(); // status = REJECTED

        return application;
    }


    @Transactional
    @Override
    public void endCompanion(Long hostUserId, Long companionId) {
        Companion companion = companionRepository.findById(companionId)
                .orElseThrow(() -> new IllegalArgumentException("동행이 존재하지 않습니다."));

        // 현재 로그인한 유저가 방장인지 확인 로직
        if (!Objects.equals(companion.getHostUserId(), hostUserId)){
            throw new IllegalArgumentException("방장만 동행을 종료할 수 있습니다.");
        }

        companion.updateStatus("CLOSE"); // 동행 종료 처리

        // 동행 참여자 모두에게 동행이 종료되었다고 알림 보내기 (호스트 제외)
        for (ParticipantInfoResponse participant : getParticipants(companionId)) {
            if (participant.getUserId().equals(hostUserId)) continue;

            try {
                notificationProducer.send(new NotificationEvent(
                        participant.getUserId(), hostUserId, NotificationType.COMPANION_ENDED, companionId, "동행이 종료되었습니다."
                ));
            } catch (Exception e) {
                log.error("동행 종료 알림 전송 실패: companionId={}, userId={}", companionId, participant.getUserId(), e);
            }
        }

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
    @Transactional(readOnly = true)
    public ApplicationDetailResponse getApplication(Long applicationId) {

        CompanionApplication application = applicationRepository.findById(applicationId)
                .orElseThrow(() -> new IllegalArgumentException("동행 신청 내역이 존재하지 않습니다."));


        Companion companion = companionRepository.findById(application.getCompanionId())
                .orElseThrow(() -> new IllegalArgumentException("동행 정보가 존재하지 않습니다."));

        User user = userRepository.findById(application.getApplicantId())
                .orElseThrow(() -> new IllegalArgumentException("신청 유저가 존재하지 않습니다."));

        SocialLogin socialLogin = socialLoginRepository.findByUser(user).orElse(null);

        return new ApplicationDetailResponse(
                application.getCompanionApplicationId(),
                application.getCreatedAt(),
                application.getMessage(),
                companion.getCompanionId(),
                companion.getTitle(),
                application.getApplicantId(),
                user.getNickname(),
                socialLogin != null ? socialLogin.getAgeRange() : null,
                socialLogin != null ? socialLogin.getGender() : null,
                s3UrlResolver.toUrl(user.getProfileImageKey())
        );
    }

    @Override
    public void participate(Long companionId, Long participantId) {
        CompanionParticipant participant = CompanionParticipant.create(companionId, participantId, "HOST");
        participantRepository.save(participant);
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
            if (v.getUser() != null) {
                v.getUser().setProfileImg(s3UrlResolver.toUrl(v.getUser().getProfileImg()));
            }
        });
        return baseViews;
    }


    private ParticipantInfoResponse toInfoResponse(CompanionParticipant participant) {
        User user = userRepository.findById(participant.getParticipantId())
                .orElseThrow(() -> new IllegalArgumentException("유저가 존재하지 않습니다."));
        return ParticipantInfoResponse.builder()
                .userId(participant.getParticipantId())
                .profileImageKey(s3UrlResolver.toUrl(user.getProfileImageKey()))
                .nickname(user.getNickname())
                .build();
    }

    private ParticipantInfoResponse toInfoResponse(CompanionApplication application) {
        User user = userRepository.findById(application.getApplicantId())
                .orElseThrow(() -> new IllegalArgumentException("유저가 존재하지 않습니다."));
        return ParticipantInfoResponse.builder()
                .applicationId(application.getCompanionApplicationId())
                .userId(application.getApplicantId())
                .profileImageKey(s3UrlResolver.toUrl(user.getProfileImageKey()))
                .nickname(user.getNickname())
                .build();
    }
}
