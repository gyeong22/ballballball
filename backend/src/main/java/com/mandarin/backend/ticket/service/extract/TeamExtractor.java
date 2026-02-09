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
        String allNorm = normalize(allRaw)
                // OCR에서 "VSNC"처럼 붙는 케이스 분리
                .replaceAll("(?i)\\bvs(?=[a-z0-9가-힣])", "vs ");

        boolean hasVs = VS_PATTERN.matcher(allNorm).find();

        // 1️⃣ VS 문맥 우선
        if (hasVs) {
            ExtractResult<Teams> byVs = extractFromVsLines(ocr.lines());
            if (byVs.isPresent()) {
                if (isComplete(byVs.value())) return byVs;

                // VS 문맥에서 1팀만 찾은 경우 전체 텍스트에서 나머지 1팀을 보완
                ExtractResult<Teams> filled = fillMissingTeam(byVs, allNorm, allRaw);
                if (filled.isPresent()) return filled;
                return byVs;
            }

            // VS가 라인 분리되어 들어오는 OCR 케이스를 위해 전체 텍스트에서 한 번 더 탐색
            List<String> teams = findTeams(allNorm, true);
            if (teams.isEmpty()) return ExtractResult.empty();
            if (teams.size() == 1) {
                return new ExtractResult<>(
                        new Teams(UNKNOWN_TEAM, teams.get(0)),
                        0.58,
                        shorten(allRaw, 120)
                );
            }
            return new ExtractResult<>(
                    new Teams(teams.get(0), teams.get(1)),
                    0.82,
                    shorten(allRaw, 120)
            );
        }

        // 2️⃣ VS 없는 티켓만 fallback 허용
        List<String> teams = findTeams(allNorm, false);

        // ✅ [PATCH] VS 감지 실패(=hasVs=false)인데 야구티켓일 수 있는 케이스 보완
        // - strictTwoLetter=false에서는 LG/KT/NC/SSG 같은 2~3글자 팀코드를 의도적으로 제외함
        // - 따라서 2팀이 안 나오면 한 번 더 strictTwoLetter=true로 탐색해서 2팀을 완성 시도
        if (teams.size() < 2) {
            List<String> withShort = findTeams(allNorm, true);
            // withShort가 더 많은 후보를 포함하므로, 2개 이상이면 그걸 채택
            if (withShort.size() >= 2) {
                teams = withShort;
            }
        }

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

        for (int i = 0; i < lines.size(); i++) {
            OcrLineDto lineDto = lines.get(i);
            String raw = nvl(lineDto.text());
            if (raw.isBlank()) continue;

            String norm = normalize(raw);
            if (!VS_PATTERN.matcher(norm).find()) continue;

            // 1) VS 라인 단독
            List<String> teams = findTeams(norm, true);
            if (teams.size() >= 2) {
                return new ExtractResult<>(
                        new Teams(teams.get(0), teams.get(1)),
                        0.90,
                        raw.trim()
                );
            }

            // 2) VS 주변 라인 결합 (이전/현재/다음)
            String merged = mergeWindow(lines, i, 2);
            teams = findTeams(normalize(merged), true);
            if (teams.size() >= 2) {
                return new ExtractResult<>(
                        new Teams(teams.get(0), teams.get(1)),
                        0.86,
                        merged.trim()
                );
            }

            if (teams.size() == 1) {
                return new ExtractResult<>(
                        new Teams(UNKNOWN_TEAM, teams.get(0)),
                        0.60,
                        merged.trim()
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

        // 임시 로그 시작 : TeamExtractor.findTeams() 맨 위에 임시로 추가
        if (normalizedText.contains("lg")) {
            System.out.println("[TEAM_DEBUG] text contains 'lg': " + normalizedText);
        }
        boolean hasLgAlias = dict.snapshot().stream().anyMatch(e -> "LG".equals(e.code()) && "lg".equals(e.alias()));
        System.out.println("[TEAM_DEBUG] dict has LG/lg alias? " + hasLgAlias + " | snapshot size=" + dict.snapshot().size());
        // 여기까지 삭제해야함

        Map<String, Integer> score = new HashMap<>();
        List<String> tokens = Arrays.stream(normalizedText.split("\\s+"))
                .filter(t -> t != null && !t.isBlank())
                .toList();

        for (var e : dict.snapshot()) {
            String alias = e.alias(); // 이미 normalized_alias
            if (alias == null || alias.isBlank()) continue;

            // 2글자/3글자 영문 팀은 VS 문맥에서만 허용
            if (TWO_LETTER_EN.matcher(alias).matches()) {
                if (!strictTwoLetter) continue;
            }

            boolean matched = containsExactPhrase(normalizedText, alias);

            // OCR confusion 대응: 단일 토큰 alias에 한해 치환 후보 비교
            if (!matched && !alias.contains(" ")) {
                for (String token : tokens) {
                    for (String candidate : expandOcrCandidates(token)) {
                        if (candidate.equals(alias)) {
                            matched = true;
                            break;
                        }
                    }
                    if (matched) break;
                }
            }

            if (matched) {
                score.merge(e.code(), alias.length(), Integer::sum);
            }
        }

        // 삭제할 임시 로그
        var sorted = score.entrySet().stream()
                .sorted((a, b) -> Integer.compare(b.getValue(), a.getValue()))
                .toList();

        System.out.println("[TEAM_DEBUG] score top:");
        for (int i = 0; i < Math.min(10, sorted.size()); i++) {
            System.out.println("  " + (i+1) + ") " + sorted.get(i).getKey() + " = " + sorted.get(i).getValue());
        } // 여기까지 삭제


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
        // Keep Korean characters intact; replace everything else with spaces.
        lower = lower.replaceAll("[^0-9a-z\uAC00-\uD7A3]+", " ");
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

    private ExtractResult<Teams> fillMissingTeam(ExtractResult<Teams> partial, String allNorm, String allRaw) {
        Teams t = partial.value();
        if (t == null) return ExtractResult.empty();

        String known = UNKNOWN_TEAM.equals(t.homeTeam()) ? t.awayTeam() : t.homeTeam();
        if (known == null || known.isBlank() || UNKNOWN_TEAM.equals(known)) return ExtractResult.empty();

        List<String> allTeams = findTeams(allNorm, true);
        String candidate = null;
        for (String code : allTeams) {
            if (!known.equals(code)) {
                candidate = code;
                break;
            }
        }
        if (candidate == null) return ExtractResult.empty();

        Teams completed = UNKNOWN_TEAM.equals(t.homeTeam())
                ? new Teams(candidate, known)
                : new Teams(known, candidate);
        return new ExtractResult<>(completed, Math.max(partial.confidence(), 0.82), shorten(allRaw, 120));
    }

    private static boolean isComplete(Teams t) {
        return t != null
                && t.homeTeam() != null && !UNKNOWN_TEAM.equals(t.homeTeam())
                && t.awayTeam() != null && !UNKNOWN_TEAM.equals(t.awayTeam());
    }

    private static Set<String> expandOcrCandidates(String token) {
        Set<String> out = new LinkedHashSet<>();
        if (token == null || token.isBlank()) return out;
        out.add(token);
        out.add(token.replace('5', 's'));
        out.add(token.replace('1', 'l'));
        out.add(token.replace('1', 'i'));
        out.add(token.replace('0', 'o'));
        out.add(token.replace('8', 'b'));
        return out;
    }

    private static String mergeWindow(List<OcrLineDto> lines, int center, int radius) {
        int from = Math.max(0, center - radius);
        int to = Math.min(lines.size() - 1, center + radius);
        StringBuilder sb = new StringBuilder();
        for (int i = from; i <= to; i++) {
            String t = nvl(lines.get(i).text());
            if (t.isBlank()) continue;
            if (!sb.isEmpty()) sb.append(' ');
            sb.append(t);
        }
        return sb.toString();
    }

    private static String shorten(String s, int max) {
        if (s == null) return null;
        return s.length() <= max ? s : s.substring(0, max) + "...";
    }

    private static String nvl(String s) {
        return s == null ? "" : s;
    }
}
