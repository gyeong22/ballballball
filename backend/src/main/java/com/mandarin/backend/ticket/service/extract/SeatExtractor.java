package com.mandarin.backend.ticket.service.extract;

import com.mandarin.backend.ticket.dto.OcrLineDto;
import com.mandarin.backend.ticket.dto.OcrResultDto;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

@Component
public class SeatExtractor {

    private static final Pattern BLOCK = Pattern.compile("(\\d{1,3})\\s*(블록|block|BLK)", Pattern.CASE_INSENSITIVE);
    private static final Pattern ROW = Pattern.compile("(\\d{1,3})\\s*(열|row)", Pattern.CASE_INSENSITIVE);
    private static final Pattern NUMBER = Pattern.compile("(\\d{1,4})\\s*(번|number|no\\.?|seat)", Pattern.CASE_INSENSITIVE);

    // 좌석 관련 키워드(초기)
    private static final Pattern SEAT_HINT = Pattern.compile(
            "(블록|구역|열|번|좌석|내야|외야|1루|3루|section|block|seat|row|number|BLK|SEAT)",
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
        List<Integer> hitIdx = new ArrayList<>();

        for (int i = 0; i < lines.size(); i++) {
            String t = nvl(lines.get(i).text());
            if (SEAT_HINT.matcher(t).find()) {
                hitIdx.add(i);
            }
        }

        if (hitIdx.isEmpty()) {
            // rawText에만 힌트가 있는 경우를 위해 한 번 더
            String raw = nvl(ocr.rawText());
            if (!SEAT_HINT.matcher(raw).find()) return ExtractResult.empty();
            // raw에 힌트가 있으면 전체 rawText에서 파싱 시도
            return parseFromText(raw, 0.55);
        }

        // 힌트 라인 주변(±1)을 합쳐 seatLabel 구성
        int idx = hitIdx.get(0); // v1은 첫 히트만 사용(나중에 best score로 개선)
        String merged = mergeNeighbors(lines, idx);

        ExtractResult<SeatExtract> parsed = parseFromText(merged, 0.75);

        // 인접 합친 증거 포함
        return new ExtractResult<>(parsed.value(), parsed.confidence(), parsed.evidence());
    }

    private ExtractResult<SeatExtract> parseFromText(String text, double baseConfidence) {
        String normalized = normalize(text);

        String block = group1(BLOCK.matcher(normalized));
        String row = group1(ROW.matcher(normalized));
        String number = group1(NUMBER.matcher(normalized));

        // zone은 v1에서는 키워드 기반 대충
        String zone = null;
        if (normalized.contains("1루")) zone = "1루";
        else if (normalized.contains("3루")) zone = "3루";
        else if (normalized.contains("내야")) zone = "내야";
        else if (normalized.contains("외야")) zone = "외야";

        String seatLabel = buildLabel(zone, block, row, number, normalized);

        // 점수: 많이 잡힐수록 상승
        int hit = 0;
        if (block != null) hit++;
        if (row != null) hit++;
        if (number != null) hit++;

        double conf = baseConfidence;
        if (hit == 3) conf = Math.max(conf, 0.9);
        else if (hit == 2) conf = Math.max(conf, 0.8);
        else if (hit == 1) conf = Math.max(conf, 0.65);
        else conf = Math.min(conf, 0.4); // 힌트만 있고 수치가 안 잡히면 낮게

        SeatExtract value = new SeatExtract(seatLabel, new SeatParts(zone, block, row, number));
        return new ExtractResult<>(value, conf, shorten(text, 140));
    }

    private static String mergeNeighbors(List<OcrLineDto> lines, int idx) {
        StringBuilder sb = new StringBuilder();
        if (idx - 1 >= 0) sb.append(nvl(lines.get(idx - 1).text())).append(" ");
        sb.append(nvl(lines.get(idx).text())).append(" ");
        if (idx + 1 < lines.size()) sb.append(nvl(lines.get(idx + 1).text()));
        return sb.toString().trim();
    }

    private static String buildLabel(String zone, String block, String row, String number, String fallback) {
        StringBuilder sb = new StringBuilder();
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
