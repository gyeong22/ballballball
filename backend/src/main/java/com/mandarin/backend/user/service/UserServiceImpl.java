package com.mandarin.backend.user.service;

import com.mandarin.backend.user.dto.*;
import com.mandarin.backend.user.entity.BaseballLevel;
import com.mandarin.backend.user.entity.Team;
import com.mandarin.backend.user.entity.User;
import com.mandarin.backend.user.repository.TeamRepository;
import com.mandarin.backend.user.repository.UserRepository;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class UserServiceImpl implements UserService {
    private final TeamRepository teamRepository;
    private final UserRepository userRepository;
    public UserServiceImpl(TeamRepository teamRepository, UserRepository userRepository) {
        this.teamRepository = teamRepository;
        this.userRepository = userRepository;
    }

    public List<TeamResponse> getTeams(){
        List<Team> teams = teamRepository.findByOrderByTeamIdAsc();
        return teams.stream()
                .map(t -> TeamResponse.builder()
                        .teamId(t.getTeamId())
                        .name(t.getName())
                        .code(t.getCode())
                        .build())
                .toList();
    }

    public List<BaseballLevelResponse> getBaseballLevels() {
        return List.of(
                new BaseballLevelResponse("NEWBIE", "뉴비"),
                new BaseballLevelResponse("VETERAN", "고인물")
        );
    }

    public NicknameCheckResponse checkNicknameAvailable(String rawNickname) {
        String nickname = normalize(rawNickname);
        validateNickname(nickname);
        boolean exists = userRepository.existsByNickname(nickname);
        return new NicknameCheckResponse(!exists); // 존재하지 않다면 사용 가능
    }

    // 공백 제거, 중간 공백 모두 1칸 취급
    private String normalize(String nickname) {
        if(nickname == null) {
            return null;
        }
        String trimmed = nickname.trim();
        return trimmed.replaceAll("\\s{2,}"," ");
    }
    // 닉네임 사용 가능 문자 확인
    private void validateNickname(String nickname) {
        if(nickname==null || nickname.isBlank()) {
            throw new IllegalArgumentException("닉네임을 입력해주세요.");
        }
        if(nickname.length() < 2 || nickname.length() > 12) {
            throw new IllegalArgumentException("닉네임은 2~12자여야 합니다.");
        }
        if(!nickname.matches("^[가-힣a-zA-Z0-9_]+$")) {
            throw new IllegalArgumentException("닉네임은 한글, 영문, 숫자, 공백, _만 사용할 수 있습니다.");
        }
    }


    @Transactional
    public OnboardingCompleteResponse completeResponse(Long userId, OnboardingCompleteRequest req) {
        // userId 가져와 -> 존재하는 userId?
        // 별명 입력 받음? -> 중복 체크 끝?
        // 응원팀 입력 받음?
        // 레벨 입력 받음?
        // 확인->닉네임 중복 체크 한 번 더 -> onboardingComplted = true;
        User user = userRepository.findById(userId).orElseThrow(() -> new IllegalArgumentException("존재하지 않는 사용자입니다."));

        String nickname = normalize(req.getNickname());
        validateNickname(nickname);

        if(userRepository.existsByNickname(nickname)) {
            throw new IllegalArgumentException("이미 사용 중인 닉네임입니다.");
        }

        Team team = teamRepository.findById(req.getTeamId()).orElseThrow(() -> new IllegalArgumentException("존재하지 않는 팀입니다."));

        BaseballLevel level;
        try {
            level = BaseballLevel.valueOf(req.getLevel().trim().toUpperCase());
        } catch (IllegalArgumentException e) {
            throw new IllegalArgumentException("유효하지 않은 덕력 레벨입니다.");
        }

        user.completeOnboarding(nickname, team.getTeamId(), level);

        try {
            // flush로 즉시 unique 위반 감지(권장)
            userRepository.flush();
        } catch (DataIntegrityViolationException e) {
            // DB에서 닉네임 unique 터진 경우
            throw new IllegalArgumentException("이미 사용 중인 닉네임입니다.");
        }

        return new OnboardingCompleteResponse(
                user.getUserId(),
                user.getNickname(),
                user.getFavoriteTeam(),
                user.getBaseballLevel().name(),
                true
        );

    }


}
