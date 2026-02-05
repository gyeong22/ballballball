package com.mandarin.backend.ticket.service;

import com.mandarin.backend.ticket.dto.OcrResultDto;
import com.mandarin.backend.ticket.entity.TicketVerificationReasonCode;
import com.mandarin.backend.ticket.service.extract.DateTimeExtractor;
import com.mandarin.backend.ticket.service.extract.SeatExtractor;
import com.mandarin.backend.ticket.service.extract.StadiumExtractor;
import com.mandarin.backend.ticket.service.extract.TeamExtractor;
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
    private final StadiumExtractor stadiumExtractor;
    private final TeamExtractor teamExtractor;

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
        var stadium = stadiumExtractor.extract(ocr);
        var teams = teamExtractor.extract(ocr);

        Map<String, Object> extracted = new HashMap<>();
        extracted.put("rawText", ocr.rawText());
        extracted.put("dateTimeEvidence", dt.evidence());
        extracted.put("seatEvidence", seat.evidence());
        extracted.put("stadiumEvidence", stadium.evidence());
        extracted.put("teamsEvidence", teams.evidence());

        Map<String, Object> scores = new HashMap<>();
        scores.put("dateTime", dt.confidence());
        scores.put("seat", seat.confidence());
        scores.put("stadium", stadium.confidence());
        scores.put("teams", teams.confidence());

        double total = (0.60 * dt.confidence())
                + (0.30 * seat.confidence())
//                + (0.005 * stadium.confidence()) // 스다디움 제거
                + (0.30 * teams.confidence());
        scores.put("total", total);

        // MVP: date/time + seat are required. Stadium/team are optional bonuses.

//        boolean ok = true;
        boolean ok = dt.isPresent() && seat.isPresent()
                && dt.confidence() >= 0.7
                && seat.confidence() >= 0.65
                && total >= 0.7;

        if (ok) {
            var s = seat.value();
            var t = teams.value();
            VerificationResultCommand.AttendanceResult attendance =
                    new VerificationResultCommand.AttendanceResult(
                            dt.value(),
                            stadium.isPresent() ? stadium.value() : "UNKNOWN_STADIUM",
                            s.seatLabel(),
                            t != null ? t.homeTeam() : null,
                            t != null ? t.awayTeam() : null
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

