package com.mandarin.backend.ticket.service.extract;

import com.mandarin.backend.ticket.dto.OcrLineDto;
import com.mandarin.backend.ticket.dto.OcrResultDto;
import com.mandarin.backend.ticket.service.TeamAliasDictionary;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * TeamExtractor (안전 설계 버전)
 *
 * 목표:
 *  1) 부분매칭/추측(fallback 보완)으로 엉뚱한 팀이 저장되는 문제를 방지한다.
 *  2) 티켓에서 홈팀이 로고인 경우(텍스트 없음)는 정상적으로 UNKNOWN_TEAM 처리한다.
 *  3) 원정팀 텍스트가 "LG", "KT", "NC" 처럼 2글자 대문자 약칭인 케이스를 안전하게 허용한다.
 *
 * 핵심 정책:
 *  - 팀 alias 매칭은 기본적으로 "정규화 + 구문 완전일치(containsExactPhrase)"만 허용한다.
 *  - 단, 2글자 영문 약칭(LG/KT/NC 등)은 오탐이 많으므로
 *      "raw 텍스트에서 대문자 단독 토큰"일 때만 허용한다.
 *  - VS 라인에서 한쪽만 잡혀도 반대편을 전체 텍스트에서 추측해 채우지 않는다(추측 금지).
 */
@Component
@RequiredArgsConstructor
public class TeamExtractor {

    private final TeamAliasDictionary dict;

    public record Teams(String homeTeam, String awayTeam) {}

    /** UNKNOWN 상수: DB 저장 및 downstream에서 null 대신 사용 권장 */
    private static final String UNKNOWN_TEAM = "UNKNOWN_TEAM";

    /**
     * 티켓은 "VS"만 존재한다고 했으므로 VS만 탐지한다.
     * 단, OCR이 "V S"처럼 공백을 끼워 넣는 경우를 커버하기 위해 v\\s*s 허용.
     *
     * 예) "LG TWINS VS" / "LG TWINS V S"
     */
    private static final Pattern VS_PATTERN = Pattern.compile("(?i)\\bv\\s*s\\b");

    /**
     * 2글자 영문 약칭은 raw에서만 "대문자 단독 토큰"으로 매칭한다.
     * (normalize를 거치면 소문자로 바뀌어 대문자 여부를 잃기 때문)
     */
    private static final Pattern TWO_LETTER_ENGLISH_PATTERN = Pattern.compile("^[A-Za-z]{2}$");

    public ExtractResult<Teams> extract(OcrResultDto ocr) {
        if (ocr == null) return ExtractResult.empty();

        // rawText + lines를 합쳐 전체 텍스트를 구성 (VS 탐지를 위해 라인 구분 유지)
        String allRaw = buildAllText(ocr);

        // 정규화된 전체 텍스트(구문 완전일치 매칭용)
        String allNorm = normalize(allRaw);

        // 1) VS 문맥 우선 (가장 신뢰 높음, 단 추측 보완 금지)
        ExtractResult<Teams> byVs = extractByVsContext(allRaw);
        if (byVs.isPresent()) return byVs;

        // 2) fallback: 전체 텍스트에서 팀 후보 수집(완전일치 + 2글자 대문자 예외)
        List<String> teams = findTeams(allRaw, allNorm);

        if (teams.isEmpty()) return ExtractResult.empty();

        if (teams.size() == 1) {
            // 로고 홈팀 정책:
            // - 텍스트로 팀이 하나만 잡히면 홈팀은 로고일 가능성이 높으므로 UNKNOWN_TEAM으로 둔다.
            // - 잡힌 팀(대부분 원정팀 텍스트)을 awayTeam에 둔다. (방향 확정이 아니라 "known을 담는 자리"로 사용)
            return new ExtractResult<>(
                    new Teams(UNKNOWN_TEAM, teams.get(0)),
                    0.55,
                    shorten(allRaw.trim(), 140)
            );
        }

        /**
         * ⚠️ 중요: fallback에서 2팀이 잡혔다고 해서 home/away 방향을 확정하는 것은 위험하다.
         * - VS 라인이 아니라 "전체 텍스트"에서 2팀이 잡힌 건,
         *   레이아웃/위치가 일정하지 않아 좌우/상하 기준으로 방향을 판단하기 어렵다.
         *
         * MVP 안전정책(추천):
         *  - DB 저장은 UNKNOWN_TEAM / UNKNOWN_TEAM 로 두고,
         *  - evidence에 후보(candidates)를 남겨 review에서 확정하도록 한다.
         *
         * 만약 너희 도메인에서 "fallback에서도 방향 확정이 필요"하다면,
         * 그때는 좌/우 위치(bbox) 기반 등 별도의 확정 규칙을 도입해야 한다.
         */
        String evidence = "candidates=" + teams.get(0) + "," + teams.get(1) + " | " + shorten(allRaw.trim(), 120);
        return new ExtractResult<>(
                new Teams(UNKNOWN_TEAM, UNKNOWN_TEAM),
                0.60,
                evidence
        );
    }

    /**
     * VS 라인 중심으로 팀을 찾는다.
     * - "VS" 기준으로 좌/우를 나누고,
     * - 좌/우 각각에서 팀을 찾는다.
     *
     * 정책:
     *  - 좌/우 둘 다 잡히면 (방향 확정 가능성이 상대적으로 높음) 그대로 반환
     *  - 한쪽만 잡히면 UNKNOWN_TEAM + known 으로 반환
     *  - 절대 전체 텍스트에서 "반대편 팀 추측"으로 보완하지 않는다 (오탐 방지)
     */
    private ExtractResult<Teams> extractByVsContext(String rawAllText) {
        List<String> lines = splitToCandidateLines(rawAllText);

        for (String line : lines) {
            if (line == null || line.isBlank()) continue;

            Matcher m = VS_PATTERN.matcher(line);
            if (!m.find()) continue;

            // VS 기준 좌/우 raw 텍스트 (2글자 대문자 토큰 판단 위해 raw도 유지)
            String rawLeft = line.substring(0, m.start());
            String rawRight = line.substring(m.end());

            // 정규화 텍스트 (구문 완전일치 매칭)
            String leftNorm = normalize(rawLeft);
            String rightNorm = normalize(rawRight);

            // 좌/우 각각 "가장 그럴듯한 1개" 팀 선택
            String leftTeam = findBestSingleTeam(rawLeft, leftNorm);
            String rightTeam = findBestSingleTeam(rawRight, rightNorm);

            // 둘 다 잡히면: VS 문맥 기반이라 신뢰 높음
            if (leftTeam != null && rightTeam != null) {
                return new ExtractResult<>(
                        new Teams(leftTeam, rightTeam),
                        0.90,
                        shorten(line.trim(), 140)
                );
            }

            // 한쪽만 잡히면: 로고/부분 인식 케이스로 보고 UNKNOWN_TEAM + known
            if (leftTeam != null || rightTeam != null) {
                String known = (leftTeam != null) ? leftTeam : rightTeam;
                return new ExtractResult<>(
                        new Teams(UNKNOWN_TEAM, known),
                        0.60,
                        shorten(line.trim(), 140)
                );
            }
        }

        return ExtractResult.empty();
    }

    /**
     * raw + normalized에서 팀 후보를 수집하여 점수화 후 내림차순으로 반환
     *
     * - 일반 alias: normalize + containsExactPhrase(구문 완전일치)로만 매칭
     * - 2글자 영문 alias(LG/KT/NC 등): raw에서 "대문자 단독 토큰"일 때만 매칭
     */
    private List<String> findTeams(String rawText, String normalizedText) {
        Map<String, Integer> score = new HashMap<>();

        for (var e : dict.snapshot()) {
            String aliasNorm = e.alias();
            if (aliasNorm == null || aliasNorm.isBlank()) continue;

            // 2글자 영문 약칭(LG/KT/NC 등)은 raw에서만 "대문자 단독 토큰"으로 허용
            if (isTwoLetterEnglishAlias(aliasNorm)) {
                String tokenUpper = aliasNorm.trim().toUpperCase(Locale.ROOT);

                if (containsUppercaseToken(rawText, tokenUpper)) {
                    // 2글자 약칭은 오탐 여지가 있으므로 가중치는 과하지 않게
                    score.merge(e.code(), 2, Integer::sum);
                }
                continue;
            }


            if (!isSafeAlias(aliasNorm)) continue;

            if (containsExactPhrase(normalizedText, aliasNorm)) {
                // 긴 alias일수록 신뢰도 가중치 (최대 5)
                score.merge(e.code(), Math.min(5, aliasNorm.length()), Integer::sum);
            }
        }

        return score.entrySet().stream()
                .sorted((a, b) -> Integer.compare(b.getValue(), a.getValue()))
                .map(Map.Entry::getKey)
                .toList();
    }

    private String findBestSingleTeam(String rawText, String normalizedText) {
        List<String> teams = findTeams(rawText, normalizedText);
        return teams.isEmpty() ? null : teams.get(0);
    }

    /**
     * "안전한 alias"만 허용한다.
     * - 단일 토큰 영문은 3글자 이상만 허용 (2글자는 별도 처리: 대문자 단독 토큰 규칙)
     * - 2토큰 이상(예: "lg twins")은 허용
     * - 한글 2글자(예: "한화")는 허용 가능(실제 alias 정책에 따라 조정)
     */
    private boolean isSafeAlias(String aliasNorm) {
        if (aliasNorm == null || aliasNorm.isBlank()) return false;

        String[] tokens = aliasNorm.split(" ");
        if (tokens.length == 1) {
            String t = tokens[0];

            // 한글만으로 이뤄진 단일 토큰은 2글자라도 허용 (예: "한화")
            boolean isKoreanOnly = t.chars().allMatch(ch -> ch >= '가' && ch <= '힣');
            if (isKoreanOnly) return true;

            // 영문/숫자 단일 토큰은 3글자 이상만 허용 (예: kia, ssg)
            return t.length() >= 3;
        }
        // 2토큰 이상은 비교적 안전 (예: "lg twins", "nc dinos")
        return true;
    }

    /**
     * normalizedText 안에 normalizedAlias가 "단독 구문"으로 포함되는지 검사한다.
     * - 부분매칭 방지 목적: " kia " 형태로만 매칭되도록 padding
     */
    private static boolean containsExactPhrase(String normalizedText, String normalizedAlias) {
        String padded = " " + normalizedText + " ";
        String target = " " + normalizedAlias + " ";
        return padded.contains(target);
    }

    /**
     * 정규화:
     * - 소문자화
     * - 영문/숫자/한글만 유지하고 나머지는 공백으로 변환
     * - 공백을 1개로 압축
     *
     * 중요: 공백을 제거하면 부분매칭 오탐이 폭증하므로 "유지"한다.
     */
    private static String normalize(String s) {
        if (s == null) return "";
        String lower = s.toLowerCase(Locale.ROOT);
        lower = lower.replaceAll("[^0-9a-z가-힣]+", " ");
        lower = lower.replaceAll("\\s+", " ").trim();
        return lower;
    }

    private static boolean isTwoLetterEnglishAlias(String aliasRaw) {
        String a = aliasRaw.trim();
        return TWO_LETTER_ENGLISH_PATTERN.matcher(a).matches();
    }

    /**
     * rawText 안에 tokenUpper(예: "LG")가
     * - 영문/숫자에 붙지 않은 "단독 토큰"으로 존재하는지 검사한다.
     *
     * 예)
     *  - "LG TWINS VS" -> true
     *  - "LGU+" -> false
     *  - "ELG" -> false
     */
    private static boolean containsUppercaseToken(String rawText, String tokenUpper) {
        if (rawText == null || tokenUpper == null || tokenUpper.isBlank()) return false;

        Pattern p = Pattern.compile("(?<![A-Za-z0-9])" + Pattern.quote(tokenUpper) + "(?![A-Za-z0-9])");
        return p.matcher(rawText).find();
    }

    private static List<String> splitToCandidateLines(String rawAllText) {
        if (rawAllText == null) return List.of();
        String[] parts = rawAllText.split("\\R+");
        if (parts.length > 1) return Arrays.asList(parts);
        return List.of(rawAllText);
    }

    private static String buildAllText(OcrResultDto ocr) {
        String raw = nvl(ocr.rawText());
        String mergedLines = (ocr.lines() == null ? List.<OcrLineDto>of() : ocr.lines())
                .stream()
                .map(OcrLineDto::text)
                .filter(t -> t != null && !t.isBlank())
                // VS 탐지를 위해 라인 구분 유지(줄바꿈)
                .reduce("", (a, b) -> a + "\n" + b);

        return raw + "\n" + mergedLines;
    }

    private static String shorten(String s, int max) {
        if (s == null) return null;
        if (s.length() <= max) return s;
        return s.substring(0, max) + "...";
    }

    private static String nvl(String s) {
        return s == null ? "" : s;
    }
}
