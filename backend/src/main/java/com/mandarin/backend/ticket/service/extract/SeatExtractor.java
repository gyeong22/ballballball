package com.mandarin.backend.ticket.service.extract;

import com.mandarin.backend.ticket.dto.OcrLineDto;
import com.mandarin.backend.ticket.dto.OcrResultDto;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * SeatExtractor (안전/확장 버전 - KO 패턴 중심)
 *
 * 변경 목표:
 *  - ROW/NUMBER/SEAT 같은 영문 안내문이 "좌석 힌트"가 되어 오탐이 나는 문제 제거
 *  - 우리 야구표 6패턴(한국어 키워드 기반) 중심으로만 파싱
 */
@Component
public class SeatExtractor {

    // --- (1) 핵심 파츠 패턴들 ---

    /**
     * 블록:
     * - 숫자 블록: "118블록", "118블", "118블럭", "115블콕"(OCR), "217플럭"(OCR)
     * - EX 라벨: "3-EX블럭", "3-EX 블록" 등
     */
    private static final Pattern BLOCK = Pattern.compile(
            "(?<![A-Za-z0-9])(" +
                    "\\d{1,4}" +                 // 115, 217
                    "|" +
                    "\\d{1,2}-?ex" +             // 3-EX, 3EX
                    ")\\s*(블록|블럭|블콕|플럭|들럭|들록|블|를럭|블복)(?![A-Za-z0-9])",
            Pattern.CASE_INSENSITIVE
    );

    /**
     * 구역: "A-12구역", "12-3구역", "132구역", "T12구역"
     */
    private static final Pattern ZONE = Pattern.compile(
            "([A-Z]{1,2}-\\d{1,3}|\\d{1,3}-\\d{1,3}|T\\d{2}|\\d{3})\\s*(구역)",
            Pattern.CASE_INSENSITIVE
    );

    /** 열: "4열", "B열" (영문 row는 힌트/트리거에서 제외) */
    private static final Pattern ROW = Pattern.compile(
            "(?<![A-Za-z0-9])([0-9]{1,3}|[A-Z])\\s*(열|일)(?![A-Za-z0-9])",
            Pattern.CASE_INSENSITIVE
    );

    /** 번: "22번" */
    private static final Pattern NUMBER = Pattern.compile(
            "(?<!\\d)(\\d{1,4})\\s*(번\\.?)(?!\\d)",
            Pattern.CASE_INSENSITIVE
    );

    /**
     * 한 줄에서 "블록/열/번"을 통으로 잡는 패턴 (패턴1/2 + 축약 포함)
     * - 중요: 블록 키워드(블록/블/block/blk) MUST
     * - 중요: row/number/no 같은 영문 안내 토큰을 통패턴에서 허용하지 않음
     *
     * 예: "118블 4열 48", "132블록 4열 22번", "132블 B열 22"
     */
    private static final Pattern LINE_BLOCK_ROW_NO = Pattern.compile(
            "(?<![A-Za-z0-9])" +
                    "(\\d{1,4}|\\d{1,2}-?ex)\\s*(블록|블럭|블콕|플럭|들럭|들록|블|를럭|블복)\\s*" +
                    "([0-9]{1,3}|[A-Z])\\s*(?:열|일)\\s*" +
                    "(\\d{1,4})\\s*(?:번\\.?)(?![A-Za-z0-9])",
            Pattern.CASE_INSENSITIVE
    );

    /**
     * 한 줄에서 "구역/열/번"을 통으로 잡는 패턴 (패턴3/4)
     * - row/number/no 같은 영문 안내 토큰을 통패턴에서 허용하지 않음
     *
     * 예: "132구역 4열 22번", "A-12 4열 22"
     */
    private static final Pattern LINE_ZONE_ROW_NO = Pattern.compile(
            "([A-Z]{1,2}-\\d{1,3}|\\d{1,3}-\\d{1,3}|T\\d{2}|\\d{3})\\s*(?:구역)?\\s*([0-9]{1,3}|[A-Z])\\s*(?:열|일)\\s*(\\d{1,4})\\s*(?:번\\.?)?",
            Pattern.CASE_INSENSITIVE
    );

    // 좌석 힌트(트리거)는 KO 중심 + block/blk 정도만 (row/number/seat/zone 제거)
    private static final Pattern SEAT_HINT = Pattern.compile(
            "(블록|블|구역|열|번|좌석)",
            Pattern.CASE_INSENSITIVE
    );

    // 영문 안내문 노이즈(강 배제)
    private static final Pattern NOISE_EN = Pattern.compile(
            "\\b(row|number|seat|section|zone|gate)\\b",
            Pattern.CASE_INSENSITIVE
    );

    // --- (2) 표 형태(패턴6) 감지용 ---
    // 한국어 헤더 중심으로 제한 (영문 row/no/number로 헤더 인식 금지)
    private static final Pattern TABLE_HEADER = Pattern.compile(
            "(블록|블럭|블|를럭|블복)\\s*(열|일)\\s*(번)",
            Pattern.CASE_INSENSITIVE
    );

    public record SeatParts(String zone, String block, String row, String number) {}

    public record SeatExtract(
            String seatLabel,
            SeatParts parts
    ) {}

    public ExtractResult<SeatExtract> extract(OcrResultDto ocr) {
        if (ocr == null || ocr.lines() == null || ocr.lines().isEmpty()) return ExtractResult.empty();

        List<OcrLineDto> lines = ocr.lines();

        // 0) 패턴6(표) 우선 시도
        ExtractResult<SeatExtract> table = parseTable(lines);
        if (table.isPresent()) return table;

        // 1) 좌석 힌트 라인 인덱스 수집 (단, 영문 안내 노이즈 라인은 제외)
        List<Integer> hitIdx = new ArrayList<>();
        for (int i = 0; i < lines.size(); i++) {
            String t = nvl(lines.get(i).text());
            if (t.isBlank()) continue;

            // 힌트는 있어야 하는데, 영문 노이즈가 강하게 끼면 우선 제외
            if (SEAT_HINT.matcher(t).find()) {
                if (NOISE_EN.matcher(t).find() && !containsKoSeatKeyword(t)) {
                    continue;
                }
                hitIdx.add(i);
            }
        }

        // 2) 힌트 라인 주변(±3) 합쳐서 파싱
        if (!hitIdx.isEmpty()) {
            int idx = hitIdx.get(0); // v1 유지: 첫 히트(노이즈 제외) 사용
            String merged = mergeNeighbors(lines, idx, 3);

            // merged 자체가 영문 안내문 덩어리면 배제
            if (NOISE_EN.matcher(merged).find() && !containsKoSeatKeyword(merged)) {
                // 다음 히트가 있으면 그걸로 한 번 더 시도
                if (hitIdx.size() >= 2) {
                    idx = hitIdx.get(1);
                    merged = mergeNeighbors(lines, idx, 3);
                }
            }

            ExtractResult<SeatExtract> parsed = parseFromText(merged, 0.75, "hint-merge", merged);
            if (parsed.isPresent()) return parsed;
        }

        // 3) rawText fallback: KO 힌트가 있는 경우에만
        String raw = nvl(ocr.rawText());
        if (!SEAT_HINT.matcher(raw).find()) return ExtractResult.empty();
        if (NOISE_EN.matcher(raw).find() && !containsKoSeatKeyword(raw)) return ExtractResult.empty();
        return parseFromText(raw, 0.55, "raw-fallback", raw);
    }

    /**
     * 표 형태(패턴6) 파싱:
     * - "블록 열 번" 헤더가 있는 라인을 찾고
     * - 바로 다음 라인(또는 그 아래 2라인)에서 "132 4 22" 같은 값을 찾는다.
     */
    private ExtractResult<SeatExtract> parseTable(List<OcrLineDto> lines) {
        for (int i = 0; i < lines.size(); i++) {
            String t = nvl(lines.get(i).text());
            if (!TABLE_HEADER.matcher(t).find()) continue;

            String valueLine = "";
            if (i + 1 < lines.size()) valueLine += " " + nvl(lines.get(i + 1).text());
            if (i + 2 < lines.size()) valueLine += " " + nvl(lines.get(i + 2).text());
            valueLine = valueLine.trim();

            // 값행에 영문 안내 노이즈가 섞이면 표로 확정하지 않음
            if (NOISE_EN.matcher(valueLine).find() && !containsKoSeatKeyword(valueLine)) {
                continue;
            }

            Matcher m = Pattern.compile("(?<!\\d)(\\d{1,4})\\s+(\\d{1,3})\\s+(\\d{1,4})(?!\\d)").matcher(valueLine);
            if (m.find()) {
                String block = m.group(1);
                String row = m.group(2);
                String number = m.group(3);

                String zone = inferZone(lines);
                SeatExtract value = new SeatExtract(
                        buildLabel(zone, block, row, number, valueLine),
                        new SeatParts(zone, block, row, number)
                );

                String evidence = "table-header:" + shorten(t, 50) + " | values:" + shorten(valueLine, 80);
                return new ExtractResult<>(value, 0.90, evidence);
            }
        }
        return ExtractResult.empty();
    }

    private ExtractResult<SeatExtract> parseFromText(String text, double baseConfidence, String mode, String contextText) {
        String raw = nvl(text);
        String normalized = normalize(raw);

        // 0) 영문 안내문 덩어리면 강하게 배제 (KO 좌석 키워드 없으면)
        if (NOISE_EN.matcher(normalized).find() && !containsKoSeatKeyword(normalized)) {
            return ExtractResult.empty();
        }

        // 1) 한 줄 통패턴 우선
        Matcher m1 = LINE_BLOCK_ROW_NO.matcher(normalized);
        if (m1.find()) {
            String block = m1.group(1);
            String row = m1.group(3);
            String number = m1.group(4);
            String zone = null;
            String rawNoSpace = raw.replaceAll("\\s+", "");
            boolean hasZoneKeyword = rawNoSpace.contains("구역")
                    || rawNoSpace.contains("구엿")
                    || rawNoSpace.contains("구엯");
            if (hasZoneKeyword) {
                String z = group1(ZONE.matcher(normalized));
                if (z != null) zone = z;
            }

            SeatExtract value = new SeatExtract(
                    buildLabel(zone, block, row, number, normalized),
                    new SeatParts(zone, block, row, number)
            );
            return new ExtractResult<>(value, Math.max(baseConfidence, 0.90), mode + ":" + shorten(raw, 140));
        }

        Matcher m2 = LINE_ZONE_ROW_NO.matcher(normalized);
        if (m2.find()) {
            String zoneLabel = m2.group(1);
            String row = m2.group(2);
            String number = m2.group(3);

            SeatExtract value = new SeatExtract(
                    buildLabel(zoneLabel, null, row, number, normalized),
                    new SeatParts(zoneLabel, null, row, number)
            );
            return new ExtractResult<>(value, Math.max(baseConfidence, 0.90), mode + ":" + shorten(raw, 140));
        }

        // 2) 분해 패턴
        String block = group1(BLOCK.matcher(normalized));
        String row = group1(ROW.matcher(normalized));
        String number = group1(NUMBER.matcher(normalized));

        // 2-1) "일"이 날짜(日)로 오인식된 경우 보정
        //      - 블록/구역이 없고, 날짜 문맥(년/월)이 있으면 row를 버린다.
        if (row != null && block == null && !hasZoneKeyword(normalized)) {
            if (normalized.contains(row + "일") && (normalized.contains("년") || normalized.contains("월"))) {
                row = null;
            }
        }

        // 3) "번" 키워드가 없어서 NUMBER가 안 잡히는 케이스 보완:
        //    block+row가 있을 때만, 그리고 "열" 문맥에서만 보완 (row/number 영문 문맥 배제)
        if (number == null && block != null && row != null) {
            Pattern afterRow = Pattern.compile(
                    Pattern.quote(row) + "\\s*(?:열|일)\\s*(\\d{1,4})(?!\\d)",
                    Pattern.CASE_INSENSITIVE
            );
            number = group1(afterRow.matcher(normalized));
        }

        // 3-1) OCR이 "3번"을 다른 줄에 분리하는 케이스 보완:
        //      "문서 전체(globalRaw)"가 아니라 "근처(contextText)"에서만 찾는다.
        if (number == null && (block != null || row != null)) {
            number = findNumberInText(contextText);
        }

        // 4) zone? '구역' 키워드가 있을 때만 추출
        String zone = null;
        if (hasZoneKeyword(normalized)) {
            String z = group1(ZONE.matcher(normalized));
            if (z != null) zone = z;
        }

        String seatLabel = buildLabel(zone, block, row, number, normalized);

        int hit = 0;
        if (block != null) hit++;
        if (row != null) hit++;
        if (number != null) hit++;

        double conf = baseConfidence;
        if (hit == 3) conf = Math.max(conf, 0.90);
        else if (hit == 2) conf = Math.max(conf, 0.80);
        else if (hit == 1) conf = Math.max(conf, 0.65);
        else conf = Math.min(conf, 0.40);

        // 단, 1개만 잡힌 경우 + 영문 노이즈 있으면 사실상 무의미 -> empty 처리(오탐 방지)
        if (hit <= 1 && NOISE_EN.matcher(normalized).find() && !containsKoSeatKeyword(normalized)) {
            return ExtractResult.empty();
        }

        SeatExtract value = new SeatExtract(seatLabel, new SeatParts(zone, block, row, number));
        return new ExtractResult<>(value, conf, mode + ":" + shorten(raw, 140));
    }

    private static String mergeNeighbors(List<OcrLineDto> lines, int idx, int radius) {
        StringBuilder sb = new StringBuilder();
        for (int i = Math.max(0, idx - radius); i <= Math.min(lines.size() - 1, idx + radius); i++) {
            String t = nvl(lines.get(i).text());
            if (!t.isBlank()) sb.append(t).append(" ");
        }
        return sb.toString().trim();
    }

    private static String inferZone(List<OcrLineDto> lines) {
        StringBuilder sb = new StringBuilder();
        for (OcrLineDto l : lines) sb.append(" ").append(nvl(l.text()));
        String raw = sb.toString();
        String normalized = normalize(raw);

        String rawNoSpace = raw.replaceAll("\\s+", "");
            boolean hasZoneKeyword = rawNoSpace.contains("\uAD6C\uC5ED")
                || rawNoSpace.contains("구엿")
                || rawNoSpace.contains("구엯");
        if (!hasZoneKeyword) return null;

        String z = group1(ZONE.matcher(normalized));
        return z;
    }


    private static String buildLabel(String zone, String block, String row, String number, String fallback) {
        StringBuilder sb = new StringBuilder();

        if (zone != null) sb.append(zone).append(" ");

        if (block != null) sb.append(block).append("블록 ");
        if (row != null) sb.append(row).append("열 ");
        if (number != null) sb.append(number).append("번");

        String label = sb.toString().trim();
        if (!label.isEmpty()) return label;

        return shorten(fallback, 60);
    }

    private static String group1(Matcher m) {
        return m.find() ? m.group(1) : null;
    }

    private static String findNumberInText(String text) {
        String normalized = normalize(nvl(text));
        // 영문 안내문만 있는 덩어리면 번 보완하지 않음
        if (NOISE_EN.matcher(normalized).find() && !containsKoSeatKeyword(normalized)) return null;
        return group1(NUMBER.matcher(normalized));
    }

    /**
     * 정규화: 공백 압축 + 하이픈 유사문자 정도만 정리 (너무 과한 제거는 금지)
     */
    private static String normalize(String s) {
        if (s == null) return "";
        String x = s.replace('\u2013', '-').replace('\u2014', '-'); // – —
        return x.replaceAll("\\s+", " ").trim();
    }

    private static boolean containsKoSeatKeyword(String s) {
        if (s == null) return false;
        return s.contains("블록") || s.contains("블") || s.contains("구역") || s.contains("열")|| s.contains("일") || s.contains("번") || s.contains("좌석");
    }

    private static boolean hasZoneKeyword(String normalized) {
        if (normalized == null) return false;
        return normalized.contains("구역") || normalized.contains("구엿") || normalized.contains("구엯");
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
