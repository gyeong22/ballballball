package com.mandarin.backend.balance.repository;

import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Component;

import java.time.Duration;
import java.time.OffsetDateTime;
import java.util.Map;
import java.util.Set;

@Component
public class BalanceGameRedisRepository {

    private static final String KEY_GAME = "BG:GAME:";
    private static final String KEY_ACTIVE_IDS = "BG:ACTIVE_IDS";
    private static final String KEY_VOTE_COUNT = "BG:VOTE_COUNT:";
    private static final String KEY_USER_VOTED = "BG:USER_VOTED:";

    private static final Duration DEFAULT_TTL = Duration.ofDays(8);

    private final StringRedisTemplate redisTemplate;

    public BalanceGameRedisRepository(StringRedisTemplate redisTemplate) {
        this.redisTemplate = redisTemplate;
    }

    public void saveGame(Long postId, String question, String optionA, String optionB, OffsetDateTime expiredAt) {
        String key = KEY_GAME + postId;
        Map<String, String> fields = Map.of(
                "question", question,
                "optionA", optionA,
                "optionB", optionB,
                "expiredAt", expiredAt.toString()
        );
        redisTemplate.opsForHash().putAll(key, fields);
        redisTemplate.expire(key, DEFAULT_TTL);

        redisTemplate.opsForSet().add(KEY_ACTIVE_IDS, String.valueOf(postId));
        redisTemplate.expire(KEY_ACTIVE_IDS, DEFAULT_TTL);

        redisTemplate.opsForValue().set(KEY_VOTE_COUNT + postId + ":A", "0", DEFAULT_TTL);
        redisTemplate.opsForValue().set(KEY_VOTE_COUNT + postId + ":B", "0", DEFAULT_TTL);
    }

    public Set<String> getActiveGameIds() {
        Set<String> ids = redisTemplate.opsForSet().members(KEY_ACTIVE_IDS);
        return ids != null ? ids : Set.of();
    }

    public Map<Object, Object> getGameInfo(Long postId) {
        return redisTemplate.opsForHash().entries(KEY_GAME + postId);
    }

    public String getUserChoice(Long postId, Long userId) {
        Object val = redisTemplate.opsForHash().get(KEY_USER_VOTED + postId, String.valueOf(userId));
        return val != null ? val.toString() : null;
    }

    public void recordVote(Long postId, Long userId, String choice) {
        String userKey = KEY_USER_VOTED + postId;
        redisTemplate.opsForHash().put(userKey, String.valueOf(userId), choice);
        redisTemplate.expire(userKey, DEFAULT_TTL);

        redisTemplate.opsForValue().increment(KEY_VOTE_COUNT + postId + ":" + choice);
    }

    public long getVoteCount(Long postId, String choice) {
        String val = redisTemplate.opsForValue().get(KEY_VOTE_COUNT + postId + ":" + choice);
        return val != null ? Long.parseLong(val) : 0L;
    }

    public void clearAll() {
        Set<String> activeIds = getActiveGameIds();
        for (String id : activeIds) {
            redisTemplate.delete(KEY_GAME + id);
            redisTemplate.delete(KEY_VOTE_COUNT + id + ":A");
            redisTemplate.delete(KEY_VOTE_COUNT + id + ":B");
            redisTemplate.delete(KEY_USER_VOTED + id);
        }
        redisTemplate.delete(KEY_ACTIVE_IDS);
    }

    public boolean hasActiveGames() {
        Long size = redisTemplate.opsForSet().size(KEY_ACTIVE_IDS);
        return size != null && size > 0;
    }
}
