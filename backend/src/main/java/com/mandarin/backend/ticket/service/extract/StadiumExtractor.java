package com.mandarin.backend.ticket.service.extract;

import com.mandarin.backend.ticket.dto.OcrLineDto;
import com.mandarin.backend.ticket.dto.OcrResultDto;
import com.mandarin.backend.ticket.service.StadiumAliasDictionary;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.List;

@Component
@RequiredArgsConstructor
public class StadiumExtractor {

    private final StadiumAliasDictionary dict;

    public ExtractResult<String> extract(OcrResultDto ocr) {
        if (ocr == null) return ExtractResult.empty();

        String raw = normalize(nvl(ocr.rawText()));
        if (!raw.isEmpty()) {
            ExtractResult<String> hit = findInText(raw, ocr.rawText(), 0.78);
            if (hit.isPresent()) return hit;
        }

        List<OcrLineDto> lines = ocr.lines() == null ? List.of() : ocr.lines();
        for (OcrLineDto line : lines) {
            String text = nvl(line.text());
            if (text.isBlank()) continue;
            ExtractResult<String> hit = findInText(normalize(text), text, 0.72);
            if (hit.isPresent()) return hit;
        }
        return ExtractResult.empty();
    }

    private ExtractResult<String> findInText(String normalized, String evidence, double confidence) {
        for (var entry : dict.snapshot()) {
            if (entry.alias() != null && normalized.contains(entry.alias())) {
                return new ExtractResult<>(entry.name(), confidence, shorten(evidence, 120));
            }
        }
        return ExtractResult.empty();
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
