package com.mandarin.backend.companion.service;

import com.mandarin.backend.companion.dto.*;
import com.mandarin.backend.companion.entity.*;
import com.mandarin.backend.companion.repository.ApplicationRepository;
import com.mandarin.backend.companion.repository.CompanionRepository;
import com.mandarin.backend.companion.repository.ParticipantRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class CompanionServiceImpl implements CompanionService{

    private final CompanionRepository companionRepository;
    private final ParticipantRepository participantRepository;
    private final ApplicationRepository applicationRepository;


    @Override
    public Long save(CompanionCreateRequest req, Long userId) {
        Companion companion = Companion.create(req, userId);
        companionRepository.save(companion);
        return companion.getCompanionId();
    }

    @Override
    public List<CompanionViewResponse> getCompanionList() {
        List<Companion> companionList = companionRepository.findAll();

        return companionList.stream().map(this::toViewResponse).toList();
    }

    @Override
    public List<CompanionViewResponse> getCompanionListByHost(Long hostUserId) {
        // 회원 검증


        List<Companion> companionList = companionRepository.findByHostUserId(hostUserId);

        return companionList.stream().map(this::toViewResponse).toList();
    }

    @Override
    public List<CompanionViewResponse> getCompanionListByType(Long userId, String type) {
        //회원 검증

        List<Companion> companionList = null;
        if (type.equals("hosted")){  //내가 만든 동행
            companionList = companionRepository.findByHostUserId(userId);
        }else{ // 내가 참여한 동행

        }
        return companionList.stream().map(this::toViewResponse).toList();
    }

    @Override
    public List<CompanionViewResponse> getCompanionListByCategory(String category) {
        List<Companion> companionList = companionRepository.findByCategory(category);
        return companionList.stream().map(this::toViewResponse).toList();
    }

    @Override
    public CompanionViewResponse getCompanion(Long companionId) {
        // 만약에 id로 조회했을 때 없으면 ? 이건 어떻게 내려줄건지 생각해보기
        Companion companion = companionRepository.findById(companionId)
                .orElseThrow(()-> new IllegalArgumentException("동행이 존재하지 않습니다."));

        return toViewResponse(companion);
    }

    @Override
    public void updateCompanion(Long companionId, CompanionUpdateRequest request) {
        Companion companion = companionRepository.findById(companionId)
                .orElseThrow(()-> new IllegalArgumentException("동행이 존재하지 않습니다."));

        companion.updateFrom(request);
    }


    @Override
    public void deleteCompanion(Long hostUserId, Long companionId) {
        // 해당 companionId가 있는지 확인 후 없으면 에러 발생
        if(!companionRepository.existsById(companionId)){
            throw new IllegalArgumentException("동행이 존재하지 않습니다.");
        }

        companionRepository.deleteById(companionId);
    }

    @Override
    public Long applyCompanion(Long companionId, Long applicationId, ApplicationCreateRequest req) {
        // 해당 companionId가 있는지 확인 후 없으면 에러 발생
        if(!companionRepository.existsById(companionId)){
            throw new IllegalArgumentException("동행이 존재하지 않습니다.");
        }

        // 이미 신청했다면?

        CompanionApplication application = CompanionApplication.create(req, companionId, applicationId);

        applicationRepository.save(application);

        return application.getApplicationId();
    }

    @Override
    public void endCompanion(Long hostUserId, Long companionId) {
        Companion companion = companionRepository.findById(companionId)
                .orElseThrow(()-> new IllegalArgumentException("동행이 존재하지 않습니다."));

        // 현재 로그인한 유저거 방장인지 확인 로직 - 예정


        // 동행 상태 처리 - status 변경
        companion.updateStatus("CLOSED");
    }

    @Override
    public void exitCompanion(Long companionId, Long userId) {
        if(!companionRepository.existsById(companionId)){
            throw new IllegalArgumentException("동행이 존재하지 않습니다.");
        }

        // 현재 로그인한 유저가 동행을 신청한 유저가 맞는지 확인 로직 - 예정


        CompanionParticipant participant = participantRepository
                .findByCompanionIdAndParticipantId(companionId, userId)
                .orElseThrow(() -> new IllegalArgumentException("동행 참여자가 아닙니다."));

        // 3. 이미 나간 상태인지 체크
        if (participant.getStatus() == ParticipantStatus.LEFT) {
            throw new IllegalStateException("이미 동행을 나갔습니다.");
        }
        participant.updateStatus("LEFT"); // 나감 처리

    }

    @Override
    public void approveCompanion(Long companionApplicationId, Long participantId) {

        CompanionApplication application = applicationRepository.findById(companionApplicationId)
                .orElseThrow(()-> new IllegalArgumentException("동행 신청 내역이 존재하지 않습니다."));

        // 동행 신청을 approved로 변경
        application.updateStatus(ApplicationStatus.APPROVED);

        // 동행 참여자 생성
        CompanionParticipant participant = CompanionParticipant.create(application.getCompanionId(), participantId);
        // 동행 참여자 저장
        participantRepository.save(participant);

    }

    @Override
    public int getParticipantCount(Long companionId) {
        if(!companionRepository.existsById(companionId)){
            throw new IllegalArgumentException("동행이 존재하지 않습니다.");
        }
        return participantRepository.countByCompanionIdAndStatus(companionId, ParticipantStatus.ACTIVE);
    }

    @Override
    public List<ParticipantInfoResponse> getParticipants(Long companionId) {
        if(!companionRepository.existsById(companionId)){
            throw new IllegalArgumentException("동행이 존재하지 않습니다.");
        }

        List<CompanionParticipant> participants =
                participantRepository.findAllByCompanionIdAndStatus(companionId, ParticipantStatus.ACTIVE);


        return participants.stream().map(this::toInfoResponse).toList();
    }

    @Override
    public List<ParticipantInfoResponse> getApplicants(Long companionId) {
        if (!companionRepository.existsById(companionId)) {
            throw new IllegalArgumentException("동행이 존재하지 않습니다.");
        }

        List<CompanionApplication> applications= applicationRepository.findAllByCompanionIdAndStatus(
                companionId,
                ApplicationStatus.REQUESTED
        );

        return applications.stream().map(this::toInfoResponse).toList();
    }



    private CompanionViewResponse toViewResponse(Companion companion) {
        return CompanionViewResponse.builder()
                .title(companion.getTitle())
                .content(companion.getContent())
                // tags는 추후 매핑
                .profileImg(null)
                .userId(String.valueOf(companion.getHostUserId()))
                .ageGroup(null)
                .gender(null)
                .build();
    }

    private ParticipantInfoResponse toInfoResponse(CompanionParticipant participant) {
        return ParticipantInfoResponse.builder()
                .userId(participant.getParticipantId())
                .profileImageUrl(null)
                .nickname("야구 광인")
                .build();
    }

    private ParticipantInfoResponse toInfoResponse(CompanionApplication application) {
        // TODO: User JOIN해서 nickname / profileImageUrl 조회하도록 리팩토링 필요
        return ParticipantInfoResponse.builder()
                .userId(application.getApplicationId())
                .profileImageUrl(null)
                .nickname("야구 광인")
                .build();
    }

}
