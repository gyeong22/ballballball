package com.mandarin.backend.ticket.service.extract;

import com.mandarin.backend.ticket.dto.OcrLineDto;
import com.mandarin.backend.ticket.dto.OcrResultDto;
import com.mandarin.backend.ticket.service.TeamAliasDictionary;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.*;
import java.util.regex.Pattern;

/**
 * TeamExtractor (FINAL / SAFE VERSION)
 *
 * 설계 원칙:
 *  1) VS가 있는 티켓에서는 VS 라인만 신뢰한다.
 *  2) VS 실패 시 rawText 전체에서 팀을 "추측"하지 않는다.
 *  3) alias는 DB(team_alias)가 진실이며, 로직에서 fuzzy를 하지 않는다.
 */
@Component
@RequiredArgsConstructor
public class TeamExtractor {

    private final TeamAliasDictionary dict;

    public record Teams(String homeTeam, String awayTeam) {}

    private static final String UNKNOWN_TEAM = "UNKNOWN_TEAM";

    /** VS / V S / V5 (OCR S→5) 대응 */
    private static final Pattern VS_PATTERN =
            Pattern.compile("(?i)\\bv\\s*[s5]\\b");

    /** 2글자 영문 팀(LG, KT, NC, SSG 등) */
    private static final Pattern TWO_LETTER_EN =
            Pattern.compile("^[a-z]{2,3}$");

    public ExtractResult<Teams> extract(OcrResultDto ocr) {
        if (ocr == null) return ExtractResult.empty();

        String allRaw = buildAllText(ocr);
        String allNorm = normalize(allRaw);

        boolean hasVs = VS_PATTERN.matcher(allNorm).find();

        // 1️⃣ VS 문맥 우선
        if (hasVs) {
            ExtractResult<Teams> byVs = extractFromVsLines(ocr.lines());
            if (byVs.isPresent()) return byVs;

            // ❌ VS 있는데 못 찾았으면 절대 추측하지 않는다
            return ExtractResult.empty();
        }

        // 2️⃣ VS 없는 티켓(콘서트/기타)만 fallback 허용
        List<String> teams = findTeams(allNorm, false);

        if (teams.isEmpty()) return ExtractResult.empty();

        if (teams.size() == 1) {
            return new ExtractResult<>(
                    new Teams(UNKNOWN_TEAM, teams.get(0)),
                    0.55,
                    shorten(allRaw, 120)
            );
        }

        return new ExtractResult<>(
                new Teams(teams.get(0), teams.get(1)),
                0.70,
                shorten(allRaw, 120)
        );
    }

    /**
     * VS 라인이 있는 경우: 해당 라인에서만 팀 추출
     */
    private ExtractResult<Teams> extractFromVsLines(List<OcrLineDto> lines) {
        if (lines == null) return ExtractResult.empty();

        for (OcrLineDto lineDto : lines) {
            String raw = nvl(lineDto.text());
            if (raw.isBlank()) continue;

            String norm = normalize(raw);
            if (!VS_PATTERN.matcher(norm).find()) continue;

            // VS 라인 전체에서 팀 찾기
            List<String> teams = findTeams(norm, true);

            if (teams.size() >= 2) {
                return new ExtractResult<>(
                        new Teams(teams.get(0), teams.get(1)),
                        0.90,
                        raw.trim()
                );
            }

            if (teams.size() == 1) {
                return new ExtractResult<>(
                        new Teams(UNKNOWN_TEAM, teams.get(0)),
                        0.60,
                        raw.trim()
                );
            }
        }
        return ExtractResult.empty();
    }

    /**
     * 팀 탐색
     *
     * @param normalizedText normalize된 텍스트
     * @param strictTwoLetter true면 2글자 영문 팀 허용(VS 문맥)
     */
    private List<String> findTeams(String normalizedText, boolean strictTwoLetter) {
        Map<String, Integer> score = new HashMap<>();

        for (var e : dict.snapshot()) {
            String alias = e.alias(); // 이미 normalized_alias
            if (alias == null || alias.isBlank()) continue;

            // 2글자/3글자 영문 팀은 VS 문맥에서만 허용
            if (TWO_LETTER_EN.matcher(alias).matches()) {
                if (!strictTwoLetter) continue;
            }

            if (containsExactPhrase(normalizedText, alias)) {
                score.merge(e.code(), alias.length(), Integer::sum);
            }
        }

        return score.entrySet().stream()
                .sorted((a, b) -> Integer.compare(b.getValue(), a.getValue()))
                .map(Map.Entry::getKey)
                .toList();
    }

    /* ---------- utils ---------- */

    private static boolean containsExactPhrase(String text, String alias) {
        String padded = " " + text + " ";
        return padded.contains(" " + alias + " ");
    }

    private static String normalize(String s) {
        if (s == null) return "";
        String lower = s.toLowerCase(Locale.ROOT);
        lower = lower.replaceAll("[^0-9a-z가-힣]+", " ");
        lower = lower.replaceAll("\\s+", " ").trim();
        return lower;
    }

    private static String buildAllText(OcrResultDto ocr) {
        String raw = nvl(ocr.rawText());
        String lines = (ocr.lines() == null ? List.<OcrLineDto>of() : ocr.lines())
                .stream()
                .map(OcrLineDto::text)
                .filter(t -> t != null && !t.isBlank())
                .reduce("", (a, b) -> a + "\n" + b);
        return raw + "\n" + lines;
    }

    private static String shorten(String s, int max) {
        if (s == null) return null;
        return s.length() <= max ? s : s.substring(0, max) + "...";
    }

    private static String nvl(String s) {
        return s == null ? "" : s;
    }
}
