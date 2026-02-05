package com.mandarin.backend.ticket.service.extract;

import com.mandarin.backend.ticket.dto.OcrLineDto;
import com.mandarin.backend.ticket.dto.OcrResultDto;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * SeatExtractor (안전/확장 버전)
 *
 * 해결하려는 문제:
 *  - "118블 4열 48" 같은 축약 표기에서 block/number가 안 잡혀서 row(4열)만 저장되는 문제
 *  - 표 형태(블록/열/번 헤더 + 아래 값 행)에서 값들을 안정적으로 추출
 *
 * 기본 정책:
 *  1) 표형식(패턴6) 감지되면: 헤더(블록/열/번) 다음 라인(값 행) 우선 파싱
 *  2) 한 줄 패턴(블록/열/번 또는 구역/열/번)을 정규식으로 우선 파싱
 *  3) 마지막 보완: 블록+열이 있을 때만 "열 뒤 숫자"를 seatNumber로 보완(숫자 단독 오탐 방지)
 */
@Component
public class SeatExtractor {

    // --- (1) 핵심 파츠 패턴들 ---

    /**
     * 블록: "118블록", "118블", "118 block", "118BLK"
     * - 기존 코드에서 "블" 축약이 빠져 block이 안 잡혔음 (주요 버그 원인)
     */
    private static final Pattern BLOCK = Pattern.compile(
            "(?<!\\d)(\\d{1,4})\\s*(블록|블|block|blk)(?!\\d)",
            Pattern.CASE_INSENSITIVE
    );

    /**
     * 구역: "A-12구역", "12-3구역", "132구역", "T12구역"
     * - 네 패턴 3/4/5에 대응
     */
    private static final Pattern ZONE = Pattern.compile(
            "([A-Z]{1,2}-\\d{1,3}|\\d{1,3}-\\d{1,3}|T\\d{2}|\\d{3})\\s*(구역|zone)?",
            Pattern.CASE_INSENSITIVE
    );

    /** 열: "4열", "B열", "row 4" 같은 것까지 커버 */
    private static final Pattern ROW = Pattern.compile(
            "(?<![A-Za-z0-9])([0-9]{1,3}|[A-Z])\\s*(열|row)(?![A-Za-z0-9])",
            Pattern.CASE_INSENSITIVE
    );

    /** 번: "22번", "no.22", "number 22" */
    private static final Pattern NUMBER = Pattern.compile(
            "(?<!\\d)(\\d{1,4})\\s*(번|number|no\\.?)(?!\\d)",
            Pattern.CASE_INSENSITIVE
    );

    /**
     * 한 줄에서 "블록/열/번"을 통으로 잡는 패턴 (패턴1/2 + 축약 포함)
     * 예: "118블 4열 48", "132블록 4열 22번", "132블 B열 22"
     */
    private static final Pattern LINE_BLOCK_ROW_NO = Pattern.compile(
            "(?<!\\d)(\\d{1,4})\\s*(블록|블|block|blk)\\s*([0-9]{1,3}|[A-Z])\\s*(?:열|row)\\s*(\\d{1,4})\\s*(?:번|number|no\\.?)?(?!\\d)",
            Pattern.CASE_INSENSITIVE
    );

    /**
     * 한 줄에서 "구역/열/번"을 통으로 잡는 패턴 (패턴3/4)
     * 예: "132구역 4열 22번", "A-12 4열 22"
     */
    private static final Pattern LINE_ZONE_ROW_NO = Pattern.compile(
            "([A-Z]{1,2}-\\d{1,3}|\\d{1,3}-\\d{1,3}|T\\d{2}|\\d{3})\\s*(?:구역|zone)?\\s*([0-9]{1,3}|[A-Z])\\s*(?:열|row)\\s*(\\d{1,4})\\s*(?:번|number|no\\.?)?",
            Pattern.CASE_INSENSITIVE
    );

    // 좌석 관련 키워드(초기)
    private static final Pattern SEAT_HINT = Pattern.compile(
            "(블록|블|구역|열|번|좌석|block|blk|seat|row|zone)",
            Pattern.CASE_INSENSITIVE
    );

    // --- (2) 표 형태(패턴6) 감지용 ---
    private static final Pattern TABLE_HEADER = Pattern.compile(
            "(블록|블럭|block)\\s*(열|row)\\s*(번|no|number)",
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

        // 0) 패턴6(표) 우선 시도: "블록 열 번" 헤더 다음 라인에서 값(132/4/22)을 가져오는 게 제일 정확함
        ExtractResult<SeatExtract> table = parseTable(lines);
        if (table.isPresent()) return table;

        // 1) 좌석 힌트가 있는 라인 인덱스 수집
        List<Integer> hitIdx = new ArrayList<>();
        for (int i = 0; i < lines.size(); i++) {
            String t = nvl(lines.get(i).text());
            if (SEAT_HINT.matcher(t).find()) hitIdx.add(i);
        }

        // 2) 힌트 라인 주변(±2)을 합쳐서 파싱 (표기들이 여러 줄로 깨지는 경우 대응)
        if (!hitIdx.isEmpty()) {
            int idx = hitIdx.get(0); // v1은 첫 히트만 사용(원하면 best score로 개선 가능)
            String merged = mergeNeighbors(lines, idx, 2);

            ExtractResult<SeatExtract> parsed = parseFromText(merged, 0.75, "hint-merge");
            if (parsed.isPresent()) return parsed;
        }

        // 3) rawText에만 힌트가 있는 경우
        String raw = nvl(ocr.rawText());
        if (!SEAT_HINT.matcher(raw).find()) return ExtractResult.empty();
        return parseFromText(raw, 0.55, "raw-fallback");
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

            // 헤더 다음 1~2줄을 합쳐서 숫자행을 파싱
            String valueLine = "";
            if (i + 1 < lines.size()) valueLine += " " + nvl(lines.get(i + 1).text());
            if (i + 2 < lines.size()) valueLine += " " + nvl(lines.get(i + 2).text());
            valueLine = valueLine.trim();

            // 표 값은 보통 "132 4 22" 처럼 숫자만 나열될 수 있음 → 여기서는 안전하게 3개 숫자만 추출
            Matcher m = Pattern.compile("(?<!\\d)(\\d{1,4})\\s+(\\d{1,3})\\s+(\\d{1,4})(?!\\d)").matcher(valueLine);
            if (m.find()) {
                String block = m.group(1);
                String row = m.group(2);
                String number = m.group(3);

                String zone = inferZone(lines); // 근처 텍스트에서 1루/3루/내야/외야
                SeatExtract value = new SeatExtract(buildLabel(zone, block, row, number, valueLine),
                        new SeatParts(zone, block, row, number));

                String evidence = "table-header:" + shorten(t, 50) + " | values:" + shorten(valueLine, 80);
                return new ExtractResult<>(value, 0.90, evidence);
            }
        }
        return ExtractResult.empty();
    }

    private ExtractResult<SeatExtract> parseFromText(String text, double baseConfidence, String mode) {
        String raw = nvl(text);
        String normalized = normalize(raw);

        // 1) 한 줄 통패턴 우선 (가장 정확)
        Matcher m1 = LINE_BLOCK_ROW_NO.matcher(normalized);
        if (m1.find()) {
            String block = m1.group(1);
            String row = m1.group(3);
            String number = m1.group(4);
            String zone = inferZoneFromText(normalized);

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

            // 구역 라벨은 parts.zone에 넣고, block은 null로 둠
            SeatExtract value = new SeatExtract(
                    buildLabel(zoneLabel, null, row, number, normalized),
                    new SeatParts(zoneLabel, null, row, number)
            );
            return new ExtractResult<>(value, Math.max(baseConfidence, 0.90), mode + ":" + shorten(raw, 140));
        }

        // 2) 분해 패턴 (보완) - 여기서도 축약/표기 다양성 대응
        String block = group1(BLOCK.matcher(normalized));
        String row = group1(ROW.matcher(normalized));
        String number = group1(NUMBER.matcher(normalized));

        // 3) "번" 키워드가 없어서 NUMBER가 안 잡히는 케이스 보완:
        //    block+row가 있으면 "row 뒤 숫자"를 seatNumber로 추출 (가격/시간 오탐 최소화)
        if (number == null && block != null && row != null) {
            Pattern afterRow = Pattern.compile(Pattern.quote(row) + "\\s*(?:열|row)\\s*(\\d{1,4})(?!\\d)", Pattern.CASE_INSENSITIVE);
            number = group1(afterRow.matcher(normalized));
        }

        // 4) 구역(패턴5 등) 보완: block이 없고 zone만 있는 경우
        String zone = inferZoneFromText(normalized);
        if (zone == null) {
            // "132구역" 같은 게 있으면 zone 후보로 사용
            String z = group1(ZONE.matcher(normalized));
            if (z != null && (normalized.contains("구역") || z.startsWith("T") || z.contains("-") || z.length() == 3)) {
                zone = z;
            }
        }

        String seatLabel = buildLabel(zone, block, row, number, normalized);

        // 점수: 많이 잡힐수록 상승
        int hit = 0;
        if (block != null) hit++;
        if (row != null) hit++;
        if (number != null) hit++;

        double conf = baseConfidence;
        if (hit == 3) conf = Math.max(conf, 0.90);
        else if (hit == 2) conf = Math.max(conf, 0.80);
        else if (hit == 1) conf = Math.max(conf, 0.65);
        else conf = Math.min(conf, 0.40);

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
        // 표 헤더 근처에서도 1루/3루/내야/외야가 있을 수 있으니 전체 lines를 살짝 훑음
        StringBuilder sb = new StringBuilder();
        for (OcrLineDto l : lines) sb.append(" ").append(nvl(l.text()));
        return inferZoneFromText(normalize(sb.toString()));
    }

    private static String inferZoneFromText(String normalized) {
        if (normalized.contains("1루")) return "1루";
        if (normalized.contains("3루")) return "3루";
        if (normalized.contains("내야")) return "내야";
        if (normalized.contains("외야")) return "외야";
        return null;
    }

    private static String buildLabel(String zone, String block, String row, String number, String fallback) {
        StringBuilder sb = new StringBuilder();

        // zone은 "1루", "3루" 같은 구역/방향이거나, "A-12" 같은 구역 라벨일 수 있음
        if (zone != null) sb.append(zone).append(" ");

        if (block != null) sb.append(block).append("블록 ");
        if (row != null) sb.append(row).append("열 ");
        if (number != null) sb.append(number).append("번");

        String label = sb.toString().trim();
        if (!label.isEmpty()) return label;

        // 최소 seatLabel이라도 남기기
        return shorten(fallback, 60);
    }

    private static String group1(Matcher m) {
        return m.find() ? m.group(1) : null;
    }

    /**
     * 정규화:
     * - 공백 정리 + "비문자"를 공백으로 치환하지는 않음(Seat은 숫자/한글 키워드가 중요)
     * - 다만 OCR이 줄바꿈/탭을 섞는 경우가 많아 공백 압축은 필수
     */
    private static String normalize(String s) {
        return s == null ? "" : s.replaceAll("\\s+", " ").trim();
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
