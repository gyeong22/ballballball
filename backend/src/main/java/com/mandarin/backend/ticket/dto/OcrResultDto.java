package com.mandarin.backend.ticket.dto;


import java.util.List;

public record OcrResultDto(
        String rawText,
        List<OcrLineDto> lines
) {
}
