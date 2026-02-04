package com.mandarin.backend.ticket.service;

import com.mandarin.backend.ticket.dto.OcrResultDto;
import com.mandarin.backend.ticket.entity.TicketVerificationReasonCode;
import com.mandarin.backend.ticket.service.extract.DateTimeExtractor;
import com.mandarin.backend.ticket.service.extract.SeatExtractor;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.time.OffsetDateTime;
import java.time.ZoneId;
import java.util.HashMap;
import java.util.Map;

@Component
@RequiredArgsConstructor
public class VerificationResultCommandMapper {

    private final DateTimeExtractor dateTimeExtractor;
    private final SeatExtractor seatExtractor;

    public VerificationResultCommand from(OcrResultDto ocr) {
        if (ocr == null || ocr.rawText() == null || ocr.lines() == null || ocr.lines().isEmpty()) {
            return VerificationResultCommand.rejected(
                    TicketVerificationReasonCode.OCR_FAIL.name(),
                    Map.of("rawText", null),
                    Map.of("total", 0.0)
            );
        }

        var dt = dateTimeExtractor.extract(ocr, ZoneId.of("Asia/Seoul"));
        var seat = seatExtractor.extract(ocr);

        Map<String, Object> extracted = new HashMap<>();
        extracted.put("rawText", ocr.rawText());
        extracted.put("dateTimeEvidence", dt.evidence());
        extracted.put("seatEvidence", seat.evidence());

        Map<String, Object> scores = new HashMap<>();
        scores.put("dateTime", dt.confidence());
        scores.put("seat", seat.confidence());

        double total = 0.6 * dt.confidence() + 0.4 * seat.confidence();
        scores.put("total", total);

        boolean ok = true;
//        boolean ok = dt.isPresent() && seat.isPresent()
//                && dt.confidence() >= 0.7
//                && seat.confidence() >= 0.65
//                && total >= 0.8;

        if (ok) {
            var s = seat.value();
            VerificationResultCommand.AttendanceResult attendance =
                    new VerificationResultCommand.AttendanceResult(
                            dt.value(),
                            "UNKNOWN_STADIUM", // stadium/team은 v2에서 붙이자
                            s.seatLabel(),
                            null,
                            null
                    );
            return VerificationResultCommand.approved(extracted, scores, attendance);
        }

        // 날짜/좌석 중 하나라도 있으면 REVIEW
        if (dt.isPresent() || seat.isPresent()) {
            String reason = !dt.isPresent()
                    ? TicketVerificationReasonCode.DATE_NOT_FOUND.name()
                    : !seat.isPresent()
                    ? TicketVerificationReasonCode.SEAT_NOT_FOUND.name()
                    : TicketVerificationReasonCode.LOW_CONFIDENCE.name();

            return VerificationResultCommand.review(reason, extracted, scores);
        }

        return VerificationResultCommand.rejected(
                TicketVerificationReasonCode.NOT_TICKET.name(),
                extracted,
                scores
        );
    }
}

