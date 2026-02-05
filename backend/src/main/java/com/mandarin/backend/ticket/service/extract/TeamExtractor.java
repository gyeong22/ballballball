package com.mandarin.backend.ticket.service.extract;

import com.mandarin.backend.ticket.dto.OcrLineDto;
import com.mandarin.backend.ticket.dto.OcrResultDto;
import com.mandarin.backend.ticket.service.TeamAliasDictionary;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

@Component
@RequiredArgsConstructor
public class TeamExtractor {

    private final TeamAliasDictionary dict;


    public record Teams(String homeTeam, String awayTeam) {}

    // "vs", "VS", "v", "대", ":" 등 대전 구분자 대응
    // 예: "LG VS 두산", "LG v 두산", "LG:두산", "LG 대 두산"
    private static final Pattern VS_PATTERN = Pattern.compile(
            "(?i)\\bvs\\b|\\bv\\b|대|:|\\bvs\\.\\b"
    );

    public ExtractResult<Teams> extract(OcrResultDto ocr) {
        if (ocr == null) return ExtractResult.empty();

        String all = buildAllText(ocr);
        String normalizedAll = normalize(all);

        // 1) VS 문맥 우선
        ExtractResult<Teams> byVs = extractByVsContext(all);
        if (byVs.isPresent()) return byVs;

        // 2) fallback: 전체 텍스트에서 2팀 찾기
        Set<String> found = findTwoTeamsInText(normalizedAll);
        if (found.isEmpty()) return ExtractResult.empty();

        List<String> list = new ArrayList<>(found);
        Teams teams = new Teams(list.get(0), list.size() > 1 ? list.get(1) : null);
        double conf = list.size() > 1 ? 0.80 : 0.55;

        return new ExtractResult<>(teams, conf, shorten(all.trim(), 140));
    }

    private ExtractResult<Teams> extractByVsContext(String rawAllText) {
        // 라인 단위로 vs를 먼저 찾아보는 게 더 정확함 (티켓은 한 줄에 대전이 있는 경우가 많음)
        List<String> candidates = splitToCandidateLines(rawAllText);

        for (String line : candidates) {
            if (line == null || line.isBlank()) continue;

            Matcher m = VS_PATTERN.matcher(line);
            if (!m.find()) continue;

            int idx = m.start();
            String left = line.substring(0, idx);
            String right = line.substring(m.end());

            String leftTeam = findSingleTeam(normalize(left));
            String rightTeam = findSingleTeam(normalize(right));

            // 한쪽만 잡힌 경우, 나머지는 전체에서 보완 시도
            if (leftTeam != null && rightTeam == null) {
                rightTeam = findSecondTeam(normalize(rawAllText), leftTeam);
            } else if (rightTeam != null && leftTeam == null) {
                leftTeam = findSecondTeam(normalize(rawAllText), rightTeam);
            }

            if (leftTeam != null || rightTeam != null) {
                Teams teams = new Teams(leftTeam, rightTeam);
                double conf;
                if (leftTeam != null && rightTeam != null) conf = 0.90;
                else conf = 0.65;

                return new ExtractResult<>(teams, conf, shorten(line.trim(), 140));
            }
        }

        return ExtractResult.empty();
    }

    private Set<String> findTwoTeamsInText(String normalizedText) {
        Set<String> found = new LinkedHashSet<>();
        for (var e : dict.snapshot()) {
            if (normalizedText.contains(e.alias())) {
                found.add(e.code());
                if (found.size() >= 2) break;
            }
        }
        return found;
    }

    private String findSingleTeam(String normalizedText) {
        for (var e : dict.snapshot()) {
            if (normalizedText.contains(e.alias())) {
                return e.code();
            }
        }
        return null;
    }

    private String findSecondTeam(String normalizedAll, String alreadyFoundCode) {
        // 전체에서 2팀을 찾되 이미 찾은 팀을 제외
        Set<String> found = new LinkedHashSet<>();
        for (var e : dict.snapshot()) {
            if (normalizedAll.contains(e.alias())) {
                if (!Objects.equals(e.code(), alreadyFoundCode)) {
                    found.add(e.code());
                    break;
                }
            }
        }
        return found.isEmpty() ? null : found.iterator().next();
    }

    private static List<String> splitToCandidateLines(String rawAllText) {
        // rawText + 합쳐진 라인에서 "\n"이 있을 수도, 없을 수도 있음
        // 우선 줄바꿈 기준 분리, 없으면 통째로 1개
        if (rawAllText == null) return List.of();
        String[] parts = rawAllText.split("\\R+");
        if (parts.length > 1) return Arrays.asList(parts);

        // 줄이 없으면 공백 단위로 너무 길어질 수 있으니 그대로 1개만
        return List.of(rawAllText);
    }

    private static String buildAllText(OcrResultDto ocr) {
        String raw = nvl(ocr.rawText());
        String mergedLines = (ocr.lines() == null ? List.<OcrLineDto>of() : ocr.lines())
                .stream()
                .map(OcrLineDto::text)
                .filter(t -> t != null && !t.isBlank())
                .reduce("", (a, b) -> a + "\n" + b); // VS 탐지를 위해 라인 구분 유지 추천
        return raw + "\n" + mergedLines;
    }

    private static String normalize(String s) {
        if (s == null) return "";
        return s.toLowerCase().replaceAll("\\s+", "");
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
