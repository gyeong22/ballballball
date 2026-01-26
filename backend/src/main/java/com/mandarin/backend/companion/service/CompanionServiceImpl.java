package com.mandarin.backend.companion.service;

import com.mandarin.backend.companion.dto.CompanionCreateRequest;
import com.mandarin.backend.companion.dto.CompanionUpdateRequest;
import com.mandarin.backend.companion.dto.CompanionViewResponse;
import com.mandarin.backend.companion.entity.Companion;
import com.mandarin.backend.companion.repository.CompanionRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class CompanionServiceImpl implements CompanionService{

    private final CompanionRepository companionRepository;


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
    public void deleteCompanion(Long companionId) {
        // 해당 companionId가 있는지 확인 후 없으면 에러 발생
        if(!companionRepository.existsById(companionId)){
            throw new IllegalArgumentException("동행이 존재하지 않습니다.");
        }

        companionRepository.deleteById(companionId);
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

}
