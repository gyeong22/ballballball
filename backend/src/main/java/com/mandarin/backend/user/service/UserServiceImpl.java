package com.mandarin.backend.user.service;

import com.mandarin.backend.common.s3.S3UrlResolver;
import com.mandarin.backend.companion.repository.ParticipantRepository;
import com.mandarin.backend.ticket.repository.UserAttendanceRepository;
import com.mandarin.backend.user.dto.*;
import com.mandarin.backend.user.entity.BaseballLevel;
import com.mandarin.backend.user.entity.Team;
import com.mandarin.backend.user.entity.User;
import com.mandarin.backend.user.repository.TeamRepository;
import com.mandarin.backend.user.repository.UserRepository;
import com.mandarin.backend.security.jwt.JwtProperties;
import com.mandarin.backend.security.jwt.JwtTokenProvider;
import com.mandarin.backend.security.jwt.RefreshTokenRedisRepository;
import com.mandarin.backend.auth.dto.TokenResponse;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Duration;
import java.util.List;
import java.util.Set;

@Service
public class UserServiceImpl implements UserService {
    private static final Set<String> RESERVED_NICKNAMES =
            Set.of("뽈뽈이", "dohyun");
    private final TeamRepository teamRepository;
    private final UserRepository userRepository;
    private final JwtTokenProvider jwtTokenProvider;
    private final RefreshTokenRedisRepository refreshTokenRedisRepository;
    private final JwtProperties jwtProperties;
    private final S3UrlResolver s3UrlResolver;
    private final UserAttendanceRepository userAttendanceRepository;
    private final ParticipantRepository companionParticipantRepository;
    public UserServiceImpl(TeamRepository teamRepository,
                           UserRepository userRepository,
                           JwtTokenProvider jwtTokenProvider,
                           RefreshTokenRedisRepository refreshTokenRedisRepository,
                           JwtProperties jwtProperties,
                           S3UrlResolver s3UrlResolver, UserAttendanceRepository userAttendanceRepository, ParticipantRepository companionParticipantRepository1) {
        this.teamRepository = teamRepository;
        this.userRepository = userRepository;
        this.jwtTokenProvider = jwtTokenProvider;
        this.refreshTokenRedisRepository = refreshTokenRedisRepository;
        this.jwtProperties = jwtProperties;
        this.s3UrlResolver = s3UrlResolver;
        this.userAttendanceRepository = userAttendanceRepository;
        this.companionParticipantRepository = companionParticipantRepository1;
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
        if (RESERVED_NICKNAMES.contains(nickname)) {
            throw new IllegalArgumentException("사용할 수 없는 닉네임입니다.");
        }
        if(nickname.length() < 2 || nickname.length() > 12) {
            throw new IllegalArgumentException("닉네임은 2~12자여야 합니다.");
        }
        if(!nickname.matches("^[가-힣a-zA-Z0-9_ ]+$")) {
            throw new IllegalArgumentException("닉네임은 한글, 영문, 숫자, 공백, _만 사용할 수 있습니다.");
        }
    }


    @Transactional
    public OnboardingCompleteResponse completeOnboarding(Long userId, OnboardingCompleteRequest req) {
        // userId 가져와 -> 존재하는 userId?
        // 별명 입력 받음? -> 중복 체크 끝?
        // 응원팀 입력 받음?
        // 레벨 입력 받음?
        // 확인->닉네임 중복 체크 한 번 더 -> onboardingComplted = true;

        if (req == null) throw new IllegalArgumentException("요청이 비어있습니다.");
        if (req.getNickname() == null) throw new IllegalArgumentException("닉네임을 입력해주세요.");
        if (req.getTeamId() == null) throw new IllegalArgumentException("응원팀을 선택해주세요.");
        if (req.getLevel() == null) throw new IllegalArgumentException("덕력 레벨을 선택해주세요.");

        String nickname = normalize(req.getNickname());
        validateNickname(nickname);

        User user = userRepository.findById(userId)
                .orElseThrow(() -> new IllegalArgumentException("존재하지 않는 사용자입니다."));

        if (userRepository.existsByNickname(nickname)) {
            throw new IllegalArgumentException("이미 사용 중인 닉네임입니다.");
        }

        Team team = teamRepository.findById(req.getTeamId())
                .orElseThrow(() -> new IllegalArgumentException("존재하지 않는 팀입니다."));

        BaseballLevel level;
        try {
            level = BaseballLevel.valueOf(req.getLevel().trim().toUpperCase());
        } catch (IllegalArgumentException e) {
            throw new IllegalArgumentException("유효하지 않은 덕력 레벨입니다.");
        }

        boolean wasSignupCompleted = Boolean.TRUE.equals(user.getSignupCompleted());
        user.completeOnboarding(nickname, team.getTeamId(), level);

        try {
            userRepository.flush();
        } catch (DataIntegrityViolationException e) {
            throw new IllegalArgumentException("이미 사용 중인 닉네임입니다.");
        }

        TokenResponse token = null;
        if (!wasSignupCompleted && Boolean.TRUE.equals(user.getSignupCompleted())) {
            token = issueTokens(user);
        }

        return new OnboardingCompleteResponse(
                user.getUserId(),
                user.getNickname(),
                user.getFavoriteTeam(),
                user.getBaseballLevel().name(),
                user.getSignupCompleted(),
                token
        );

    }

    @Transactional
    public ProfileUpdateResponse updateMyProfile(Long userId, String rawNickname,String comment){
        User user = userRepository.findById(userId)
                .orElseThrow(()->new IllegalArgumentException("존재하지 않는 사용자입니다."));

        // 닉네임
        if(rawNickname!=null) {
            String nickname = normalize(rawNickname);
            validateNickname(nickname);

            // 닉네임이 실제로 바뀌는 경우
            if (!nickname.equals(user.getNickname())) {
                if (userRepository.existsByNicknameAndUserIdNot(nickname, userId)) {
                    throw new IllegalArgumentException("이미 사용 중인 닉네임입니다.");
                }
                user.setNickname(nickname);
            }
        }

        // 설명
        if(comment!=null){
            user.setComment(comment);
        }

        // 선택 ..
        try {
            userRepository.flush();
        } catch (DataIntegrityViolationException e) {
            throw new IllegalArgumentException("이미 사용 중인 닉네임입니다.");
        }

        String profileImageUrl = s3UrlResolver.toUrl(user.getProfileImageKey());
        return new ProfileUpdateResponse(
                profileImageUrl,
                user.getNickname(),
                user.getComment()
        );

    }

    @Override
    @Transactional
    public ProfileImageUpdateResponse updateProfileImage(Long userId, ProfileImageUpdateRequest req) {
        User user = userRepository.findById(userId)
                .orElseThrow( () -> new IllegalArgumentException("존재하지 않는 사용자입니다."));

        String key = req.key();
        if (key==null || key.isBlank()) {
            throw new IllegalArgumentException("key는 필수입니다.");
        }

        // key prefix 검증: 남의 key 박는 것 방지
        String expectedPrefix = "ball3/profile/" + userId + "/";
        if (!key.startsWith(expectedPrefix)) {
            throw new IllegalArgumentException("유효하지 않은 프로필 이미지 key 입니다.");
        }

        // DB에는 key 저장
        user.setProfileImageKey(key);
        userRepository.flush();

        // 응답은 url
        return new ProfileImageUpdateResponse(key, s3UrlResolver.toUrl(key));
    }

    @Override
    @Transactional(readOnly = true)
    public UserResponse getProfile(Long viewerId, Long targetUserId) {

        User user = userRepository.findById(targetUserId)
                .orElseThrow(() -> new IllegalArgumentException("존재하지 않는 사용자입니다."));

        boolean canEdit = viewerId != null && viewerId.equals(targetUserId);

        String favoriteTeamName = null;
        Long favoriteTeamId = user.getFavoriteTeam(); // ← User에 있는 필드
        if (favoriteTeamId != null) {
            favoriteTeamName = teamRepository.findById(favoriteTeamId)
                    .map(Team::getName)
                    .orElse(null);
        }
        String email = canEdit ? user.getEmail() : null;
        String profileImageUrl=s3UrlResolver.toUrl(user.getProfileImageKey());
        long attendanceCount = userAttendanceRepository.countByUserId(targetUserId);
        long companionCount = companionParticipantRepository.countByParticipantId(targetUserId);
        return new UserResponse(
                profileImageUrl,
                user.getNickname(),
                email,
                user.getComment(),
                user.getCompanionTemperature(),
                favoriteTeamName,
                attendanceCount,
                companionCount,// 일단 동행 횟수 0으로 박아둠
                canEdit
        );
    }

    private TokenResponse issueTokens(User user) {
        String role = user.getRole().name();
        String accessToken = jwtTokenProvider.createAccessToken(
                user.getUserId(),
                role,
                user.getSignupCompleted(),
                user.getCompanionSurveyCompleted()
        );
        String refreshToken = jwtTokenProvider.createRefreshToken(user.getUserId(), role);
        Duration ttl = Duration.ofMinutes(jwtProperties.getRefreshExpMin());
        refreshTokenRedisRepository.save(user.getUserId(), refreshToken, ttl);
        boolean signupCompleted = Boolean.TRUE.equals(user.getSignupCompleted());
        return new TokenResponse(accessToken, refreshToken, user.getUserId(), role, false, signupCompleted);
    }


}
