package com.mandarin.backend.ticket.service.extract;

import com.mandarin.backend.ticket.dto.OcrResultDto;
import com.mandarin.backend.ticket.dto.OcrLineDto;
import org.springframework.stereotype.Component;

import java.time.*;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Optional;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

@Component
public class DateTimeExtractor {

    // 2026.03.12 / 2026-3-2 / 2026/03/12
    private static final Pattern DATE_PATTERN =
//            Pattern.compile("(20\\d{2})\\s*[./-]\\s*(\\d{1,2})\\s*[./-]\\s*(\\d{1,2})");
            // \n을 제거하고, 마지막 [일] 뒤에도 공백이 있을 수 있으므로 \\s* 정도만 추가하거나 비워둡니다.
            Pattern.compile("(20\\d{2})\\s*[년./-]\\s*(\\d{1,2})\\s*[월./-]\\s*(\\d{1,2})\\s*[일]?");

    // 18:30 / 8:05
    private static final Pattern TIME_PATTERN =
            Pattern.compile("([01]?\\d|2[0-3])\\s*:\\s*([0-5]\\d)");

    /**
     * @param zone KST 기준이면 ZoneId.of("Asia/Seoul")
     */
    public ExtractResult<OffsetDateTime> extract(OcrResultDto ocr, ZoneId zone) {
        if (ocr == null) return ExtractResult.empty();

        String raw = nvl(ocr.rawText());
        List<OcrLineDto> lines = ocr.lines() == null ? List.of() : ocr.lines();

        // 1) rawText 기반 1차 탐색
        Optional<ExtractResult<OffsetDateTime>> rawHit = findInText(raw, zone);
        if (rawHit.isPresent()) return rawHit.get();

        // 2) 라인 기반: 날짜/시간 분리 케이스를 위해 인접 라인 결합
        for (int i = 0; i < lines.size(); i++) {
            String cur = nvl(lines.get(i).text());

            // 현재 줄만
            Optional<ExtractResult<OffsetDateTime>> one = findInText(cur, zone);
            if (one.isPresent()) return one.get();

            // 현재+다음 줄
            if (i + 1 < lines.size()) {
                String merged = cur + " " + nvl(lines.get(i + 1).text());
                Optional<ExtractResult<OffsetDateTime>> two = findInText(merged, zone);
                if (two.isPresent()) {
                    // 인접 결합은 약간 감점
                    ExtractResult<OffsetDateTime> r = two.get();
                    return new ExtractResult<>(r.value(), Math.max(0.0, r.confidence() - 0.05), r.evidence());
                }
            }

            // 이전+현재 줄
            if (i - 1 >= 0) {
                String merged = nvl(lines.get(i - 1).text()) + " " + cur;
                Optional<ExtractResult<OffsetDateTime>> two = findInText(merged, zone);
                if (two.isPresent()) {
                    ExtractResult<OffsetDateTime> r = two.get();
                    return new ExtractResult<>(r.value(), Math.max(0.0, r.confidence() - 0.05), r.evidence());
                }
            }
        }

        return ExtractResult.empty();
    }

    private Optional<ExtractResult<OffsetDateTime>> findInText(String text, ZoneId zone) {
        String t = normalize(text);

        Matcher dm = DATE_PATTERN.matcher(t);
        if (!dm.find()) return Optional.empty();

        int year = Integer.parseInt(dm.group(1));
        int month = Integer.parseInt(dm.group(2));
        int day = Integer.parseInt(dm.group(3));

        // 날짜만 있어도 후보는 됨
        LocalDate date;
        try {
            date = LocalDate.of(year, month, day);
        } catch (DateTimeException e) {
            return Optional.empty();
        }

        Matcher tm = TIME_PATTERN.matcher(t);
        LocalTime time = null;
        if (tm.find()) {
            int hh = Integer.parseInt(tm.group(1));
            int mm = Integer.parseInt(tm.group(2));
            time = LocalTime.of(hh, mm);
        }

        OffsetDateTime odt;
        double conf;
        if (time != null) {
            odt = OffsetDateTime.of(LocalDateTime.of(date, time), zone.getRules().getOffset(Instant.now()));
            conf = 0.9;
        } else {
            // 시간이 없으면 낮은 confidence로 REVIEW 유도
            odt = OffsetDateTime.of(LocalDateTime.of(date, LocalTime.MIDNIGHT), zone.getRules().getOffset(Instant.now()));
            conf = 0.7;
        }

        // evidence는 매칭된 부분 주변으로
        String evidence = shorten(text, 120);
        return Optional.of(new ExtractResult<>(odt, conf, evidence));
    }

    private static String normalize(String s) {
        // 공백/특수문자 정리 정도만 (과한 정규화는 v2에서)
        return s.replaceAll("\\s+", " ").trim();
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
